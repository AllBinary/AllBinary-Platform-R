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

StoreThemeCategoryPathView.jclass <- JR.newClass("StoreThemeCategoryPathView", function() CategoryView.jclass, function() list(DomNodeInterface.jclass),
    list(), FALSE)
StoreThemeCategoryPathView.jclinitDone <- FALSE
StoreThemeCategoryPathView.jclinit <- function() {
    if (!StoreThemeCategoryPathView.jclinitDone) {
        StoreThemeCategoryPathView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoryPathView.jfields <- function(this) {
    invisible(NULL)
}

StoreThemeCategoryPathView.jinit_1 <- function(this, categoryInterface) {
        CategoryView.jinit_1(this, categoryInterface)
        StoreThemeCategoryPathView.jfields(this)
    invisible(this)
}
StoreThemeCategoryPathView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoryPathView.jclass); StoreThemeCategoryPathView.jinit_1(this, jp1); this }

StoreThemeCategoryPathView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(StoreThemeCategoryPathView.jclass, this, "jm_toXmlNode_1", document)
        storeThemeCategoryInterface <- JR.send(this, "jm_getCategoryInterface_0")
        themeArray <- JR.send(JR.send(storeThemeCategoryInterface, "jm_getThemes_0"), "jm_toArray_0")
        size <- JR.alength(themeArray)
        {
            i <- 0
            while (i < size) {
            themeValidation <- JR.aget(themeArray, i)
            domNodeInterface <- ThemePropertiesView.jnew_1(themeValidation)
            JR.send(node, "jm_appendChild_1", JR.send(domNodeInterface, "jm_toXmlNode_1", document))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(StoreThemeCategoryPathView.jclass, "jm_toXmlNode_1", StoreThemeCategoryPathView.jvm_toXmlNode_1)



