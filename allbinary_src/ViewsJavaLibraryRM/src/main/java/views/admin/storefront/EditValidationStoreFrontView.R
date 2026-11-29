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

EditValidationStoreFrontView.jclass <- JR.newClass("EditValidationStoreFrontView", function() StoreFrontComponent.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
EditValidationStoreFrontView.jclinitDone <- FALSE
EditValidationStoreFrontView.jclinit <- function() {
    if (!EditValidationStoreFrontView.jclinitDone) {
        EditValidationStoreFrontView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditValidationStoreFrontView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EditValidationStoreFrontView.jinit_1 <- function(this, transformInfoInterface) {
        StoreFrontComponent.jinit_1(this, transformInfoInterface)
        EditValidationStoreFrontView.jfields(this)
    invisible(this)
}
EditValidationStoreFrontView.jnew_1 <- function(jp1) { this <- JR.newObject(EditValidationStoreFrontView.jclass); EditValidationStoreFrontView.jinit_1(this, jp1); this }

EditValidationStoreFrontView.jvm_isValid_0 <- function(this) {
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
JR.defineMethod(EditValidationStoreFrontView.jclass, "jm_isValid_0", EditValidationStoreFrontView.jvm_isValid_0)

EditValidationStoreFrontView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(EditValidationStoreFrontView.jclass, "jm_validationInfo_0", EditValidationStoreFrontView.jvm_validationInfo_0)

EditValidationStoreFrontView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditValidationStoreFrontView.jclass, "jm_toValidationInfoDoc_0", EditValidationStoreFrontView.jvm_toValidationInfoDoc_0)

EditValidationStoreFrontView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditValidationStoreFrontView.jclass, "jm_toValidationInfoNode_1", EditValidationStoreFrontView.jvm_toValidationInfoNode_1)

EditValidationStoreFrontView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditValidationStoreFrontView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditValidationStoreFrontView.jclass, "jm_getTransformInfoInterface_0", EditValidationStoreFrontView.jvm_getTransformInfoInterface_0)



