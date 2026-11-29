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
# package org.allbinary.business.category.properties.root.store

RootStoreCategoryProperties.jclass <- JR.newClass("RootStoreCategoryProperties", function() JObject.jclass, function() list(RootCategoryPropertiesInterface.jclass, CategoryPropertiesInterface.jclass),
    list(logUtil = NULL, pathData = NULL, fileAbPath = NULL, abPath = NULL, category = NULL, isRealRoot = FALSE, webAppAbPath = NULL, transformInfoInterface = NULL), FALSE)
RootStoreCategoryProperties.jclinitDone <- FALSE
RootStoreCategoryProperties.jclinit <- function() {
    if (!RootStoreCategoryProperties.jclinitDone) {
        RootStoreCategoryProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RootStoreCategoryProperties.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$pathData <- AbPathData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RootStoreCategoryProperties.jinit_1 <- function(this, transformInfoInterface) {
    JObject.jinit_0(this)
    RootStoreCategoryProperties.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
        this$abPath <- AbPath.jm_createAbPath_0()
        this$category <- JR.get(CategoryData.jm_getInstance_0(), "ROOTCATEGORY")
        this$isRealRoot <- TRUE
        JR.send(this, "jm_initPath_0")
        JR.send(this, "jm_log_0")
    invisible(this)
}
RootStoreCategoryProperties.jnew_1 <- function(jp1) { this <- JR.newObject(RootStoreCategoryProperties.jclass); RootStoreCategoryProperties.jinit_1(this, jp1); this }

RootStoreCategoryProperties.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
RootStoreCategoryProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RootStoreCategoryProperties.jclass); RootStoreCategoryProperties.jinit_2(this, jp1, jp2); this }

RootStoreCategoryProperties.jvm_initPath_0 <- function(this) {
        transformInfoHttpStoreInterface <- this$transformInfoInterface
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(transformInfoHttpStoreInterface, "jm_getStoreName_0"))
        postPath <- JR.concat(JR.str(JR.send(storeFrontInterface, "jm_getCurrentHostNamePath_0")), JR.str(JR.send(storeFrontInterface, "jm_getCategoryPath_0")))
        httpServletRequest <- JR.send(JR.send(transformInfoHttpStoreInterface, "jm_getPageContext_0"), "jm_getRequest_0")
        this$webAppAbPath <- AbPath.jnew_2(JR.concat(JR.str(JR.send(httpServletRequest, "jm_getContextPath_0")), JR.str(postPath)), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this, "jm_setRootFilePath_1", AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getMainPath_0()), JR.str(postPath)), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_initPath_0", RootStoreCategoryProperties.jvm_initPath_0)

RootStoreCategoryProperties.jvm_isRealRoot_0 <- function(this) {
        return(this$isRealRoot)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_isRealRoot_0", RootStoreCategoryProperties.jvm_isRealRoot_0)

RootStoreCategoryProperties.jvm_isRoot_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_isRoot_0", RootStoreCategoryProperties.jvm_isRoot_0)

RootStoreCategoryProperties.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getValue_0"))
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getKey_0", RootStoreCategoryProperties.jvm_getKey_0)

RootStoreCategoryProperties.jvm_setPath_1 <- function(this, path) {
        this$abPath <- path
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_setPath_1", RootStoreCategoryProperties.jvm_setPath_1)

RootStoreCategoryProperties.jvm_setRootFilePath_1 <- function(this, value) {
        this$fileAbPath <- value
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_setRootFilePath_1", RootStoreCategoryProperties.jvm_setRootFilePath_1)

RootStoreCategoryProperties.jvm_getRootFilePath_0 <- function(this) {
        return(this$fileAbPath)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getRootFilePath_0", RootStoreCategoryProperties.jvm_getRootFilePath_0)

RootStoreCategoryProperties.jvm_getValue_0 <- function(this) {
        return(this$category)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getValue_0", RootStoreCategoryProperties.jvm_getValue_0)

RootStoreCategoryProperties.jvm_getWebAppPath_0 <- function(this) {
        return(this$webAppAbPath)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getWebAppPath_0", RootStoreCategoryProperties.jvm_getWebAppPath_0)

RootStoreCategoryProperties.jvm_getPath_1 <- function(this, categoryHierarchyInterface) {
        return(this$abPath)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getPath_1", RootStoreCategoryProperties.jvm_getPath_1)

RootStoreCategoryProperties.jvm_getFileName_0 <- function(this) {
        return(JR.concat(JR.str(JR.concat(JR.str(JR.send(this, "jm_getValue_0")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")))), JR.str(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"))))
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_getFileName_0", RootStoreCategoryProperties.jvm_getFileName_0)

RootStoreCategoryProperties.jvm_setValue_1 <- function(this, value) {
        this$category <- value
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_setValue_1", RootStoreCategoryProperties.jvm_setValue_1)

RootStoreCategoryProperties.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_isValid_0", RootStoreCategoryProperties.jvm_isValid_0)

RootStoreCategoryProperties.jvm_toHashMap_0 <- function(this) {
        categoryHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(categoryHashMap, "jm_put_2", JR.get(CategoryData.jm_getInstance_0(), "NAME"), JR.send(this, "jm_getValue_0"))
        return(categoryHashMap)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_toHashMap_0", RootStoreCategoryProperties.jvm_toHashMap_0)

RootStoreCategoryProperties.jvm_toVector_0 <- function(this) {
        categoryVector <- BasicArrayListD.jnew_0()
        JR.send(categoryVector, "jm_add_1", JR.send(this, "jm_getValue_0"))
        return(categoryVector)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_toVector_0", RootStoreCategoryProperties.jvm_toVector_0)

RootStoreCategoryProperties.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_toValidationInfoDoc_0", RootStoreCategoryProperties.jvm_toValidationInfoDoc_0)

RootStoreCategoryProperties.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_toValidationInfoNode_1", RootStoreCategoryProperties.jvm_toValidationInfoNode_1)

RootStoreCategoryProperties.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_validationInfo_0", RootStoreCategoryProperties.jvm_validationInfo_0)

RootStoreCategoryProperties.jvm_log_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "filePath = "), "jm_append_1", JR.toString(this$fileAbPath)), "jm_append_1", "\npath = "), "jm_append_1", JR.toString(this$abPath)), "jm_append_1", "\ncategory = "), "jm_append_1", this$category)), this, "log()")
        }
}
JR.defineMethod(RootStoreCategoryProperties.jclass, "jm_log_0", RootStoreCategoryProperties.jvm_log_0)



