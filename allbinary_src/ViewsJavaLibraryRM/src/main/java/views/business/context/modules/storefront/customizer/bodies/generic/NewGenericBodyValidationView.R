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

NewGenericBodyValidationView.jclass <- JR.newClass("NewGenericBodyValidationView", function() GenericBodyCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
NewGenericBodyValidationView.jclinitDone <- FALSE
NewGenericBodyValidationView.jclinit <- function() {
    if (!NewGenericBodyValidationView.jclinitDone) {
        NewGenericBodyValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewGenericBodyValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NewGenericBodyValidationView.jinit_1 <- function(this, transformInfoInterface) {
        GenericBodyCustomizerView.jinit_1(this, transformInfoInterface)
        NewGenericBodyValidationView.jfields(this)
        this$body <- GenericBodyValidation.jnew_0()
    invisible(this)
}
NewGenericBodyValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(NewGenericBodyValidationView.jclass); NewGenericBodyValidationView.jinit_1(this, jp1); this }

NewGenericBodyValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_toXmlDoc_0", NewGenericBodyValidationView.jvm_toXmlDoc_0)

NewGenericBodyValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$body)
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
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_isValid_0", NewGenericBodyValidationView.jvm_isValid_0)

NewGenericBodyValidationView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_validationInfo_0", NewGenericBodyValidationView.jvm_validationInfo_0)

NewGenericBodyValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_toValidationInfoDoc_0", NewGenericBodyValidationView.jvm_toValidationInfoDoc_0)

NewGenericBodyValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_toValidationInfoNode_1", NewGenericBodyValidationView.jvm_toValidationInfoNode_1)

NewGenericBodyValidationView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_view_0", NewGenericBodyValidationView.jvm_view_0)

NewGenericBodyValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewGenericBodyValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewGenericBodyValidationView.jclass, "jm_getTransformInfoInterface_0", NewGenericBodyValidationView.jvm_getTransformInfoInterface_0)



