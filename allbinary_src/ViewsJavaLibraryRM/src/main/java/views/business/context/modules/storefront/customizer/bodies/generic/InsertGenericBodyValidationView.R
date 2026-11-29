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

InsertGenericBodyValidationView.jclass <- JR.newClass("InsertGenericBodyValidationView", function() GenericBodyCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
InsertGenericBodyValidationView.jclinitDone <- FALSE
InsertGenericBodyValidationView.jclinit <- function() {
    if (!InsertGenericBodyValidationView.jclinitDone) {
        InsertGenericBodyValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertGenericBodyValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InsertGenericBodyValidationView.jinit_1 <- function(this, transformInfoInterface) {
        GenericBodyCustomizerView.jinit_1(this, transformInfoInterface)
        InsertGenericBodyValidationView.jfields(this)
        requestHashMap <- JR.send(RequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        this$body <- GenericBodyValidation.jnew_1(requestHashMap)
    invisible(this)
}
InsertGenericBodyValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertGenericBodyValidationView.jclass); InsertGenericBodyValidationView.jinit_1(this, jp1); this }

InsertGenericBodyValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_toXmlDoc_0", InsertGenericBodyValidationView.jvm_toXmlDoc_0)

InsertGenericBodyValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started Validation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            isValid <- JR.send(this$body, "jm_isValid_0")
            if (JR.same(isValid, TRUE)) {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$body)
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
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_isValid_0", InsertGenericBodyValidationView.jvm_isValid_0)

InsertGenericBodyValidationView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_validationInfo_0", InsertGenericBodyValidationView.jvm_validationInfo_0)

InsertGenericBodyValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_toValidationInfoDoc_0", InsertGenericBodyValidationView.jvm_toValidationInfoDoc_0)

InsertGenericBodyValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_toValidationInfoNode_1", InsertGenericBodyValidationView.jvm_toValidationInfoNode_1)

InsertGenericBodyValidationView.jvm_view_0 <- function(this) {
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
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_view_0", InsertGenericBodyValidationView.jvm_view_0)

InsertGenericBodyValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertGenericBodyValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertGenericBodyValidationView.jclass, "jm_getTransformInfoInterface_0", InsertGenericBodyValidationView.jvm_getTransformInfoInterface_0)



