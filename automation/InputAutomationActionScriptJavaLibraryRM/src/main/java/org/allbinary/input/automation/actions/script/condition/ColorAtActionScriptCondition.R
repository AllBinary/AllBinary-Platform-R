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
# package org.allbinary.input.automation.actions.script.condition

ColorAtActionScriptCondition.jclass <- JR.newClass("ColorAtActionScriptCondition", function() BasicProfileActionScriptCondition.jclass, function() list(ColorAtActionScriptConditionInterface.jclass),
    list(logUtil = NULL, colorAtActionScriptConditionJPanel = NULL, point = NULL, colorRangeInterface = NULL), FALSE)
ColorAtActionScriptCondition.jcell_NAME <- NULL
ColorAtActionScriptCondition.jclinitDone <- FALSE
ColorAtActionScriptCondition.jclinit <- function() {
    if (!ColorAtActionScriptCondition.jclinitDone) {
        ColorAtActionScriptCondition.jclinitDone <<- TRUE
        ColorAtActionScriptCondition.jcell_NAME <<- "If Color At"
    }
    invisible(NULL)
}
ColorAtActionScriptCondition.jstatic_NAME <- function() { ColorAtActionScriptCondition.jclinit(); ColorAtActionScriptCondition.jcell_NAME }
ColorAtActionScriptCondition.jsetstatic_NAME <- function(jvalue) { ColorAtActionScriptCondition.jclinit(); ColorAtActionScriptCondition.jcell_NAME <<- jvalue; invisible(jvalue) }

ColorAtActionScriptCondition.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$colorRangeInterface <- ColorRange.jnew_0()
    invisible(NULL)
}

ColorAtActionScriptCondition.jinit_1 <- function(this, node) {
        BasicProfileActionScriptCondition.jinit_2(this, ColorAtActionScriptCondition.jstatic_NAME(), node)
        ColorAtActionScriptCondition.jfields(this)
        this$point <- Point.jnew_2(0, 0)
        actionNode <- DomSearchHelper.jm_getNode_2(ColorAtActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_LOCATION_X()) == 0) {
                    locationX <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.set(this$point, "x", Integer.jm_valueOf_1(locationX))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_LOCATION_Y()) == 0) {
                    locationY <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.set(this$point, "y", Integer.jm_valueOf_1(locationY))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MIN_RED()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMinRed_1", Integer.jm_valueOf_1(string))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MAX_RED()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMaxRed_1", Integer.jm_valueOf_1(string))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MIN_GREEN()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMinGreen_1", Integer.jm_valueOf_1(string))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MAX_GREEN()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMaxGreen_1", Integer.jm_valueOf_1(string))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MIN_BLUE()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMinBlue_1", Integer.jm_valueOf_1(string))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", ColorAtActionScriptConditionData.jstatic_MAX_BLUE()) == 0) {
                    string <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_setMaxBlue_1", Integer.jm_valueOf_1(string))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Color At Action Script Condition Node Null"))
        }
        JR.send(this, "jm_init_0")
    invisible(this)
}
ColorAtActionScriptCondition.jnew_1 <- function(jp1) { this <- JR.newObject(ColorAtActionScriptCondition.jclass); ColorAtActionScriptCondition.jinit_1(this, jp1); this }

ColorAtActionScriptCondition.jinit_0 <- function(this) {
        BasicProfileActionScriptCondition.jinit_1(this, ColorAtActionScriptCondition.jstatic_NAME())
        ColorAtActionScriptCondition.jfields(this)
        this$point <- Point.jnew_2(0, 0)
        JR.send(this, "jm_init_0")
    invisible(this)
}
ColorAtActionScriptCondition.jnew_0 <- function() { this <- JR.newObject(ColorAtActionScriptCondition.jclass); ColorAtActionScriptCondition.jinit_0(this); this }

ColorAtActionScriptCondition.jvm_init_0 <- function(this) {
        this$colorAtActionScriptConditionJPanel <- ColorAtActionScriptConditionJPanel.jnew_1(this)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_init_0", ColorAtActionScriptCondition.jvm_init_0)

ColorAtActionScriptCondition.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_getPoint_0", ColorAtActionScriptCondition.jvm_getPoint_0)

ColorAtActionScriptCondition.jvm_setPoint_1 <- function(this, point) {
        this$point <- point
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_setPoint_1", ColorAtActionScriptCondition.jvm_setPoint_1)

ColorAtActionScriptCondition.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$colorAtActionScriptConditionJPanel, "jm_getColorAtActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_showDialog_0", ColorAtActionScriptCondition.jvm_showDialog_0)

ColorAtActionScriptCondition.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_LOCATION_X(), JR.str(JR.get(JR.send(this, "jm_getPoint_0"), "x")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_LOCATION_Y(), JR.str(JR.get(JR.send(this, "jm_getPoint_0"), "y")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MIN_RED(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMinRed_0")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MAX_RED(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMaxRed_0")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MIN_GREEN(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMinGreen_0")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MAX_GREEN(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMaxGreen_0")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MIN_BLUE(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMinBlue_0")))
        JR.send(hashMap, "jm_put_2", ColorAtActionScriptConditionData.jstatic_MAX_BLUE(), JR.str(JR.send(JR.send(this, "jm_getColorRangeInterface_0"), "jm_getMaxBlue_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_toHashMap_0", ColorAtActionScriptCondition.jvm_toHashMap_0)

ColorAtActionScriptCondition.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(ColorAtActionScriptCondition.jclass, this, "jm_toXmlNode_1", document)
        JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNodeWithValueNodes_3(document, ColorAtActionScriptConditionData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0")))
        return(node)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_toXmlNode_1", ColorAtActionScriptCondition.jvm_toXmlNode_1)

ColorAtActionScriptCondition.jvm_shouldProcess_1 <- function(this, frame) {
        capturedBufferedImageCacheable <- JR.send((CapturedBufferedImagesCacheSingleton.jm_getInstance_0()), "jm_get_1", Long.jm_valueOf_1(frame))
        bufferedImage <- JR.send(capturedBufferedImageCacheable, "jm_getBufferedImage_0")
        automaticCacheInterface <- ColorCacheFactory.jm_getInstance_0()
        colorInteger <- Integer.jm_valueOf_1(JR.send(bufferedImage, "jm_getRGB_2", JR.get(JR.send(this, "jm_getPoint_0"), "x"), JR.get(JR.send(this, "jm_getPoint_0"), "y")))
        colorCacheable <- JR.send(automaticCacheInterface, "jm_get_1", colorInteger)
        color <- JR.send(colorCacheable, "jm_getColor_0")
        if (JR.send(this$colorRangeInterface, "jm_isInRange_1", color)) {
            return(JR.sendSuper(ColorAtActionScriptCondition.jclass, this, "jm_shouldProcess_1", frame))
        }
        return(FALSE)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_shouldProcess_1", ColorAtActionScriptCondition.jvm_shouldProcess_1)

ColorAtActionScriptCondition.jvm_log_0 <- function(this) {
        message <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "getPoint(): "), "jm_append_1", JR.toString(JR.send(this, "jm_getPoint_0"))), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")), "jm_append_1", JR.toString(JR.send(this, "jm_getColorRangeInterface_0"))))
        JR.send(this$logUtil, "jm_putF_3", message, this, "log")
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_log_0", ColorAtActionScriptCondition.jvm_log_0)

ColorAtActionScriptCondition.jvm_getColorRangeInterface_0 <- function(this) {
        return(this$colorRangeInterface)
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_getColorRangeInterface_0", ColorAtActionScriptCondition.jvm_getColorRangeInterface_0)

ColorAtActionScriptCondition.jvm_setColorRangeInterface_1 <- function(this, colorRangeInterface) {
        this$colorRangeInterface <- colorRangeInterface
}
JR.defineMethod(ColorAtActionScriptCondition.jclass, "jm_setColorRangeInterface_1", ColorAtActionScriptCondition.jvm_setColorRangeInterface_1)



