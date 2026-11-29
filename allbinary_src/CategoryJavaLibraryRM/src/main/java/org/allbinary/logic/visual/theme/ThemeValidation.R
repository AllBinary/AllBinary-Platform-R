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
# package org.allbinary.logic.visual.theme

ThemeValidation.jclass <- JR.newClass("ThemeValidation", function() JObject.jclass, function() list(ThemeInterface.jclass, ValidationInterface.jclass, DomNodeInterface.jclass, CompositeTransformInfoInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, transformInfoInterface = NULL, styleValidationInterface = NULL, themeName = NULL, themePreviewImageName = NULL, webAppAbPath = NULL, categoryAbPath = NULL, fileAbPath = NULL), FALSE)
ThemeValidation.jclinitDone <- FALSE
ThemeValidation.jclinit <- function() {
    if (!ThemeValidation.jclinitDone) {
        ThemeValidation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThemeValidation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ThemeValidation.jinit_3 <- function(this, transformInfoInterface, cssStyleValidation, categoryThemePath) {
    JObject.jinit_0(this)
    ThemeValidation.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
        pathData <- AbPathData.jm_getInstance_0()
        pathUtil <- PathUtil.jm_getInstance_0()
        this$categoryAbPath <- JR.send(pathUtil, "jm_removeNameFromPath_1", categoryThemePath)
        this$themeName <- JR.send(pathData, "jm_getNameFromPath_1", categoryThemePath)
        this$styleValidationInterface <- cssStyleValidation
        JR.send(this, "jm_init_0")
    invisible(this)
}
ThemeValidation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ThemeValidation.jclass); ThemeValidation.jinit_3(this, jp1, jp2, jp3); this }

ThemeValidation.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
ThemeValidation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ThemeValidation.jclass); ThemeValidation.jinit_2(this, jp1, jp2); this }

ThemeValidation.jvm_init_0 <- function(this) {
        categoryFactoryInterface <- StoreThemeCategoryFactory.jnew_1(JR.send(this, "jm_getTransformInfoInterface_0"))
        categoryLoaderInterface <- CategoryLoaderFactory.jm_getInstance_1(categoryFactoryInterface)
        rootStoreThemeCategoryInterface <- JR.send(categoryFactoryInterface, "jm_getRootInstance_0")
        JR.send(this, "jm_init_1", rootStoreThemeCategoryInterface)
}
JR.defineMethod(ThemeValidation.jclass, "jm_init_0", ThemeValidation.jvm_init_0)

ThemeValidation.jvm_init_1 <- function(this, storeThemeCategoryInterface) {
        this$fileAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.toString(JR.send(storeThemeCategoryInterface, "jm_getRootFilePath_0"))), JR.str(JR.toString(this$categoryAbPath))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        this$webAppAbPath <- JR.send(storeThemeCategoryInterface, "jm_getWebAppPath_0")
}
JR.defineMethod(ThemeValidation.jclass, "jm_init_1", ThemeValidation.jvm_init_1)

ThemeValidation.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(ThemeValidation.jclass, "jm_getTransformInfoInterface_0", ThemeValidation.jvm_getTransformInfoInterface_0)

ThemeValidation.jvm_getName_0 <- function(this) {
        return(this$themeName)
}
JR.defineMethod(ThemeValidation.jclass, "jm_getName_0", ThemeValidation.jvm_getName_0)

ThemeValidation.jvm_getPreviewImageName_0 <- function(this) {
        return(this$themePreviewImageName)
}
JR.defineMethod(ThemeValidation.jclass, "jm_getPreviewImageName_0", ThemeValidation.jvm_getPreviewImageName_0)

ThemeValidation.jvm_getPreviewImagePath_0 <- function(this) {
        return(JR.concat(JR.str(JR.toString(this$webAppAbPath)), JR.str(JR.toString(this$categoryAbPath))))
}
JR.defineMethod(ThemeValidation.jclass, "jm_getPreviewImagePath_0", ThemeValidation.jvm_getPreviewImagePath_0)

ThemeValidation.jvm_getPath_0 <- function(this) {
        return(JR.toString(this$categoryAbPath))
}
JR.defineMethod(ThemeValidation.jclass, "jm_getPath_0", ThemeValidation.jvm_getPath_0)

ThemeValidation.jvm_getCssStyleValidation_0 <- function(this) {
        if (is.null(this$styleValidationInterface)) {
            cssStyleFileAbPath <- AbPath.jnew_2(JR.toString(this$fileAbPath), JR.concat(JR.str(JR.concat(JR.str(this$themeName), JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")))), JR.str(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"))))
            cryptFileReader <- CryptFileReader.jnew_2(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(CategoryData.jm_getInstance_0(), "ENCRYPTED_EXTENSION"))
            document <- DomDocumentHelper.jm_create_1(JR.send(cryptFileReader, "jm_get_1", cssStyleFileAbPath))
            this$styleValidationInterface <- CssStyleValidation.jnew_1(document)
        }
        return(this$styleValidationInterface)
}
JR.defineMethod(ThemeValidation.jclass, "jm_getCssStyleValidation_0", ThemeValidation.jvm_getCssStyleValidation_0)

ThemeValidation.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", JR.toString(this$categoryAbPath), AbSqlData.jstatic_MINSTRING(), AbSqlData.jstatic_MAXSTRING())) {
                isValid <- FALSE
            }
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$themeName, AbSqlData.jstatic_MINSTRING(), AbSqlData.jstatic_MAXSTRING())) {
                isValid <- FALSE
            }
            if (!JR.send(JR.send(JR.send(this, "jm_getCssStyleValidation_0"), "jm_isValid_0"), "jm_booleanValue_0")) {
                isValid <- FALSE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("End: ", JR.str(isValid)), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(isValid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ThemeValidation.jclass, "jm_isValid_0", ThemeValidation.jvm_isValid_0)

ThemeValidation.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Theme Validation Error")
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ThemeValidation.jclass, "jm_validationInfo_0", ThemeValidation.jvm_validationInfo_0)

ThemeValidation.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(ThemeValidation.jclass, "jm_toValidationInfoDoc_0", ThemeValidation.jvm_toValidationInfoDoc_0)

ThemeValidation.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(ThemeValidation.jclass, "jm_toValidationInfoNode_1", ThemeValidation.jvm_toValidationInfoNode_1)

ThemeValidation.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(ThemeValidation.jclass, "jm_getKey_0", ThemeValidation.jvm_getKey_0)

ThemeValidation.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getName_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getPath_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getPreviewImageName_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getPreviewImagePath_0"))
        return(vector)
}
JR.defineMethod(ThemeValidation.jclass, "jm_toVector_0", ThemeValidation.jvm_toVector_0)

ThemeValidation.jvm_toHashMap_0 <- function(this) {
        themeData <- ThemeData.jm_getInstance_0()
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(themeData, "NAME"), JR.send(this, "jm_getName_0"))
        JR.send(hashMap, "jm_put_2", JR.get(themeData, "PATH"), JR.send(this, "jm_getPath_0"))
        JR.send(hashMap, "jm_put_2", JR.get(themeData, "PREVIEW_IMAGE_NAME"), JR.send(this, "jm_getPreviewImageName_0"))
        JR.send(hashMap, "jm_put_2", JR.get(themeData, "PREVIEW_IMAGE_PATH"), JR.send(this, "jm_getPreviewImagePath_0"))
        return(hashMap)
}
JR.defineMethod(ThemeValidation.jclass, "jm_toHashMap_0", ThemeValidation.jvm_toHashMap_0)

ThemeValidation.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ThemeData.jm_getInstance_0(), "NAME"), JR.send(this, "jm_toHashMap_0"))
        domNodeInterface <- JR.send(this, "jm_getCssStyleValidation_0")
        JR.send(node, "jm_appendChild_1", JR.send(domNodeInterface, "jm_toXmlNode_1", document))
        return(node)
}
JR.defineMethod(ThemeValidation.jclass, "jm_toXmlNode_1", ThemeValidation.jvm_toXmlNode_1)



