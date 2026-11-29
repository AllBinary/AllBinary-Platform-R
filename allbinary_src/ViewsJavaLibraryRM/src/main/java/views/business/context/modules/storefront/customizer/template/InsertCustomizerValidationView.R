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
# package views.business.context.modules.storefront.customizer.template

#Sets Template Type
InsertCustomizerValidationView.jclass <- JR.newClass("InsertCustomizerValidationView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL, viewName = NULL), FALSE)
InsertCustomizerValidationView.jclinitDone <- FALSE
InsertCustomizerValidationView.jclinit <- function() {
    if (!InsertCustomizerValidationView.jclinitDone) {
        InsertCustomizerValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InsertCustomizerValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InsertCustomizerValidationView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        InsertCustomizerValidationView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        requestHashMap <- JR.send(RequestParams.jnew_1(JR.send(this, "jm_getPageContext_0")), "jm_toHashMap_0")
        this$viewName <- JR.send(requestHashMap, "jm_get_1", JR.get(TransformInfoData.jm_getInstance_0(), "NAME"))
    invisible(this)
}
InsertCustomizerValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(InsertCustomizerValidationView.jclass); InsertCustomizerValidationView.jinit_1(this, jp1); this }

InsertCustomizerValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Started Validation", this, JR.get(this$commonStrings, "IS_VALID"))
            }
            isValid <- TRUE
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$viewName)) {
                isValid <- FALSE
            } else {
                objectConfig <- NoTemplateTransformInfoObjectConfig.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0"), "jm_toXmlDoc_0"))
                componentVector <- JR.send(objectConfig, "jm_getGroupTransforms_0")
                size <- JR.send(componentVector, "jm_size_0")
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "Pointing ")
                    JR.send(stringBuffer, "jm_appendint_1", JR.send(componentVector, "jm_size_0"))
                    JR.send(stringBuffer, "jm_append_1", " Components")
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                }
                {
                    index <- 0
                    while (index < size) {
                    transformInfo <- JR.send(componentVector, "jm_get_1", index)
                    transformInfoName <- JR.send(transformInfo, "jm_getName_0")
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat("Setting Template Component with ViewName: ", JR.str(transformInfoName)), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    componentInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, transformInfoName, JR.send(this, "jm_getTransformInfoInterface_0"))
                    templateViewObjectConfig <- InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), JR.send(JR.send(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0"), "jm_toXmlDoc_0"))
                    storeName <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")
                    endIndex <- JR.i32(JR.indexOf(this$viewName, storeName) + JR.length(storeName))
                    storePrepend <- JR.substring(this$viewName, 0, endIndex)
                    viewNamePostfix <- JR.substring(this$viewName, endIndex, JR.length(this$viewName))
                    newViewNameStringBuffer <- StringMaker.jnew_0()
                    JR.send(newViewNameStringBuffer, "jm_append_1", storePrepend)
                    commonSeps <- CommonSeps.jm_getInstance_0()
                    transformInfosData <- TransformInfosData.jm_getInstance_0()
                    if (JR.indexOf(transformInfoName, JR.get(transformInfosData, "SMALL_PREVIEW")) >= 0) {
                        JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
                        JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(transformInfosData, "SMALL_PREVIEW"))
                    } else if (JR.indexOf(transformInfoName, JR.get(transformInfosData, "PREVIEW")) >= 0) {
                        JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
                        JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(transformInfosData, "PREVIEW"))
                    }
                    JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
                    JR.send(newViewNameStringBuffer, "jm_append_1", viewNamePostfix)
                    if (JR.indexOf(transformInfoName, GeneratorTransformInfoData.jstatic_NAME()) >= 0) {
                        JR.send(newViewNameStringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
                        JR.send(newViewNameStringBuffer, "jm_append_1", GeneratorTransformInfoData.jstatic_NAME())
                    }
                    newViewName <- JR.toString(newViewNameStringBuffer)
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", "Template Component: ")
                        JR.send(stringBuffer, "jm_append_1", transformInfoName)
                        JR.send(stringBuffer, "jm_append_1", "\n Now Pointing To View Name: ")
                        JR.send(stringBuffer, "jm_append_1", newViewName)
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    JR.send(templateViewObjectConfig, "jm_set_1", newViewName)
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", "Template Component: ")
                        JR.send(stringBuffer, "jm_append_1", transformInfoName)
                        JR.send(stringBuffer, "jm_append_1", "\n with ObjectConfig: ")
                        JR.send(stringBuffer, "jm_append_1", JR.toString(templateViewObjectConfig))
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    JR.send(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), "jm_setObjectConfigInterface_1", templateViewObjectConfig)
                    updatedTransformInfoHashMap <- JR.send(JR.send(componentInterface, "jm_getTransformInfoInterface_0"), "jm_toHashMap_0")
                    JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_update_1", updatedTransformInfoHashMap)
                        index <- JR.i32(index + 1)
                    }
                }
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
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_isValid_0", InsertCustomizerValidationView.jvm_isValid_0)

InsertCustomizerValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Error: Template Name Is Empty.")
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
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_validationInfo_0", InsertCustomizerValidationView.jvm_validationInfo_0)

InsertCustomizerValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_toValidationInfoDoc_0", InsertCustomizerValidationView.jvm_toValidationInfoDoc_0)

InsertCustomizerValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_toValidationInfoNode_1", InsertCustomizerValidationView.jvm_toValidationInfoNode_1)

InsertCustomizerValidationView.jvm_view_0 <- function(this) {
        return(JR.send(ValidationOnlyTempUtil.jm_getInstance_0(), "jm_view_1", this))
}
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_view_0", InsertCustomizerValidationView.jvm_view_0)

InsertCustomizerValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(InsertCustomizerValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(InsertCustomizerValidationView.jclass, "jm_getTransformInfoInterface_0", InsertCustomizerValidationView.jvm_getTransformInfoInterface_0)



