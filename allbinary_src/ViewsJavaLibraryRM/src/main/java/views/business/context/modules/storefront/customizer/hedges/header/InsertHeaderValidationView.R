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
# package views.business.context.modules.storefront.customizer.hedges.header

InsertHeaderValidationView.jclass <- JR.newClass("InsertHeaderValidationView", function() TopBarView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, LOGOPATH = NULL), FALSE)
InsertHeaderValidationView.jclinitDone <- FALSE
InsertHeaderValidationView.jclinit <- function() {
    if (!InsertHeaderValidationView.jclinitDone) {
        InsertHeaderValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertHeaderValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$LOGOPATH <- "logo/"
    invisible(NULL)
}

InsertHeaderValidationView.jinit_1 <- function(this, transformInfoInterface) {
        TopBarView.jinit_1(this, transformInfoInterface)
        InsertHeaderValidationView.jfields(this)
        multipartRequestHashMap <- JR.send(MultipartRequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0"))
        fullPath <- JR.concat(JR.str(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")))), JR.str(this$LOGOPATH))
        JR.send(multipartRequestHashMap, "jm_put_2", JR.get(LogoData.jm_getInstance_0(), "IMAGEPATH"), fullPath)
        this$heading <- HeadingValidation.jnew_1(multipartRequestHashMap)
    invisible(this)
}
InsertHeaderValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertHeaderValidationView.jclass); InsertHeaderValidationView.jinit_1(this, jp1); this }

InsertHeaderValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_toXmlDoc_0", InsertHeaderValidationView.jvm_toXmlDoc_0)

InsertHeaderValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "topbarValidation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            isValid <- JR.send(this$heading, "jm_isValid_0")
            if (JR.same(isValid, TRUE)) {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this)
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
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_isValid_0", InsertHeaderValidationView.jvm_isValid_0)

InsertHeaderValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this$heading, "jm_validationInfo_0"))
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
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_validationInfo_0", InsertHeaderValidationView.jvm_validationInfo_0)

InsertHeaderValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_toValidationInfoDoc_0", InsertHeaderValidationView.jvm_toValidationInfoDoc_0)

InsertHeaderValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_toValidationInfoNode_1", InsertHeaderValidationView.jvm_toValidationInfoNode_1)

InsertHeaderValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertHeaderValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertHeaderValidationView.jclass, "jm_getTransformInfoInterface_0", InsertHeaderValidationView.jvm_getTransformInfoInterface_0)



