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
# package views.business.context.modules.storefront.customizer.includes.style.theme

InsertThemeValidationView.jclass <- JR.newClass("InsertThemeValidationView", function() ThemeCustomizerView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, requestHashMap = NULL), FALSE)
InsertThemeValidationView.jclinitDone <- FALSE
InsertThemeValidationView.jclinit <- function() {
    if (!InsertThemeValidationView.jclinitDone) {
        InsertThemeValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertThemeValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InsertThemeValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ThemeCustomizerView.jinit_1(this, transformInfoInterface)
        InsertThemeValidationView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, "started")
        }
        this$requestHashMap <- JR.send(NameSpaceRequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, "begin loading theme")
        }
    invisible(this)
}
InsertThemeValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertThemeValidationView.jclass); InsertThemeValidationView.jinit_1(this, jp1); this }

InsertThemeValidationView.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertThemeValidationView.jclass, "jm_toXmlDoc_0", InsertThemeValidationView.jvm_toXmlDoc_0)

InsertThemeValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started Validation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            themeValidation <- ThemeValidation.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), this$requestHashMap)
            if (JR.same(JR.send(themeValidation, "jm_isValid_0"), FALSE)) {
                isValid <- FALSE
            }
            this$validationInterface <- JR.send(themeValidation, "jm_getCssStyleValidation_0")
            isValid <- JR.send(this$validationInterface, "jm_isValid_0")
            if (JR.same(isValid, TRUE)) {
                JR.send(CustomizerUtil.jm_getInstance_0(), "jm_insert_2", JR.send(this, "jm_getTransformInfoInterface_0"), this$validationInterface)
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
JR.defineMethod(InsertThemeValidationView.jclass, "jm_isValid_0", InsertThemeValidationView.jvm_isValid_0)

InsertThemeValidationView.jvm_validationInfo_0 <- function(this) {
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
JR.defineMethod(InsertThemeValidationView.jclass, "jm_validationInfo_0", InsertThemeValidationView.jvm_validationInfo_0)

InsertThemeValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertThemeValidationView.jclass, "jm_toValidationInfoDoc_0", InsertThemeValidationView.jvm_toValidationInfoDoc_0)

InsertThemeValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertThemeValidationView.jclass, "jm_toValidationInfoNode_1", InsertThemeValidationView.jvm_toValidationInfoNode_1)

InsertThemeValidationView.jvm_view_0 <- function(this) {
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
JR.defineMethod(InsertThemeValidationView.jclass, "jm_view_0", InsertThemeValidationView.jvm_view_0)

InsertThemeValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertThemeValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertThemeValidationView.jclass, "jm_getTransformInfoInterface_0", InsertThemeValidationView.jvm_getTransformInfoInterface_0)



