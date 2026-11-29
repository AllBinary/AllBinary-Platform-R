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

DeleteValidationStoreFrontView.jclass <- JR.newClass("DeleteValidationStoreFrontView", function() StoreFrontComponent.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
DeleteValidationStoreFrontView.jclinitDone <- FALSE
DeleteValidationStoreFrontView.jclinit <- function() {
    if (!DeleteValidationStoreFrontView.jclinitDone) {
        DeleteValidationStoreFrontView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DeleteValidationStoreFrontView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

DeleteValidationStoreFrontView.jinit_1 <- function(this, transformInfoInterface) {
        StoreFrontComponent.jinit_1(this, transformInfoInterface)
        DeleteValidationStoreFrontView.jfields(this)
    invisible(this)
}
DeleteValidationStoreFrontView.jnew_1 <- function(jp1) { this <- JR.newObject(DeleteValidationStoreFrontView.jclass); DeleteValidationStoreFrontView.jinit_1(this, jp1); this }

DeleteValidationStoreFrontView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (JR.same(JR.send(this$newStoreFrontInterface, "jm_isNameValid_0"), FALSE)) {
                valid <- FALSE
            }
            if (is.null(StoreFrontFactory.jm_getInstance_1(JR.send(this$newStoreFrontInterface, "jm_getName_0")))) {
                valid <- FALSE
            }
            this$newStoreFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(this$newStoreFrontInterface, "jm_getName_0"))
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
JR.defineMethod(DeleteValidationStoreFrontView.jclass, "jm_isValid_0", DeleteValidationStoreFrontView.jvm_isValid_0)

DeleteValidationStoreFrontView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (JR.same(JR.send(this$newStoreFrontInterface, "jm_isNameValid_0"), FALSE)) {
                JR.send(stringBuffer, "jm_append_1", JR.send(this$newStoreFrontInterface, "jm_nameValidationInfo_0"))
            }
            if (is.null(StoreFrontFactory.jm_getInstance_1(JR.send(this$newStoreFrontInterface, "jm_getName_0")))) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(this$newStoreFrontInterface), " does not exist.<br>"))
            }
            return("Unkown Error")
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
JR.defineMethod(DeleteValidationStoreFrontView.jclass, "jm_validationInfo_0", DeleteValidationStoreFrontView.jvm_validationInfo_0)

DeleteValidationStoreFrontView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DeleteValidationStoreFrontView.jclass, "jm_toValidationInfoDoc_0", DeleteValidationStoreFrontView.jvm_toValidationInfoDoc_0)

DeleteValidationStoreFrontView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DeleteValidationStoreFrontView.jclass, "jm_toValidationInfoNode_1", DeleteValidationStoreFrontView.jvm_toValidationInfoNode_1)

DeleteValidationStoreFrontView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(DeleteValidationStoreFrontView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(DeleteValidationStoreFrontView.jclass, "jm_getTransformInfoInterface_0", DeleteValidationStoreFrontView.jvm_getTransformInfoInterface_0)



