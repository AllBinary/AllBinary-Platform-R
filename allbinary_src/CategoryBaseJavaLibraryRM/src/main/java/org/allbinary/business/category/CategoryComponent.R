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

CategoryComponent.jclass <- JR.newClass("CategoryComponent", function() CategoryView.jclass, function() list(TransformInterface.jclass),
    list(NO_TYPE = 0), FALSE)
CategoryComponent.jclinitDone <- FALSE
CategoryComponent.jclinit <- function() {
    if (!CategoryComponent.jclinitDone) {
        CategoryComponent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryComponent.jfields <- function(this) {
    this$NO_TYPE <- 0
    invisible(NULL)
}

CategoryComponent.jinit_1 <- function(this, categoryInterface) {
        CategoryView.jinit_1(this, categoryInterface)
        CategoryComponent.jfields(this)
    invisible(this)
}
CategoryComponent.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryComponent.jclass); CategoryComponent.jinit_1(this, jp1); this }

CategoryComponent.jvm_getTypeId_0 <- function(this) {
        return(this$NO_TYPE)
}
JR.defineMethod(CategoryComponent.jclass, "jm_getTypeId_0", CategoryComponent.jvm_getTypeId_0)

CategoryComponent.jvm_getTransformDocumentInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryComponent.jclass, "jm_getTransformDocumentInterface_0", CategoryComponent.jvm_getTransformDocumentInterface_0)

CategoryComponent.jvm_getTransformInfoInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryComponent.jclass, "jm_getTransformInfoInterface_0", CategoryComponent.jvm_getTransformInfoInterface_0)

CategoryComponent.jvm_setTransformDocumentInterface_1 <- function(this, viewDocumentInterface) {
}
JR.defineMethod(CategoryComponent.jclass, "jm_setTransformDocumentInterface_1", CategoryComponent.jvm_setTransformDocumentInterface_1)

CategoryComponent.jvm_toXmlDoc_0 <- function(this) {
        document <- DomDocumentHelper.jm_create_0()
        JR.send(document, "jm_appendChild_1", JR.send(CategoryView.jnew_1(JR.send(this, "jm_getCategoryInterface_0")), "jm_toXmlNode_1", document))
        return(document)
}
JR.defineMethod(CategoryComponent.jclass, "jm_toXmlDoc_0", CategoryComponent.jvm_toXmlDoc_0)

CategoryComponent.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(CategoryComponent.jclass, "jm_view_0", CategoryComponent.jvm_view_0)



