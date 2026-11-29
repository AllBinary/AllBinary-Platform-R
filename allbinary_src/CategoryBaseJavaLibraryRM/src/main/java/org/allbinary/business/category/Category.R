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
# package org.allbinary.business.category

Category.jclass <- JR.newClass("Category", function() JObject.jclass, function() list(CategoryInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, categoryHierarchyInterface = NULL, categoryPropertiesInterface = NULL, childCategoryVector = NULL, typeVector = NULL, PROPERTIES = NULL, CATEGORY = NULL), FALSE)
Category.jcell_NOT_ROOT <- NULL
Category.jclinitDone <- FALSE
Category.jclinit <- function() {
    if (!Category.jclinitDone) {
        Category.jclinitDone <<- TRUE
        Category.jcell_NOT_ROOT <<- "This is not the root so it has no file path."
    }
    invisible(NULL)
}
Category.jstatic_NOT_ROOT <- function() { Category.jclinit(); Category.jcell_NOT_ROOT }
Category.jsetstatic_NOT_ROOT <- function(jvalue) { Category.jclinit(); Category.jcell_NOT_ROOT <<- jvalue; invisible(jvalue) }

Category.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$childCategoryVector <- BasicArrayListD.jnew_0()
    this$typeVector <- BasicArrayListD.jnew_0()
    this$PROPERTIES <- 1
    this$CATEGORY <- 0
    invisible(NULL)
}

Category.jinit_1 <- function(this, categoryPropertiesFactoryInterface) {
    JObject.jinit_0(this)
    Category.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, "Category(CategoryPropertiesFactoryInterface)")
        }
        this$categoryPropertiesInterface <- JR.send(categoryPropertiesFactoryInterface, "jm_getInstance_0")
        this$categoryHierarchyInterface <- CategoryHierarchy.jnew_2(this, this)
        JR.send(this, "jm_log_0")
    invisible(this)
}
Category.jnew_1 <- function(jp1) { this <- JR.newObject(Category.jclass); Category.jinit_1(this, jp1); this }

Category.jinit_2 <- function(this, categoryPropertiesFactoryInterface, level) {
    JObject.jinit_0(this)
    Category.jfields(this)
        this$categoryPropertiesInterface <- JR.send(categoryPropertiesFactoryInterface, "jm_getInstance_0")
        this$categoryHierarchyInterface <- CategoryHierarchy.jnew_3(this, this, level)
        JR.send(this, "jm_log_0")
    invisible(this)
}
Category.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Category.jclass); Category.jinit_2(this, jp1, jp2); this }

Category.jinit_3 <- function(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) {
    JObject.jinit_0(this)
    Category.jfields(this)
        this$categoryPropertiesInterface <- JR.send(categoryPropertiesFactoryInterface, "jm_getInstance_0")
        this$categoryHierarchyInterface <- CategoryHierarchy.jnew_2(rootCategoryInterface, parentCategoryInterface)
        JR.send(this, "jm_log_0")
    invisible(this)
}
Category.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(Category.jclass); Category.jinit_3(this, jp1, jp2, jp3); this }

Category.jvm_getKey_0 <- function(this) {
        return(JR.send(this$categoryPropertiesInterface, "jm_getKey_0"))
}
JR.defineMethod(Category.jclass, "jm_getKey_0", Category.jvm_getKey_0)

Category.jvm_getRootFilePath_0 <- function(this) {
        rootAbPath <- AbPath.jnew_2(Category.jstatic_NOT_ROOT(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        categoryInterface <- JR.send(this$categoryHierarchyInterface, "jm_getRoot_0")
        if (JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_isRoot_0")) {
            rootCategoryPropertiesInterface <- JR.send(categoryInterface, "jm_getProperties_0")
            rootAbPath <- JR.send(rootCategoryPropertiesInterface, "jm_getRootFilePath_0")
        }
        return(rootAbPath)
}
JR.defineMethod(Category.jclass, "jm_getRootFilePath_0", Category.jvm_getRootFilePath_0)

Category.jvm_getFilePath_0 <- function(this) {
        return(AbPath.jnew_2(JR.concat(JR.str(JR.toString(JR.send(this, "jm_getRootFilePath_0"))), JR.str(JR.toString(JR.send(JR.send(this, "jm_getProperties_0"), "jm_getPath_1", JR.send(this, "jm_getHierarchy_0"))))), JR.send(JR.send(this, "jm_getProperties_0"), "jm_getFileName_0")))
}
JR.defineMethod(Category.jclass, "jm_getFilePath_0", Category.jvm_getFilePath_0)

Category.jvm_getWebAppPath_0 <- function(this) {
        categoryInterface <- JR.send(this$categoryHierarchyInterface, "jm_getRoot_0")
        return(JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_getWebAppPath_0"))
}
JR.defineMethod(Category.jclass, "jm_getWebAppPath_0", Category.jvm_getWebAppPath_0)

Category.jvm_getPath_0 <- function(this) {
        return(JR.send(this$categoryPropertiesInterface, "jm_getPath_1", this$categoryHierarchyInterface))
}
JR.defineMethod(Category.jclass, "jm_getPath_0", Category.jvm_getPath_0)

Category.jvm_addChildProperty_1 <- function(this, categoryPropertiesInterface) {
        JR.send(this$typeVector, "jm_add_1", this$PROPERTIES)
        return(JR.send(this$childCategoryVector, "jm_add_1", categoryPropertiesInterface))
}
JR.defineMethod(Category.jclass, "jm_addChildProperty_1", Category.jvm_addChildProperty_1)

Category.jvm_addChild_1 <- function(this, categoryInterface) {
        JR.send(this, "jm_removeDuplicateChild_1", categoryInterface)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            JR.send(this$logUtil, "jm_putF_3", "adding", this, "addChild")
        }
        childCategoryHierarchyInterface <- JR.send(categoryInterface, "jm_getHierarchy_0")
        JR.send(childCategoryHierarchyInterface, "jm_setParent_1", this)
        JR.send(childCategoryHierarchyInterface, "jm_setRoot_1", JR.send(JR.send(this, "jm_getHierarchy_0"), "jm_getRoot_0"))
        JR.send(categoryInterface, "jm_setHierarchy_1", childCategoryHierarchyInterface)
        JR.send(this$typeVector, "jm_add_1", this$CATEGORY)
        return(JR.send(this$childCategoryVector, "jm_add_1", categoryInterface))
}
JR.defineMethod(Category.jclass, "jm_addChild_1", Category.jvm_addChild_1)

Category.jvm_getChildNodes_0 <- function(this) {
        return(this$childCategoryVector)
}
JR.defineMethod(Category.jclass, "jm_getChildNodes_0", Category.jvm_getChildNodes_0)

Category.jvm_removeChild_1 <- function(this, categoryInterface) {
        removalVector <- BasicArrayListD.jnew_0()
        bool_return <- FALSE
        size <- JR.send(this$childCategoryVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            if (JR.same(this$CATEGORY, JR.send(this$typeVector, "jm_get_1", index))) {
                anyType <- JR.send(this$childCategoryVector, "jm_get_1", index)
                currentCategoryInterface <- anyType
                if (JR.send(JR.send(JR.send(currentCategoryInterface, "jm_getProperties_0"), "jm_getValue_0"), "jm_compareTo_1", JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_getValue_0")) == 0) {
                    JR.send(removalVector, "jm_add_1", currentCategoryInterface)
                    bool_return <- TRUE
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_removal_1", removalVector)
        return(bool_return)
}
JR.defineMethod(Category.jclass, "jm_removeChild_1", Category.jvm_removeChild_1)

Category.jvm_removal_1 <- function(this, removalVector) {
        removalSize <- JR.send(removalVector, "jm_size_0")
        {
            index <- 0
            while (index < removalSize) {
            anyType <- JR.send(removalVector, "jm_get_1", index)
            objectIndex <- JR.send(this$childCategoryVector, "jm_indexOf_1", anyType)
            JR.send(this$typeVector, "jm_remove_1", objectIndex)
            JR.send(this$childCategoryVector, "jm_remove_1", objectIndex)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(Category.jclass, "jm_removal_1", Category.jvm_removal_1)

Category.jvm_removeDuplicateChild_1 <- function(this, categoryInterface) {
        removalVector <- BasicArrayListD.jnew_0()
        bool_return <- FALSE
        size <- JR.send(this$childCategoryVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(this$childCategoryVector, "jm_get_1", index)
            if (JR.same(this$PROPERTIES, JR.send(this$typeVector, "jm_get_1", index))) {
                categoryPropertiesInterface <- anyType
                if (JR.send(JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_getValue_0"), "jm_compareTo_1", JR.send(categoryPropertiesInterface, "jm_getValue_0")) == 0) {
                    JR.send(removalVector, "jm_add_1", categoryPropertiesInterface)
                    bool_return <- TRUE
                    break
                }
            } else if (JR.same(this$CATEGORY, JR.send(this$typeVector, "jm_get_1", index))) {
                existingCategoryInterface <- anyType
                categoryPropertiesInterface <- JR.send(existingCategoryInterface, "jm_getProperties_0")
                if (JR.send(JR.send(JR.send(categoryInterface, "jm_getProperties_0"), "jm_getValue_0"), "jm_compareTo_1", JR.send(categoryPropertiesInterface, "jm_getValue_0")) == 0) {
                    JR.send(removalVector, "jm_add_1", existingCategoryInterface)
                    bool_return <- TRUE
                    break
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_removal_1", removalVector)
        return(bool_return)
}
JR.defineMethod(Category.jclass, "jm_removeDuplicateChild_1", Category.jvm_removeDuplicateChild_1)

Category.jvm_isLeaf_0 <- function(this) {
        if (is.null(this$childCategoryVector)) {
            JR.throw(Exception.jnew_1("Category Error"))
        }
        if (JR.send(this$childCategoryVector, "jm_size_0") == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(Category.jclass, "jm_isLeaf_0", Category.jvm_isLeaf_0)

Category.jvm_getProperties_0 <- function(this) {
        return(this$categoryPropertiesInterface)
}
JR.defineMethod(Category.jclass, "jm_getProperties_0", Category.jvm_getProperties_0)

Category.jvm_setProperties_1 <- function(this, categoryPropertiesInterface) {
        this$categoryPropertiesInterface <- categoryPropertiesInterface
}
JR.defineMethod(Category.jclass, "jm_setProperties_1", Category.jvm_setProperties_1)

Category.jvm_getHierarchy_0 <- function(this) {
        return(this$categoryHierarchyInterface)
}
JR.defineMethod(Category.jclass, "jm_getHierarchy_0", Category.jvm_getHierarchy_0)

Category.jvm_setHierarchy_1 <- function(this, categoryHierarchyInterface) {
        this$categoryHierarchyInterface <- categoryHierarchyInterface
}
JR.defineMethod(Category.jclass, "jm_setHierarchy_1", Category.jvm_setHierarchy_1)

Category.jvm_isValid_0 <- function(this) {
        if (!JR.send(JR.send(this$categoryPropertiesInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
            return(FALSE)
        }
        size <- JR.send(this$childCategoryVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(this$childCategoryVector, "jm_get_1", index)
            if (JR.same(this$PROPERTIES, JR.send(this$typeVector, "jm_get_1", index))) {
                categoryPropertiesInterface <- anyType
                if (!JR.send(JR.send(categoryPropertiesInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
                    return(FALSE)
                }
            } else if (JR.same(this$CATEGORY, JR.send(this$typeVector, "jm_get_1", index))) {
                categoryInterface <- anyType
                if (!JR.send(JR.send(categoryInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
                    return(FALSE)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(Category.jclass, "jm_isValid_0", Category.jvm_isValid_0)

Category.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Category.jclass, "jm_toValidationInfoDoc_0", Category.jvm_toValidationInfoDoc_0)

Category.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(Category.jclass, "jm_toValidationInfoNode_1", Category.jvm_toValidationInfoNode_1)

Category.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Category.jclass, "jm_validationInfo_0", Category.jvm_validationInfo_0)

Category.jvm_toHashMap_0 <- function(this) {
        categoryHashMap <- JR.send(this$categoryPropertiesInterface, "jm_toHashMap_0")
        return(categoryHashMap)
}
JR.defineMethod(Category.jclass, "jm_toHashMap_0", Category.jvm_toHashMap_0)

Category.jvm_toVector_0 <- function(this) {
        categoryVector <- JR.send(this$categoryPropertiesInterface, "jm_toVector_0")
        JR.send(categoryVector, "jm_add_1", this$childCategoryVector)
        return(categoryVector)
}
JR.defineMethod(Category.jclass, "jm_toVector_0", Category.jvm_toVector_0)

Category.jvm_log_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "CATEGORY"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Category Name: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$categoryPropertiesInterface, "jm_getValue_0"))
            JR.send(stringBuffer, "jm_append_1", "\nPath = ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getPath_0")))
            JR.send(stringBuffer, "jm_append_1", "\nFile Path: ")
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getFilePath_0")))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "log()")
        }
}
JR.defineMethod(Category.jclass, "jm_log_0", Category.jvm_log_0)



