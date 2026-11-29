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
# package views.business.context.modules.storefront.customizer.bodies.generic.title

NewTitleBodyValidationView.jclass <- JR.newClass("NewTitleBodyValidationView", function() TitleBodyCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
NewTitleBodyValidationView.jclinitDone <- FALSE
NewTitleBodyValidationView.jclinit <- function() {
    if (!NewTitleBodyValidationView.jclinitDone) {
        NewTitleBodyValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewTitleBodyValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NewTitleBodyValidationView.jinit_1 <- function(this, transformInfoInterface) {
        TitleBodyCustomizerView.jinit_1(this, transformInfoInterface)
        NewTitleBodyValidationView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "NewTitleBodyValidationView()")
        }
        this$titleBody <- TitleBodyValidation.jnew_0()
    invisible(this)
}
NewTitleBodyValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(NewTitleBodyValidationView.jclass); NewTitleBodyValidationView.jinit_1(this, jp1); this }

NewTitleBodyValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_toXmlDoc_0", NewTitleBodyValidationView.jvm_toXmlDoc_0)

NewTitleBodyValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$titleBody)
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
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_isValid_0", NewTitleBodyValidationView.jvm_isValid_0)

NewTitleBodyValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$titleBody, "jm_validationInfo_0"))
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
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_validationInfo_0", NewTitleBodyValidationView.jvm_validationInfo_0)

NewTitleBodyValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_toValidationInfoDoc_0", NewTitleBodyValidationView.jvm_toValidationInfoDoc_0)

NewTitleBodyValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_toValidationInfoNode_1", NewTitleBodyValidationView.jvm_toValidationInfoNode_1)

NewTitleBodyValidationView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_view_0", NewTitleBodyValidationView.jvm_view_0)

NewTitleBodyValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(NewTitleBodyValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(NewTitleBodyValidationView.jclass, "jm_getTransformInfoInterface_0", NewTitleBodyValidationView.jvm_getTransformInfoInterface_0)



