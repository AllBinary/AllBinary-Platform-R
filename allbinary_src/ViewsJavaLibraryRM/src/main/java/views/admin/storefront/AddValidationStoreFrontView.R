#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package views.admin.storefront

AddValidationStoreFrontView.jclass <- JR.newClass("AddValidationStoreFrontView", function() HttpContextView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, newStoreFrontInterface = NULL), FALSE)
AddValidationStoreFrontView.jclinitDone <- FALSE
AddValidationStoreFrontView.jclinit <- function() {
    if (!AddValidationStoreFrontView.jclinitDone) {
        AddValidationStoreFrontView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AddValidationStoreFrontView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AddValidationStoreFrontView.jinit_1 <- function(this, transformInfoInterface) {
        HttpContextView.jinit_1(this, transformInfoInterface)
        AddValidationStoreFrontView.jfields(this)
        this$newStoreFrontInterface <- StoreFront.jnew_1(JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0"))
        if (is.null(JR.send(this$newStoreFrontInterface, "jm_getName_0"))) {
            JR.send(this$newStoreFrontInterface, "jm_setName_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        }
    invisible(this)
}
AddValidationStoreFrontView.jnew_1 <- function(jp1) { this <- JR.newObject(AddValidationStoreFrontView.jclass); AddValidationStoreFrontView.jinit_1(this, jp1); this }

AddValidationStoreFrontView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.same(JR.send(this$newStoreFrontInterface, "jm_isValid_0"), FALSE)) {
                valid <- FALSE
            }
            if (!is.null(StoreFrontFactory.jm_getInstance_1(JR.send(this$newStoreFrontInterface, "jm_getName_0")))) {
                valid <- FALSE
            }
            if (JR.send(AbFile.jm_createAbFileFromAbPath_1(AbPath.jnew_2(JR.send(this, "jm_getStoreViewsPath_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))), "jm_isFile_0")) {
                valid <- FALSE
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_isValid_0", AddValidationStoreFrontView.jvm_isValid_0)

AddValidationStoreFrontView.jvm_getStoreViewsPath_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$newStoreFrontInterface, "jm_getName_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_getStoreViewsPath_0", AddValidationStoreFrontView.jvm_getStoreViewsPath_0)

AddValidationStoreFrontView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (JR.same(JR.send(this$newStoreFrontInterface, "jm_isValid_0"), FALSE)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$newStoreFrontInterface, "jm_validationInfo_0"))
            }
            if (!is.null(StoreFrontFactory.jm_getInstance_1(JR.send(this$newStoreFrontInterface, "jm_getName_0")))) {
                JR.send(stringBuffer, "jm_append_1", "Store name already used<br/>")
            }
            if (JR.send(AbFile.jm_createAbFileFromAbPath_1(AbPath.jnew_2(JR.send(this, "jm_getStoreViewsPath_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))), "jm_isFile_0")) {
                JR.send(stringBuffer, "jm_append_1", "Store name clashes with template name<br/>")
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_validationInfo_0", AddValidationStoreFrontView.jvm_validationInfo_0)

AddValidationStoreFrontView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_toValidationInfoDoc_0", AddValidationStoreFrontView.jvm_toValidationInfoDoc_0)

AddValidationStoreFrontView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_toValidationInfoNode_1", AddValidationStoreFrontView.jvm_toValidationInfoNode_1)

AddValidationStoreFrontView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_view_0", AddValidationStoreFrontView.jvm_view_0)

AddValidationStoreFrontView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddValidationStoreFrontView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddValidationStoreFrontView.jclass, "jm_getTransformInfoInterface_0", AddValidationStoreFrontView.jvm_getTransformInfoInterface_0)



