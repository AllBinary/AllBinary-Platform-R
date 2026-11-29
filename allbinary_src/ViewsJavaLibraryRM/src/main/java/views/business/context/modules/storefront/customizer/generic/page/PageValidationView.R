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
# package views.business.context.modules.storefront.customizer.generic.page

PageValidationView.jclass <- JR.newClass("PageValidationView", function() PageView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
PageValidationView.jclinitDone <- FALSE
PageValidationView.jclinit <- function() {
    if (!PageValidationView.jclinitDone) {
        PageValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PageValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PageValidationView.jinit_1 <- function(this, transformInfoInterface) {
        PageView.jinit_1(this, transformInfoInterface)
        PageValidationView.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("View Name: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "PageViewValidation()")
        }
    invisible(this)
}
PageValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(PageValidationView.jclass); PageValidationView.jinit_1(this, jp1); this }

PageValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
            pageObjectConfigInterface <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0")
            allViewsToBeModifiedVector <- JR.send(pageObjectConfigInterface, "jm_getGroupTransforms_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Views To Be Modified: ", JR.str(JR.send(allViewsToBeModifiedVector, "jm_size_0"))), this, "get(transformInfoInterface)")
            }
            size <- JR.send(allViewsToBeModifiedVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                transformInfoInterface <- JR.send(allViewsToBeModifiedVector, "jm_get_1", index)
                viewNameOfViewToBeModified <- JR.send(transformInfoInterface, "jm_getName_0")
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", " is modifying view: ")
                    JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
                }
                httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
                specifiedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewNameOfViewToBeModified, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", " is adding data to view: ")
                    JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "insert()")
                }
                hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                title <- JR.send(JR.send(specifiedTransformInfoInterface, "jm_getName_0"), "jm_substring_1", JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"), "jm_length_0"))
                if (JR.compareTo(title, "index") == 0) {
                    JR.send(hashMap, "jm_put_2", JR.get(TitleData.jm_getInstance_0(), "TEXT"), JR.concat(JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")), " - Home Page"))
                } else {
                    JR.send(hashMap, "jm_put_2", JR.get(TitleData.jm_getInstance_0(), "TEXT"), JR.concat(JR.str(JR.concat(JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")), " -")), JR.str(title)))
                }
                pageValidation <- PageValidation.jnew_1(hashMap)
                if (JR.same(JR.send(pageValidation, "jm_isValid_0"), FALSE)) {
                    isValid <- FALSE
                }
                if (JR.same(isValid, TRUE)) {
                    document <- DomDocumentHelper.jm_create_0()
                    JR.send(document, "jm_appendChild_1", JR.send(pageValidation, "jm_toXmlNode_1", document))
                    documentString <- XmlDocumentHelper.jm_toString_1(document)
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                        stringBuffer <- StringMaker.jnew_0()
                        JR.send(stringBuffer, "jm_append_1", viewNameOfViewToBeModified)
                        JR.send(stringBuffer, "jm_append_1", " is changing data in ")
                        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(specifiedTransformInfoInterface, "jm_getDataFilePath_0")))
                        JR.send(stringBuffer, "jm_append_1", " to the following data:\n")
                        JR.send(stringBuffer, "jm_append_1", documentString)
                        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
                    }
                    JR.send(CustomizerUtil.jm_getInstance_0(), "jm_write_2", specifiedTransformInfoInterface, documentString)
                }
                    index <- JR.i32(index + 1)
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
JR.defineMethod(PageValidationView.jclass, "jm_isValid_0", PageValidationView.jvm_isValid_0)

PageValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            transformInfoEntityInterface <- TransformInfoEntityBuilder.jm_getInstance_0()
            objectConfig <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getObjectConfigInterface_0")
            httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
            allViewsToBeModifiedVector <- JR.send(objectConfig, "jm_getGroupTransforms_0")
            size <- JR.send(allViewsToBeModifiedVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                transformInfoInterface <- JR.send(allViewsToBeModifiedVector, "jm_get_1", index)
                viewNameOfViewToBeModified <- JR.send(transformInfoInterface, "jm_getName_0")
                specifiedTransformInfoInterface <- JR.send(transformInfoEntityInterface, "jm_get_3", viewNameOfViewToBeModified, JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0"), JR.send(httpTransformInfoInterface, "jm_getPageContext_0"))
                hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                title <- JR.send(JR.send(specifiedTransformInfoInterface, "jm_getName_0"), "jm_substring_1", JR.send(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"), "jm_length_0"))
                if (JR.compareTo(title, "index") == 0) {
                    JR.send(hashMap, "jm_put_2", JR.get(TitleData.jm_getInstance_0(), "TEXT"), JR.concat(JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")), " - Home Page"))
                } else {
                    JR.send(hashMap, "jm_put_2", JR.get(TitleData.jm_getInstance_0(), "TEXT"), JR.concat(JR.str(JR.concat(JR.str(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")), " -")), JR.str(title)))
                }
                pageValidation <- PageValidation.jnew_1(hashMap)
                if (JR.same(JR.send(pageValidation, "jm_isValid_0"), FALSE)) {
                    JR.send(stringBuffer, "jm_append_1", JR.concat("TransformInfo Name for PageValidation:", JR.str(JR.send(specifiedTransformInfoInterface, "jm_getName_0"))))
                    JR.send(stringBuffer, "jm_append_1", JR.concat("PageValidation:", JR.str(hashMap)))
                    JR.send(stringBuffer, "jm_append_1", JR.concat("PageValidation Info:", JR.str(JR.send(pageValidation, "jm_validationInfo_0"))))
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("An auto generated page name was invalid.")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PageValidationView.jclass, "jm_validationInfo_0", PageValidationView.jvm_validationInfo_0)

PageValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(PageValidationView.jclass, "jm_toValidationInfoDoc_0", PageValidationView.jvm_toValidationInfoDoc_0)

PageValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(PageValidationView.jclass, "jm_toValidationInfoNode_1", PageValidationView.jvm_toValidationInfoNode_1)

PageValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(PageValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(PageValidationView.jclass, "jm_getTransformInfoInterface_0", PageValidationView.jvm_getTransformInfoInterface_0)



