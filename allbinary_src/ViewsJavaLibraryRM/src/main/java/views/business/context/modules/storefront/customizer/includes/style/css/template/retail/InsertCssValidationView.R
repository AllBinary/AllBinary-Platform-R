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

InsertCssValidationView.jclass <- JR.newClass("InsertCssValidationView", function() CssCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
InsertCssValidationView.jclinitDone <- FALSE
InsertCssValidationView.jclinit <- function() {
    if (!InsertCssValidationView.jclinitDone) {
        InsertCssValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertCssValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

InsertCssValidationView.jinit_1 <- function(this, transformInfoInterface) {
        CssCustomizerView.jinit_1(this, transformInfoInterface)
        InsertCssValidationView.jfields(this)
        requestHashMap <- JR.send(NameSpaceRequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        this$styleValidationInterface <- CssStyleValidation.jnew_1(requestHashMap)
    invisible(this)
}
InsertCssValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertCssValidationView.jclass); InsertCssValidationView.jinit_1(this, jp1); this }

InsertCssValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertCssValidationView.jclass, "jm_toXmlDoc_0", InsertCssValidationView.jvm_toXmlDoc_0)

InsertCssValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started Validation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (JR.same(isValid, TRUE)) {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$styleValidationInterface)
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
JR.defineMethod(InsertCssValidationView.jclass, "jm_isValid_0", InsertCssValidationView.jvm_isValid_0)

InsertCssValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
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
JR.defineMethod(InsertCssValidationView.jclass, "jm_validationInfo_0", InsertCssValidationView.jvm_validationInfo_0)

InsertCssValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertCssValidationView.jclass, "jm_toValidationInfoDoc_0", InsertCssValidationView.jvm_toValidationInfoDoc_0)

InsertCssValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertCssValidationView.jclass, "jm_toValidationInfoNode_1", InsertCssValidationView.jvm_toValidationInfoNode_1)

InsertCssValidationView.jvm_view_0 <- function(this) {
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
JR.defineMethod(InsertCssValidationView.jclass, "jm_view_0", InsertCssValidationView.jvm_view_0)

InsertCssValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertCssValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertCssValidationView.jclass, "jm_getTransformInfoInterface_0", InsertCssValidationView.jvm_getTransformInfoInterface_0)



