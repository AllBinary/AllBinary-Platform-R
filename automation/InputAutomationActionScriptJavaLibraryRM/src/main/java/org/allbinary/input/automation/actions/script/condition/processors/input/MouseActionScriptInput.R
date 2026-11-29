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
# package org.allbinary.input.automation.actions.script.condition.processors.input

MouseActionScriptInput.jclass <- JR.newClass("MouseActionScriptInput", function() BasicProfileActionScriptInput.jclass, function() list(MouseActionScriptInputInterface.jclass),
    list(logUtil = NULL, point = NULL, buttons = 0, mouseActionScriptInputJPanel = NULL), FALSE)
MouseActionScriptInput.jcell_NAME <- NULL
MouseActionScriptInput.jclinitDone <- FALSE
MouseActionScriptInput.jclinit <- function() {
    if (!MouseActionScriptInput.jclinitDone) {
        MouseActionScriptInput.jclinitDone <<- TRUE
        MouseActionScriptInput.jcell_NAME <<- "Mouse"
    }
    invisible(NULL)
}
MouseActionScriptInput.jstatic_NAME <- function() { MouseActionScriptInput.jclinit(); MouseActionScriptInput.jcell_NAME }
MouseActionScriptInput.jsetstatic_NAME <- function(jvalue) { MouseActionScriptInput.jclinit(); MouseActionScriptInput.jcell_NAME <<- jvalue; invisible(jvalue) }

MouseActionScriptInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MouseActionScriptInput.jinit_1 <- function(this, node) {
        BasicProfileActionScriptInput.jinit_2(this, MouseActionScriptInput.jstatic_NAME(), node)
        MouseActionScriptInput.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$point <- Point.jnew_0()
        actionNode <- DomSearchHelper.jm_getNode_2(MouseActionScriptInputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", MouseActionScriptInputData.jstatic_BUTTONS()) == 0) {
                    buttons <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setButtonClicks_1", JR.send(Integer.jm_valueOf_1(buttons), "jm_intValue_0"))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", MouseActionScriptInputData.jstatic_MOVE()) == 0) {
                    mouseXNode <- DomSearchHelper.jm_getNode_2(MouseActionScriptInputData.jstatic_MOVE_X(), JR.send(childNode, "jm_getChildNodes_0"))
                    mouseXString <- DomNodeHelper.jm_getTextNodeValue_1(mouseXNode)
                    mouseXInteger <- Integer.jm_valueOf_1(mouseXString)
                    mouseYNode <- DomSearchHelper.jm_getNode_2(MouseActionScriptInputData.jstatic_MOVE_Y(), JR.send(childNode, "jm_getChildNodes_0"))
                    mouseYString <- DomNodeHelper.jm_getTextNodeValue_1(mouseYNode)
                    mouseYInteger <- Integer.jm_valueOf_1(mouseYString)
                    newPoint <- Point.jnew_2(JR.send(mouseXInteger, "jm_intValue_0"), JR.send(mouseYInteger, "jm_intValue_0"))
                    JR.send(this, "jm_setPoint_1", newPoint)
                } else {
                    JR.throw(Exception.jnew_1("Action Script Input Unknown Node"))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Action Script Input Node Null"))
        }
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        this$mouseActionScriptInputJPanel <- MouseActionScriptInputJPanel.jnew_1(this)
    invisible(this)
}
MouseActionScriptInput.jnew_1 <- function(jp1) { this <- JR.newObject(MouseActionScriptInput.jclass); MouseActionScriptInput.jinit_1(this, jp1); this }

MouseActionScriptInput.jinit_0 <- function(this) {
        BasicProfileActionScriptInput.jinit_1(this, MouseActionScriptInput.jstatic_NAME())
        MouseActionScriptInput.jfields(this)
        this$point <- Point.jnew_0()
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        this$mouseActionScriptInputJPanel <- MouseActionScriptInputJPanel.jnew_1(this)
    invisible(this)
}
MouseActionScriptInput.jnew_0 <- function() { this <- JR.newObject(MouseActionScriptInput.jclass); MouseActionScriptInput.jinit_0(this); this }

MouseActionScriptInput.jvm_setPoint_1 <- function(this, point) {
        this$point <- point
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_setPoint_1", MouseActionScriptInput.jvm_setPoint_1)

MouseActionScriptInput.jvm_getPoint_0 <- function(this) {
        return(this$point)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_getPoint_0", MouseActionScriptInput.jvm_getPoint_0)

MouseActionScriptInput.jvm_getButtonClicks_0 <- function(this) {
        return(this$buttons)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_getButtonClicks_0", MouseActionScriptInput.jvm_getButtonClicks_0)

MouseActionScriptInput.jvm_setButtonClicks_1 <- function(this, buttons) {
        this$buttons <- buttons
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_setButtonClicks_1", MouseActionScriptInput.jvm_setButtonClicks_1)

MouseActionScriptInput.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$mouseActionScriptInputJPanel, "jm_getMouseActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_showDialog_0", MouseActionScriptInput.jvm_showDialog_0)

MouseActionScriptInput.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", MouseActionScriptInputData.jstatic_BUTTONS(), JR.str(JR.send(this, "jm_getButtonClicks_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_toHashMap_0", MouseActionScriptInput.jvm_toHashMap_0)

MouseActionScriptInput.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(MouseActionScriptInput.jclass, this, "jm_toXmlNode_1", document)
        mouseNode <- ModDomHelper.jm_createNodeWithValueNodes_3(document, MouseActionScriptInputData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0"))
        JR.send(node, "jm_appendChild_1", mouseNode)
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", MouseActionScriptInputData.jstatic_MOVE_X(), JR.str(JR.get(JR.send(this, "jm_getPoint_0"), "x")))
        JR.send(hashMap, "jm_put_2", MouseActionScriptInputData.jstatic_MOVE_Y(), JR.str(JR.get(JR.send(this, "jm_getPoint_0"), "y")))
        JR.send(mouseNode, "jm_appendChild_1", ModDomHelper.jm_createNodeWithValueNodes_3(document, MouseActionScriptInputData.jstatic_MOVE(), hashMap))
        return(node)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_toXmlNode_1", MouseActionScriptInput.jvm_toXmlNode_1)

MouseActionScriptInput.jvm_process_1 <- function(this, frame) {
        MouseInputAutomationProcessor.jm_process_1(this)
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_process_1", MouseActionScriptInput.jvm_process_1)

MouseActionScriptInput.jvm_log_0 <- function(this) {
        buttonStringBuffer <- StringMaker.jnew_0()
        JR.send(buttonStringBuffer, "jm_append_1", "1: ")
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        if (!JR.same((JR.band(JR.send(this, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON1_MASK())), 0)) {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "TRUE_STRING"))
        } else {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "FALSE_STRING"))
        }
        JR.send(buttonStringBuffer, "jm_append_1", " 2: ")
        if (!JR.same((JR.band(JR.send(this, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON2_MASK())), 0)) {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "TRUE_STRING"))
        } else {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "FALSE_STRING"))
        }
        JR.send(buttonStringBuffer, "jm_append_1", " 3: ")
        if (!JR.same((JR.band(JR.send(this, "jm_getButtonClicks_0"), InputEvent.jstatic_BUTTON3_MASK())), 0)) {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "TRUE_STRING"))
        } else {
            JR.send(buttonStringBuffer, "jm_append_1", JR.get(booleanFactory, "FALSE_STRING"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Input Type: ", JR.str(JR.send(JR.send(this, "jm_getInputRobotInterface_0"), "jm_getName_0")))), " Point: ")), JR.str(JR.send(this, "jm_getPoint_0")))), " Buttons Clicked: ")), JR.str(JR.toString(buttonStringBuffer))), this, "log")
}
JR.defineMethod(MouseActionScriptInput.jclass, "jm_log_0", MouseActionScriptInput.jvm_log_0)



