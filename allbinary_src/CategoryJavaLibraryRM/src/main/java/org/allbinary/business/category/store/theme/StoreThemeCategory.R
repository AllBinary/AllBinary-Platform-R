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
# package org.allbinary.business.category.store.theme

StoreThemeCategory.jclass <- JR.newClass("StoreThemeCategory", function() Category.jclass, function() list(StoreThemeCategoryInterface.jclass),
    list(transformInfoInterface = NULL, themeVector = NULL), FALSE)
StoreThemeCategory.jclinitDone <- FALSE
StoreThemeCategory.jclinit <- function() {
    if (!StoreThemeCategory.jclinitDone) {
        StoreThemeCategory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreThemeCategory.jinit_3 <- function(this, transformInfoInterface, categoryPropertiesFactoryInterface, level) {
        Category.jinit_2(this, categoryPropertiesFactoryInterface, level)
        StoreThemeCategory.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
        this$themeVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
StoreThemeCategory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(StoreThemeCategory.jclass); StoreThemeCategory.jinit_3(this, jp1, jp2, jp3); this }

StoreThemeCategory.jinit_4 <- function(this, jp1, jp2, jp3, jp4) {
    invisible(this)
}
StoreThemeCategory.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(StoreThemeCategory.jclass); StoreThemeCategory.jinit_4(this, jp1, jp2, jp3, jp4); this }

StoreThemeCategory.jinit_5 <- function(this, transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) {
        Category.jinit_3(this, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
        StoreThemeCategory.jfields(this)
        this$transformInfoInterface <- transformInfoInterface
        this$themeVector <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_addThemes_1", node)
    invisible(this)
}
StoreThemeCategory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(StoreThemeCategory.jclass); StoreThemeCategory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

StoreThemeCategory.jvm_getTransformInfoInterface_0 <- function(this) {
        return(this$transformInfoInterface)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_getTransformInfoInterface_0", StoreThemeCategory.jvm_getTransformInfoInterface_0)

StoreThemeCategory.jvm_addThemes_1 <- function(this, node) {
        themesNode <- DomSearchHelper.jm_getNode_2(JR.get(ThemesData.jm_getInstance_0(), "NAME"), JR.send(node, "jm_getChildNodes_0"))
        nodeList <- JR.send(themesNode, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            themeNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(themeNode, "jm_getNodeName_0"), "jm_compareTo_1", JR.get(ThemeData.jm_getInstance_0(), "NAME")) == 0) {
                JR.send(this$themeVector, "jm_add_1", ThemeValidation.jnew_2(this, themeNode))
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_addThemes_1", StoreThemeCategory.jvm_addThemes_1)

StoreThemeCategory.jvm_addTheme_1 <- function(this, themeValidation) {
        JR.send(this$themeVector, "jm_add_1", themeValidation)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_addTheme_1", StoreThemeCategory.jvm_addTheme_1)

StoreThemeCategory.jvm_getThemes_0 <- function(this) {
        return(this$themeVector)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_getThemes_0", StoreThemeCategory.jvm_getThemes_0)

StoreThemeCategory.jvm_isValid_0 <- function(this) {
        if (!JR.send(JR.sendSuper(StoreThemeCategory.jclass, this, "jm_isValid_0"), "jm_booleanValue_0")) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_isValid_0", StoreThemeCategory.jvm_isValid_0)

StoreThemeCategory.jvm_toHashMap_0 <- function(this) {
        categoryHashMap <- JR.sendSuper(StoreThemeCategory.jclass, this, "jm_toHashMap_0")
        JR.send(categoryHashMap, "jm_put_2", JR.get(ThemesData.jm_getInstance_0(), "NAME"), this$themeVector)
        return(categoryHashMap)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_toHashMap_0", StoreThemeCategory.jvm_toHashMap_0)

StoreThemeCategory.jvm_toVector_0 <- function(this) {
        categoryVector <- JR.sendSuper(StoreThemeCategory.jclass, this, "jm_toVector_0")
        return(categoryVector)
}
JR.defineMethod(StoreThemeCategory.jclass, "jm_toVector_0", StoreThemeCategory.jvm_toVector_0)



