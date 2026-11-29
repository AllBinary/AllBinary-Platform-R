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
# package org.allbinary.business.category.properties.root

RootCategoryPropertiesAbstract.jclass <- JR.newClass("RootCategoryPropertiesAbstract", function() JObject.jclass, function() list(RootCategoryPropertiesInterface.jclass),
    list(category = NULL, fileName = NULL), FALSE)
RootCategoryPropertiesAbstract.jclinitDone <- FALSE
RootCategoryPropertiesAbstract.jclinit <- function() {
    if (!RootCategoryPropertiesAbstract.jclinitDone) {
        RootCategoryPropertiesAbstract.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RootCategoryPropertiesAbstract.jfields <- function(this) {
    this$category <- JR.get(CategoryData.jm_getInstance_0(), "ROOTCATEGORY")
    this$fileName <- JR.concat(JR.str(JR.concat(JR.str(this$category), JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")))), JR.str(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION")))
    invisible(NULL)
}

RootCategoryPropertiesAbstract.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RootCategoryPropertiesAbstract.jfields(this)
    invisible(this)
}
RootCategoryPropertiesAbstract.jnew_0 <- function() { this <- JR.newObject(RootCategoryPropertiesAbstract.jclass); RootCategoryPropertiesAbstract.jinit_0(this); this }

RootCategoryPropertiesAbstract.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getValue_0"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getKey_0", RootCategoryPropertiesAbstract.jvm_getKey_0)

RootCategoryPropertiesAbstract.jvm_getValue_0 <- function(this) {
        return(this$category)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getValue_0", RootCategoryPropertiesAbstract.jvm_getValue_0)

RootCategoryPropertiesAbstract.jvm_setValue_1 <- function(this, value) {
        JR.throw(Exception.jnew_1("No Value Allowed"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_setValue_1", RootCategoryPropertiesAbstract.jvm_setValue_1)

RootCategoryPropertiesAbstract.jvm_setRootFilePath_1 <- function(this, jp1) {
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_setRootFilePath_1", RootCategoryPropertiesAbstract.jvm_setRootFilePath_1)

RootCategoryPropertiesAbstract.jvm_getRootFilePath_0 <- function(this) {
        JR.throw(Exception.jnew_1("No Value Allowed"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getRootFilePath_0", RootCategoryPropertiesAbstract.jvm_getRootFilePath_0)

RootCategoryPropertiesAbstract.jvm_isRealRoot_0 <- function(this) {
        JR.throw(Exception.jnew_1("No A Real Root"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_isRealRoot_0", RootCategoryPropertiesAbstract.jvm_isRealRoot_0)

RootCategoryPropertiesAbstract.jvm_isRoot_0 <- function(this) {
        JR.throw(Exception.jnew_1("Root but not implemented"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_isRoot_0", RootCategoryPropertiesAbstract.jvm_isRoot_0)

RootCategoryPropertiesAbstract.jvm_getWebAppPath_1 <- function(this, categoryHierarchyInterface) {
        JR.throw(Exception.jnew_1("Not Root"))
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getWebAppPath_1", RootCategoryPropertiesAbstract.jvm_getWebAppPath_1)

RootCategoryPropertiesAbstract.jvm_getPath_1 <- function(this, categoryHierarchyInterface) {
        return(AbPath.jm_createAbPath_0())
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getPath_1", RootCategoryPropertiesAbstract.jvm_getPath_1)

RootCategoryPropertiesAbstract.jvm_getFileName_0 <- function(this) {
        return(this$fileName)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_getFileName_0", RootCategoryPropertiesAbstract.jvm_getFileName_0)

RootCategoryPropertiesAbstract.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_isValid_0", RootCategoryPropertiesAbstract.jvm_isValid_0)

RootCategoryPropertiesAbstract.jvm_toHashMap_0 <- function(this) {
        categoryHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(categoryHashMap, "jm_put_2", JR.get(CategoryData.jm_getInstance_0(), "NAME"), this$category)
        return(categoryHashMap)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_toHashMap_0", RootCategoryPropertiesAbstract.jvm_toHashMap_0)

RootCategoryPropertiesAbstract.jvm_toVector_0 <- function(this) {
        categoryVector <- BasicArrayListD.jnew_0()
        JR.send(categoryVector, "jm_add_1", this$category)
        return(categoryVector)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_toVector_0", RootCategoryPropertiesAbstract.jvm_toVector_0)

RootCategoryPropertiesAbstract.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_toValidationInfoDoc_0", RootCategoryPropertiesAbstract.jvm_toValidationInfoDoc_0)

RootCategoryPropertiesAbstract.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_toValidationInfoNode_1", RootCategoryPropertiesAbstract.jvm_toValidationInfoNode_1)

RootCategoryPropertiesAbstract.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(RootCategoryPropertiesAbstract.jclass, "jm_validationInfo_0", RootCategoryPropertiesAbstract.jvm_validationInfo_0)



