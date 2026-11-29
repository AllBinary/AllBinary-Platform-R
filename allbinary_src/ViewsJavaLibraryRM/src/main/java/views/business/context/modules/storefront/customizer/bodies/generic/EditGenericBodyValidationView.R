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
# package views.business.context.modules.storefront.customizer.bodies.generic

EditGenericBodyValidationView.jclass <- JR.newClass("EditGenericBodyValidationView", function() GenericBodyCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
EditGenericBodyValidationView.jclinitDone <- FALSE
EditGenericBodyValidationView.jclinit <- function() {
    if (!EditGenericBodyValidationView.jclinitDone) {
        EditGenericBodyValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditGenericBodyValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EditGenericBodyValidationView.jinit_1 <- function(this, transformInfoInterface) {
        GenericBodyCustomizerView.jinit_1(this, transformInfoInterface)
        EditGenericBodyValidationView.jfields(this)
    invisible(this)
}
EditGenericBodyValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditGenericBodyValidationView.jclass); EditGenericBodyValidationView.jinit_1(this, jp1); this }

EditGenericBodyValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            document <- JR.send(CustomizerUtil.jm_getInstance_0(), "jm_getViewDataForComponentsInObjectConfig_1", JR.send(this, "jm_getTransformInfoInterface_0"))
            this$body <- GenericBodyValidation.jnew_1(document)
            isValid <- JR.send(this$body, "jm_isValid_0")
            return(isValid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditGenericBodyValidationView.jclass, "jm_isValid_0", EditGenericBodyValidationView.jvm_isValid_0)

EditGenericBodyValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$body, "jm_validationInfo_0"))
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Getting Validation Info")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EditGenericBodyValidationView.jclass, "jm_validationInfo_0", EditGenericBodyValidationView.jvm_validationInfo_0)

EditGenericBodyValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditGenericBodyValidationView.jclass, "jm_toValidationInfoDoc_0", EditGenericBodyValidationView.jvm_toValidationInfoDoc_0)

EditGenericBodyValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditGenericBodyValidationView.jclass, "jm_toValidationInfoNode_1", EditGenericBodyValidationView.jvm_toValidationInfoNode_1)

EditGenericBodyValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditGenericBodyValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditGenericBodyValidationView.jclass, "jm_getTransformInfoInterface_0", EditGenericBodyValidationView.jvm_getTransformInfoInterface_0)



