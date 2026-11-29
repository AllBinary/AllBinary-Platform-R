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
# package org.allbinary.data.tree.dom

DirectoryDataModel.jclass <- JR.newClass("DirectoryDataModel", function() JObject.jclass, function() list(DomNodeInterface.jclass, TransformInterface.jclass),
    list(fileBasicArrayList = NULL, transformDocumentInterface = NULL, NO_TYPE = 0), FALSE)
DirectoryDataModel.jclinitDone <- FALSE
DirectoryDataModel.jclinit <- function() {
    if (!DirectoryDataModel.jclinitDone) {
        DirectoryDataModel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectoryDataModel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$NO_TYPE <- 0
    invisible(NULL)
}

DirectoryDataModel.jinit_1 <- function(this, file) {
    JObject.jinit_0(this)
    DirectoryDataModel.jfields(this)
        this$fileBasicArrayList <- JR.send(Directory.jm_getInstance_0(), "jm_search_1", file)
        this$transformDocumentInterface <- TransformDocumentFactory.jm_getInstance_0()
    invisible(this)
}
DirectoryDataModel.jnew_1 <- function(jp1) { this <- JR.newObject(DirectoryDataModel.jclass); DirectoryDataModel.jinit_1(this, jp1); this }

DirectoryDataModel.jvm_getTypeId_0 <- function(this) {
        return(this$NO_TYPE)
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_getTypeId_0", DirectoryDataModel.jvm_getTypeId_0)

DirectoryDataModel.jvm_getTransformInfoInterface_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_getTransformInfoInterface_0", DirectoryDataModel.jvm_getTransformInfoInterface_0)

DirectoryDataModel.jvm_setTransformDocumentInterface_1 <- function(this, transformDocumentInterface) {
        this$transformDocumentInterface <- transformDocumentInterface
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_setTransformDocumentInterface_1", DirectoryDataModel.jvm_setTransformDocumentInterface_1)

DirectoryDataModel.jvm_getTransformDocumentInterface_0 <- function(this) {
        return(this$transformDocumentInterface)
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_getTransformDocumentInterface_0", DirectoryDataModel.jvm_getTransformDocumentInterface_0)

DirectoryDataModel.jvm_toXmlNode_1 <- function(this, document) {
        dirNode <- JR.send(document, "jm_createElement_1", "dir")
        size <- JR.send(this$fileBasicArrayList, "jm_size_0")
        nextFile <- NULL
        fileNode <- NULL
        {
            index <- 0
            while (index < size) {
            nextFile <- JR.send(this$fileBasicArrayList, "jm_get_1", index)
            fileNode <- JR.send(FileDomDataModel.jnew_1(nextFile), "jm_toXmlNode_1", document)
            JR.send(dirNode, "jm_appendChild_1", fileNode)
                index <- JR.i32(index + 1)
            }
        }
        return(dirNode)
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_toXmlNode_1", DirectoryDataModel.jvm_toXmlNode_1)

DirectoryDataModel.jvm_toXmlDoc_0 <- function(this) {
        return(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"))
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_toXmlDoc_0", DirectoryDataModel.jvm_toXmlDoc_0)

DirectoryDataModel.jvm_view_0 <- function(this) {
        node <- JR.send(this, "jm_toXmlNode_1", JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0"))
        JR.send(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getBaseNode_0"), "jm_appendChild_1", node)
        return(XmlDocumentHelper.jm_toString_1(JR.send(JR.send(this, "jm_getTransformDocumentInterface_0"), "jm_getDoc_0")))
}
JR.defineMethod(DirectoryDataModel.jclass, "jm_view_0", DirectoryDataModel.jvm_view_0)



