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

InsertTitleBodyValidationView.jclass <- JR.newClass("InsertTitleBodyValidationView", function() TitleBodyCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
InsertTitleBodyValidationView.jclinitDone <- FALSE
InsertTitleBodyValidationView.jclinit <- function() {
    if (!InsertTitleBodyValidationView.jclinitDone) {
        InsertTitleBodyValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertTitleBodyValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InsertTitleBodyValidationView.jinit_1 <- function(this, transformInfoInterface) {
        TitleBodyCustomizerView.jinit_1(this, transformInfoInterface)
        InsertTitleBodyValidationView.jfields(this)
        requestHashMap <- JR.send(RequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        this$titleBody <- TitleBodyValidation.jnew_1(requestHashMap)
    invisible(this)
}
InsertTitleBodyValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertTitleBodyValidationView.jclass); InsertTitleBodyValidationView.jinit_1(this, jp1); this }

InsertTitleBodyValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_toXmlDoc_0", InsertTitleBodyValidationView.jvm_toXmlDoc_0)

InsertTitleBodyValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started Validation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            isValid <- JR.send(this$titleBody, "jm_isValid_0")
            if (JR.same(isValid, TRUE)) {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$titleBody)
            }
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
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_isValid_0", InsertTitleBodyValidationView.jvm_isValid_0)

InsertTitleBodyValidationView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_validationInfo_0", InsertTitleBodyValidationView.jvm_validationInfo_0)

InsertTitleBodyValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_toValidationInfoDoc_0", InsertTitleBodyValidationView.jvm_toValidationInfoDoc_0)

InsertTitleBodyValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_toValidationInfoNode_1", InsertTitleBodyValidationView.jvm_toValidationInfoNode_1)

InsertTitleBodyValidationView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(JR.send(StoreCustomizerComponentUtil.jm_getInstance_0(), "jm_generate_2", this$abeClientInformation, JR.send(this, "jm_getTransformInfoInterface_0")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_view_0", InsertTitleBodyValidationView.jvm_view_0)

InsertTitleBodyValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertTitleBodyValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertTitleBodyValidationView.jclass, "jm_getTransformInfoInterface_0", InsertTitleBodyValidationView.jvm_getTransformInfoInterface_0)



