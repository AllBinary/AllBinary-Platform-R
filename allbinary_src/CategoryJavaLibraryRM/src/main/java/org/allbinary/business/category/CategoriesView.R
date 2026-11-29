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

CategoriesView.jclass <- JR.newClass("CategoriesView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(categoryInterface = NULL), FALSE)
CategoriesView.jclinitDone <- FALSE
CategoriesView.jclinit <- function() {
    if (!CategoriesView.jclinitDone) {
        CategoriesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoriesView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CategoriesView.jinit_1 <- function(this, categoryInterface) {
    JObject.jinit_0(this)
    CategoriesView.jfields(this)
        this$categoryInterface <- categoryInterface
    invisible(this)
}
CategoriesView.jnew_1 <- function(jp1) { this <- JR.newObject(CategoriesView.jclass); CategoriesView.jinit_1(this, jp1); this }

CategoriesView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(CategoryView.jnew_1(this$categoryInterface), "jm_toXmlNode_1", document)
        childArray <- JR.send(JR.send(this$categoryInterface, "jm_getChildNodes_0"), "jm_toArray_0")
        size <- JR.alength(childArray)
        {
            i <- 0
            while (i < size) {
            childCategoryInterface <- JR.aget(childArray, i)
            childCategoryNode <- JR.send(CategoriesView.jnew_1(childCategoryInterface), "jm_toXmlNode_1", document)
            JR.send(node, "jm_appendChild_1", childCategoryNode)
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(CategoriesView.jclass, "jm_toXmlNode_1", CategoriesView.jvm_toXmlNode_1)



