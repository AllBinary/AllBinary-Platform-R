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
# package org.allbinary.business.category.properties

CategoryProperties.jclass <- JR.newClass("CategoryProperties", function() JObject.jclass, function() list(CategoryPropertiesInterface.jclass),
    list(logUtil = NULL, category = NULL), FALSE)
CategoryProperties.jcell_MAXDEPTH <- 0
CategoryProperties.jclinitDone <- FALSE
CategoryProperties.jclinit <- function() {
    if (!CategoryProperties.jclinitDone) {
        CategoryProperties.jclinitDone <<- TRUE
        CategoryProperties.jcell_MAXDEPTH <<- 100
    }
    invisible(NULL)
}
CategoryProperties.jstatic_MAXDEPTH <- function() { CategoryProperties.jclinit(); CategoryProperties.jcell_MAXDEPTH }
CategoryProperties.jsetstatic_MAXDEPTH <- function(jvalue) { CategoryProperties.jclinit(); CategoryProperties.jcell_MAXDEPTH <<- jvalue; invisible(jvalue) }

CategoryProperties.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CategoryProperties.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CategoryProperties.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryProperties.jclass); CategoryProperties.jinit_1(this, jp1); this }

CategoryProperties.jvm_isRealRoot_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(CategoryProperties.jclass, "jm_isRealRoot_0", CategoryProperties.jvm_isRealRoot_0)

CategoryProperties.jvm_isRoot_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(CategoryProperties.jclass, "jm_isRoot_0", CategoryProperties.jvm_isRoot_0)

CategoryProperties.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getValue_0"))
}
JR.defineMethod(CategoryProperties.jclass, "jm_getKey_0", CategoryProperties.jvm_getKey_0)

CategoryProperties.jvm_getValue_0 <- function(this) {
        return(this$category)
}
JR.defineMethod(CategoryProperties.jclass, "jm_getValue_0", CategoryProperties.jvm_getValue_0)

CategoryProperties.jvm_getPath_1 <- function(this, categoryHierarchyInterface) {
        abPathData <- AbPathData.jm_getInstance_0()
        pathStringBuffer <- StringMaker.jnew_0()
        list <- BasicArrayListD.jnew_0()
        nextParentCategoryInterface <- JR.send(categoryHierarchyInterface, "jm_getParent_0")
        if (!JR.same(this, JR.send(nextParentCategoryInterface, "jm_getProperties_0"))) {
            depthIndex <- 0
            while (!is.null(nextParentCategoryInterface)) {
                if (JR.send(JR.send(nextParentCategoryInterface, "jm_getProperties_0"), "jm_isRealRoot_0")) {
                    break
                }
                if (JR.send(JR.send(nextParentCategoryInterface, "jm_getProperties_0"), "jm_isRoot_0")) {
                    JR.send(list, "jm_addAt_2", 0, JR.toString(JR.send(nextParentCategoryInterface, "jm_getPath_0")))
                } else {
                    JR.send(pathStringBuffer, "jm_delete_2", 0, JR.send(pathStringBuffer, "jm_length_0"))
                    JR.send(list, "jm_addAt_2", 0, JR.toString(JR.send(JR.send(pathStringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR")), "jm_append_1", JR.send(JR.send(nextParentCategoryInterface, "jm_getProperties_0"), "jm_getValue_0"))))
                }
                if (JR.same(nextParentCategoryInterface, JR.send(JR.send(nextParentCategoryInterface, "jm_getHierarchy_0"), "jm_getParent_0"))) {
                    break
                }
                nextParentCategoryInterface <- JR.send(JR.send(nextParentCategoryInterface, "jm_getHierarchy_0"), "jm_getParent_0")
                depthIndex <- JR.i32(depthIndex + 1)
                if (depthIndex > CategoryProperties.jstatic_MAXDEPTH()) {
                    JR.throw(Exception.jnew_1("Probably Major Error"))
                }
            }
        }
        JR.send(pathStringBuffer, "jm_delete_2", 0, JR.send(pathStringBuffer, "jm_length_0"))
        JR.send(JR.send(pathStringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR")), "jm_append_1", JR.send(this, "jm_getValue_0"))
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.send(pathStringBuffer, "jm_append_1", JR.send(list, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(pathStringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("path = ", JR.str(JR.toString(pathStringBuffer))), this, "getPath")
        }
        return(AbPath.jnew_2(JR.toString(pathStringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(CategoryProperties.jclass, "jm_getPath_1", CategoryProperties.jvm_getPath_1)

CategoryProperties.jvm_getFileName_0 <- function(this) {
        return(JR.concat(JR.str(JR.concat(JR.str(JR.send(this, "jm_getValue_0")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP")))), JR.str(JR.get(CategoryData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"))))
}
JR.defineMethod(CategoryProperties.jclass, "jm_getFileName_0", CategoryProperties.jvm_getFileName_0)

CategoryProperties.jvm_getWebAppPath_0 <- function(this) {
        JR.throw(Exception.jnew_1("Not Root"))
}
JR.defineMethod(CategoryProperties.jclass, "jm_getWebAppPath_0", CategoryProperties.jvm_getWebAppPath_0)

CategoryProperties.jvm_setValue_1 <- function(this, value) {
        this$category <- value
}
JR.defineMethod(CategoryProperties.jclass, "jm_setValue_1", CategoryProperties.jvm_setValue_1)

CategoryProperties.jvm_isValid_0 <- function(this) {
        returnBoolean <- FALSE
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$category, 1, AbSqlData.jstatic_MAXSTRING())) {
            returnBoolean <- TRUE
        }
        return(returnBoolean)
}
JR.defineMethod(CategoryProperties.jclass, "jm_isValid_0", CategoryProperties.jvm_isValid_0)

CategoryProperties.jvm_toHashMap_0 <- function(this) {
        categoryHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(categoryHashMap, "jm_put_2", JR.get(CategoryData.jm_getInstance_0(), "NAME"), this$category)
        return(categoryHashMap)
}
JR.defineMethod(CategoryProperties.jclass, "jm_toHashMap_0", CategoryProperties.jvm_toHashMap_0)

CategoryProperties.jvm_toVector_0 <- function(this) {
        categoryVector <- BasicArrayListD.jnew_0()
        JR.send(categoryVector, "jm_add_1", this$category)
        return(categoryVector)
}
JR.defineMethod(CategoryProperties.jclass, "jm_toVector_0", CategoryProperties.jvm_toVector_0)

CategoryProperties.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryProperties.jclass, "jm_toValidationInfoDoc_0", CategoryProperties.jvm_toValidationInfoDoc_0)

CategoryProperties.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(CategoryProperties.jclass, "jm_toValidationInfoNode_1", CategoryProperties.jvm_toValidationInfoNode_1)

CategoryProperties.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryProperties.jclass, "jm_validationInfo_0", CategoryProperties.jvm_validationInfo_0)



