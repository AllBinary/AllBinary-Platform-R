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

FileDomDataModel.jclass <- JR.newClass("FileDomDataModel", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(file = NULL), FALSE)
FileDomDataModel.jclinitDone <- FALSE
FileDomDataModel.jclinit <- function() {
    if (!FileDomDataModel.jclinitDone) {
        FileDomDataModel.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileDomDataModel.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FileDomDataModel.jinit_1 <- function(this, file) {
    JObject.jinit_0(this)
    FileDomDataModel.jfields(this)
        this$file <- file
    invisible(this)
}
FileDomDataModel.jnew_1 <- function(jp1) { this <- JR.newObject(FileDomDataModel.jclass); FileDomDataModel.jinit_1(this, jp1); this }

FileDomDataModel.jvm_toXmlNode_1 <- function(this, document) {
        tableMappingInterface <- FileTableMapping.jnew_1(this$file)
        hashMap <- JR.send(tableMappingInterface, "jm_toHashMap_0")
        return(ModDomHelper.jm_createNodeWithValueNodes_3(document, "file", hashMap))
}
JR.defineMethod(FileDomDataModel.jclass, "jm_toXmlNode_1", FileDomDataModel.jvm_toXmlNode_1)



