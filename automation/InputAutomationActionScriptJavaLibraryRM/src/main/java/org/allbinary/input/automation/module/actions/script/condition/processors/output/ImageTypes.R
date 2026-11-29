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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

ImageTypes.jclass <- JR.newClass("ImageTypes", function() JObject.jclass, function() list(),
    list(vector = NULL), FALSE)
ImageTypes.jclinitDone <- FALSE
ImageTypes.jclinit <- function() {
    if (!ImageTypes.jclinitDone) {
        ImageTypes.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageTypes.jfields <- function(this) {
    this$vector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

ImageTypes.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageTypes.jfields(this)
    invisible(this)
}
ImageTypes.jnew_0 <- function() { this <- JR.newObject(ImageTypes.jclass); ImageTypes.jinit_0(this); this }

ImageTypes.jinit_1 <- function(this, node) {
    JObject.jinit_0(this)
    ImageTypes.jfields(this)
        nodeList <- JR.send(node, "jm_getChildNodes_0")
        {
            index <- 0
            while (index < JR.send(nodeList, "jm_getLength_0")) {
            childNode <- JR.send(nodeList, "jm_item_1", index)
            if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ImageActionScriptOutputData.jstatic_TYPE()) == 0) {
                nextImageTypeString <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                JR.send(JR.send(this, "jm_getVector_0"), "jm_add_1", InputImageType.jm_getInstance_1(nextImageTypeString))
            } else {
                JR.throw(Exception.jnew_1("ImageTypes Unknown Node"))
            }
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
ImageTypes.jnew_1 <- function(jp1) { this <- JR.newObject(ImageTypes.jclass); ImageTypes.jinit_1(this, jp1); this }

ImageTypes.jm_valueOf_1 <- function(anyType) {
        imageTypes <- ImageTypes.jnew_0()
        {
            index <- 0
            while (index < JR.alength(anyType)) {
            imageType <- InputImageType.jm_getInstance_1(JR.aget(anyType, index))
            JR.send(JR.send(imageTypes, "jm_getVector_0"), "jm_add_1", imageType)
                index <- JR.i32(index + 1)
            }
        }
        return(imageTypes)
}

ImageTypes.jvm_getVector_0 <- function(this) {
        return(this$vector)
}
JR.defineMethod(ImageTypes.jclass, "jm_getVector_0", ImageTypes.jvm_getVector_0)

ImageTypes.jvm_toXmlNode_1 <- function(this, document) {
        newNode <- JR.send(document, "jm_createElement_1", ImageActionScriptOutputData.jstatic_TYPES())
        size <- JR.send(this$vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            imageType <- JR.send(this$vector, "jm_get_1", index)
            JR.send(newNode, "jm_appendChild_1", ModDomHelper.jm_createTextNode_3(document, ImageActionScriptOutputData.jstatic_TYPE(), JR.send(imageType, "jm_getName_0")))
                index <- JR.i32(index + 1)
            }
        }
        return(newNode)
}
JR.defineMethod(ImageTypes.jclass, "jm_toXmlNode_1", ImageTypes.jvm_toXmlNode_1)

ImageTypes.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "ImageTypes: ")
        size <- JR.send(this$vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            imageType <- JR.send(this$vector, "jm_get_1", index)
            JR.send(stringBuffer, "jm_append_1", JR.send(imageType, "jm_getName_0"))
            if (index < JR.i32(size - 1)) {
                JR.send(stringBuffer, "jm_append_1", ", ")
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageTypes.jclass, "jm_toString_0", ImageTypes.jvm_toString_0)



