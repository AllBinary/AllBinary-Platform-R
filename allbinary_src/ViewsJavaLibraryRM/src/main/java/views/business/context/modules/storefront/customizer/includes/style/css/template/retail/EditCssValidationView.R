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
# package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

EditCssValidationView.jclass <- JR.newClass("EditCssValidationView", function() CssCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
EditCssValidationView.jclinitDone <- FALSE
EditCssValidationView.jclinit <- function() {
    if (!EditCssValidationView.jclinitDone) {
        EditCssValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EditCssValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

EditCssValidationView.jinit_1 <- function(this, transformInfoInterface) {
        CssCustomizerView.jinit_1(this, transformInfoInterface)
        EditCssValidationView.jfields(this)
    invisible(this)
}
EditCssValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(EditCssValidationView.jclass); EditCssValidationView.jinit_1(this, jp1); this }

EditCssValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            document <- JR.send(CustomizerUtil.jm_getInstance_0(), "jm_getViewDataForComponentsInObjectConfig_1", JR.send(this, "jm_getTransformInfoInterface_0"))
            this$styleValidationInterface <- EditCssStyleValidation.jnew_1(document)
            isValid <- JR.send(this$styleValidationInterface, "jm_isValid_0")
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
JR.defineMethod(EditCssValidationView.jclass, "jm_isValid_0", EditCssValidationView.jvm_isValid_0)

EditCssValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$styleValidationInterface, "jm_validationInfo_0"))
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
JR.defineMethod(EditCssValidationView.jclass, "jm_validationInfo_0", EditCssValidationView.jvm_validationInfo_0)

EditCssValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(EditCssValidationView.jclass, "jm_toValidationInfoDoc_0", EditCssValidationView.jvm_toValidationInfoDoc_0)

EditCssValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(EditCssValidationView.jclass, "jm_toValidationInfoNode_1", EditCssValidationView.jvm_toValidationInfoNode_1)

EditCssValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(EditCssValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(EditCssValidationView.jclass, "jm_getTransformInfoInterface_0", EditCssValidationView.jvm_getTransformInfoInterface_0)



