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

StoreThemeCategoriesView.jclass <- JR.newClass("StoreThemeCategoriesView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(categoryInterface = NULL), FALSE)
StoreThemeCategoriesView.jclinitDone <- FALSE
StoreThemeCategoriesView.jclinit <- function() {
    if (!StoreThemeCategoriesView.jclinitDone) {
        StoreThemeCategoriesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreThemeCategoriesView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreThemeCategoriesView.jinit_1 <- function(this, categoryInterface) {
    JObject.jinit_0(this)
    StoreThemeCategoriesView.jfields(this)
        this$categoryInterface <- categoryInterface
    invisible(this)
}
StoreThemeCategoriesView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreThemeCategoriesView.jclass); StoreThemeCategoriesView.jinit_1(this, jp1); this }

StoreThemeCategoriesView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(StoreThemeCategoryView.jnew_1(this$categoryInterface), "jm_toXmlNode_1", document)
        childArray <- JR.send(JR.send(this$categoryInterface, "jm_getChildNodes_0"), "jm_toArray_0")
        size <- JR.alength(childArray)
        {
            i <- 0
            while (i < size) {
            childCategoryInterface <- JR.aget(childArray, i)
            childCategoryNode <- JR.send(StoreThemeCategoriesView.jnew_1(childCategoryInterface), "jm_toXmlNode_1", document)
            JR.send(node, "jm_appendChild_1", childCategoryNode)
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(StoreThemeCategoriesView.jclass, "jm_toXmlNode_1", StoreThemeCategoriesView.jvm_toXmlNode_1)



