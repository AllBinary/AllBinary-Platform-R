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

ImageActionScriptOutput.jclass <- JR.newClass("ImageActionScriptOutput", function() BasicProfileActionScriptOutput.jclass, function() list(ImageActionScriptOutputInterface.jclass),
    list(logUtil = NULL, saved = FALSE, display = FALSE, imageTypes = NULL, actionScriptOutputJPanel = NULL), FALSE)
ImageActionScriptOutput.jcell_NAME <- NULL
ImageActionScriptOutput.jclinitDone <- FALSE
ImageActionScriptOutput.jclinit <- function() {
    if (!ImageActionScriptOutput.jclinitDone) {
        ImageActionScriptOutput.jclinitDone <<- TRUE
        ImageActionScriptOutput.jcell_NAME <<- "Captures"
    }
    invisible(NULL)
}
ImageActionScriptOutput.jstatic_NAME <- function() { ImageActionScriptOutput.jclinit(); ImageActionScriptOutput.jcell_NAME }
ImageActionScriptOutput.jsetstatic_NAME <- function(jvalue) { ImageActionScriptOutput.jclinit(); ImageActionScriptOutput.jcell_NAME <<- jvalue; invisible(jvalue) }

ImageActionScriptOutput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$saved <- FALSE
    this$display <- FALSE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageActionScriptOutput.jinit_1 <- function(this, node) {
        BasicProfileActionScriptOutput.jinit_2(this, ImageActionScriptOutput.jstatic_NAME(), node)
        ImageActionScriptOutput.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        actionNode <- DomSearchHelper.jm_getNode_2(ImageActionScriptOutputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ImageActionScriptOutputData.jstatic_SAVE()) == 0) {
                    booleanString <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setSaved_1", JR.send(booleanString, "jm_booleanValue_0"))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ImageActionScriptOutputData.jstatic_DISPLAY()) == 0) {
                    booleanString <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setSaved_1", JR.send(booleanString, "jm_booleanValue_0"))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ImageActionScriptOutputData.jstatic_TYPES()) == 0) {
                    JR.send(this, "jm_setImageTypes_1", ImageTypes.jnew_1(childNode))
                } else {
                    JR.throw(Exception.jnew_1("Action Script Output Unknown Node"))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Action Script Output Node Null"))
        }
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        this$actionScriptOutputJPanel <- ImageActionScriptOutputJPanel.jnew_1(this)
    invisible(this)
}
ImageActionScriptOutput.jnew_1 <- function(jp1) { this <- JR.newObject(ImageActionScriptOutput.jclass); ImageActionScriptOutput.jinit_1(this, jp1); this }

ImageActionScriptOutput.jinit_0 <- function(this) {
        BasicProfileActionScriptOutput.jinit_1(this, ImageActionScriptOutput.jstatic_NAME())
        ImageActionScriptOutput.jfields(this)
        JR.send(this, "jm_setImageTypes_1", ImageTypes.jnew_0())
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        this$actionScriptOutputJPanel <- ImageActionScriptOutputJPanel.jnew_1(this)
    invisible(this)
}
ImageActionScriptOutput.jnew_0 <- function() { this <- JR.newObject(ImageActionScriptOutput.jclass); ImageActionScriptOutput.jinit_0(this); this }

ImageActionScriptOutput.jvm_getActionScriptOutputJPanel_0 <- function(this) {
        return(this$actionScriptOutputJPanel)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_getActionScriptOutputJPanel_0", ImageActionScriptOutput.jvm_getActionScriptOutputJPanel_0)

ImageActionScriptOutput.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", ImageActionScriptOutputData.jstatic_DISPLAY(), JR.boolean(JR.send(this, "jm_isDisplay_0")))
        JR.send(hashMap, "jm_put_2", ImageActionScriptOutputData.jstatic_SAVE(), JR.boolean(JR.send(this, "jm_isSaved_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_toHashMap_0", ImageActionScriptOutput.jvm_toHashMap_0)

ImageActionScriptOutput.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(ImageActionScriptOutput.jclass, this, "jm_toXmlNode_1", document)
        newNode <- ModDomHelper.jm_createNodeWithValueNodes_3(document, ImageActionScriptOutputData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0"))
        JR.send(newNode, "jm_appendChild_1", JR.send(JR.send(this, "jm_getImageTypes_0"), "jm_toXmlNode_1", document))
        JR.send(node, "jm_appendChild_1", newNode)
        return(node)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_toXmlNode_1", ImageActionScriptOutput.jvm_toXmlNode_1)

ImageActionScriptOutput.jvm_process_1 <- function(this, frame) {
        ImageActionScriptOutputProcessor.jm_process_2(this, frame)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_process_1", ImageActionScriptOutput.jvm_process_1)

ImageActionScriptOutput.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$actionScriptOutputJPanel, "jm_getCapturedImageActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_showDialog_0", ImageActionScriptOutput.jvm_showDialog_0)

ImageActionScriptOutput.jvm_isSaved_0 <- function(this) {
        return(this$saved)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_isSaved_0", ImageActionScriptOutput.jvm_isSaved_0)

ImageActionScriptOutput.jvm_setSaved_1 <- function(this, saved) {
        this$saved <- saved
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_setSaved_1", ImageActionScriptOutput.jvm_setSaved_1)

ImageActionScriptOutput.jvm_isDisplay_0 <- function(this) {
        return(this$display)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_isDisplay_0", ImageActionScriptOutput.jvm_isDisplay_0)

ImageActionScriptOutput.jvm_setDisplay_1 <- function(this, display) {
        this$display <- display
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_setDisplay_1", ImageActionScriptOutput.jvm_setDisplay_1)

ImageActionScriptOutput.jvm_future_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", " Is Save: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isSaved_0"))
        JR.send(stringBuffer, "jm_append_1", " Is Display: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isDisplay_0"))
        JR.send(stringBuffer, "jm_append_1", " ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getImageTypes_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_future_toString_0", ImageActionScriptOutput.jvm_future_toString_0)

ImageActionScriptOutput.jvm_log_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_future_toString_0"), this, "log")
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_log_0", ImageActionScriptOutput.jvm_log_0)

ImageActionScriptOutput.jvm_getImageTypes_0 <- function(this) {
        return(this$imageTypes)
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_getImageTypes_0", ImageActionScriptOutput.jvm_getImageTypes_0)

ImageActionScriptOutput.jvm_setImageTypes_1 <- function(this, imageTypes) {
        this$imageTypes <- imageTypes
}
JR.defineMethod(ImageActionScriptOutput.jclass, "jm_setImageTypes_1", ImageActionScriptOutput.jvm_setImageTypes_1)



