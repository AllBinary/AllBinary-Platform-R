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

StoreThemeCategoryView.jclass <- JR.newClass("StoreThemeCategoryView", function() CategoryView.jclass, function() list(DomNodeInterface.jclass),
    list(), FALSE)
StoreThemeCategoryView.jclinitDone <- FALSE
StoreThemeCategoryView.jclinit <- function() {
    if (!StoreThemeCategoryView.jclinitDone) {
        StoreThemeCategoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoryView.jfields <- function(this) {
    invisible(NULL)
}

StoreThemeCategoryView.jinit_1 <- function(this, categoryInterface) {
        CategoryView.jinit_1(this, categoryInterface)
        StoreThemeCategoryView.jfields(this)
    invisible(this)
}
StoreThemeCategoryView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoryView.jclass); StoreThemeCategoryView.jinit_1(this, jp1); this }

StoreThemeCategoryView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(StoreThemeCategoryView.jclass, this, "jm_toXmlNode_1", document)
        storeThemeCategoryInterface <- JR.send(this, "jm_getCategoryInterface_0")
        themeValidationArray <- JR.send(JR.send(storeThemeCategoryInterface, "jm_getThemes_0"), "jm_toArray_0")
        Arrays.jm_sort_2(themeValidationArray, ThemeComparator.jnew_0())
        size <- JR.alength(themeValidationArray)
        {
            index <- 0
            while (index < size) {
            themeValidation <- JR.aget(themeValidationArray, index)
            JR.send(node, "jm_appendChild_1", JR.send(themeValidation, "jm_toXmlNode_1", document))
                index <- JR.i32(index + 1)
            }
        }
        return(node)
}
JR.defineMethod(StoreThemeCategoryView.jclass, "jm_toXmlNode_1", StoreThemeCategoryView.jvm_toXmlNode_1)



