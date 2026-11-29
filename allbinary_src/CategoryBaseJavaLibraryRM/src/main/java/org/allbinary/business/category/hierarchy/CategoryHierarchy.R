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
# package org.allbinary.business.category.hierarchy

CategoryHierarchy.jclass <- JR.newClass("CategoryHierarchy", function() JObject.jclass, function() list(CategoryHierarchyInterface.jclass),
    list(rootCategoryInterface = NULL, parentCategoryInterface = NULL, level = 0), FALSE)
CategoryHierarchy.jclinitDone <- FALSE
CategoryHierarchy.jclinit <- function() {
    if (!CategoryHierarchy.jclinitDone) {
        CategoryHierarchy.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryHierarchy.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CategoryHierarchy.jinit_2 <- function(this, rootCategoryInterface, parentCategoryInterface) {
    JObject.jinit_0(this)
    CategoryHierarchy.jfields(this)
        this$level <- 0
        JR.send(this, "jm_setRoot_1", rootCategoryInterface)
        JR.send(this, "jm_setParent_1", parentCategoryInterface)
    invisible(this)
}
CategoryHierarchy.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CategoryHierarchy.jclass); CategoryHierarchy.jinit_2(this, jp1, jp2); this }

CategoryHierarchy.jinit_3 <- function(this, jp1, jp2, jp3) {
    invisible(this)
}
CategoryHierarchy.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CategoryHierarchy.jclass); CategoryHierarchy.jinit_3(this, jp1, jp2, jp3); this }

CategoryHierarchy.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_getLevel_0", CategoryHierarchy.jvm_getLevel_0)

CategoryHierarchy.jvm_getLevelString_0 <- function(this) {
        return(JR.str(this$level))
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_getLevelString_0", CategoryHierarchy.jvm_getLevelString_0)

CategoryHierarchy.jvm_setLevel_1 <- function(this, level) {
        this$level <- level
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_setLevel_1", CategoryHierarchy.jvm_setLevel_1)

CategoryHierarchy.jvm_setParent_1 <- function(this, categoryInterface) {
        this$parentCategoryInterface <- categoryInterface
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_setParent_1", CategoryHierarchy.jvm_setParent_1)

CategoryHierarchy.jvm_setRoot_1 <- function(this, categoryInterface) {
        this$rootCategoryInterface <- categoryInterface
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_setRoot_1", CategoryHierarchy.jvm_setRoot_1)

CategoryHierarchy.jvm_getRoot_0 <- function(this) {
        return(this$rootCategoryInterface)
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_getRoot_0", CategoryHierarchy.jvm_getRoot_0)

CategoryHierarchy.jvm_getParent_0 <- function(this) {
        return(this$parentCategoryInterface)
}
JR.defineMethod(CategoryHierarchy.jclass, "jm_getParent_0", CategoryHierarchy.jvm_getParent_0)



