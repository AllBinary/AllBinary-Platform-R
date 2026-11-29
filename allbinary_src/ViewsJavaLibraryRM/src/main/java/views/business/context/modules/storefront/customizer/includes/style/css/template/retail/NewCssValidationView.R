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

NewCssValidationView.jclass <- JR.newClass("NewCssValidationView", function() CssCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
NewCssValidationView.jclinitDone <- FALSE
NewCssValidationView.jclinit <- function() {
    if (!NewCssValidationView.jclinitDone) {
        NewCssValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewCssValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NewCssValidationView.jinit_1 <- function(this, transformInfoInterface) {
        CssCustomizerView.jinit_1(this, transformInfoInterface)
        NewCssValidationView.jfields(this)
        this$styleValidationInterface <- CssStyleValidation.jnew_0()
    invisible(this)
}
NewCssValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(NewCssValidationView.jclass); NewCssValidationView.jinit_1(this, jp1); this }

NewCssValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewCssValidationView.jclass, "jm_toXmlDoc_0", NewCssValidationView.jvm_toXmlDoc_0)

NewCssValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$styleValidationInterface)
            }
            return(TRUE)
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
JR.defineMethod(NewCssValidationView.jclass, "jm_isValid_0", NewCssValidationView.jvm_isValid_0)

NewCssValidationView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(NewCssValidationView.jclass, "jm_validationInfo_0", NewCssValidationView.jvm_validationInfo_0)

NewCssValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewCssValidationView.jclass, "jm_toValidationInfoDoc_0", NewCssValidationView.jvm_toValidationInfoDoc_0)

NewCssValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewCssValidationView.jclass, "jm_toValidationInfoNode_1", NewCssValidationView.jvm_toValidationInfoNode_1)

NewCssValidationView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(NewCssValidationView.jclass, "jm_view_0", NewCssValidationView.jvm_view_0)

NewCssValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewCssValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewCssValidationView.jclass, "jm_getTransformInfoInterface_0", NewCssValidationView.jvm_getTransformInfoInterface_0)



