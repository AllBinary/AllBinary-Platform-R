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

AlwaysActionScriptCondition.jclass <- JR.newClass("AlwaysActionScriptCondition", function() BasicProfileActionScriptCondition.jclass, function() list(AlwaysActionScriptConditionInterface.jclass),
    list(logUtil = NULL, alwaysActionScriptConditionJPanel = NULL, isOn = FALSE), FALSE)
AlwaysActionScriptCondition.jcell_NAME <- NULL
AlwaysActionScriptCondition.jclinitDone <- FALSE
AlwaysActionScriptCondition.jclinit <- function() {
    if (!AlwaysActionScriptCondition.jclinitDone) {
        AlwaysActionScriptCondition.jclinitDone <<- TRUE
        AlwaysActionScriptCondition.jcell_NAME <<- "Always On/Off"
    }
    invisible(NULL)
}
AlwaysActionScriptCondition.jstatic_NAME <- function() { AlwaysActionScriptCondition.jclinit(); AlwaysActionScriptCondition.jcell_NAME }
AlwaysActionScriptCondition.jsetstatic_NAME <- function(jvalue) { AlwaysActionScriptCondition.jclinit(); AlwaysActionScriptCondition.jcell_NAME <<- jvalue; invisible(jvalue) }

AlwaysActionScriptCondition.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AlwaysActionScriptCondition.jinit_1 <- function(this, node) {
        BasicProfileActionScriptCondition.jinit_2(this, AlwaysActionScriptCondition.jstatic_NAME(), node)
        AlwaysActionScriptCondition.jfields(this)
        actionNode <- DomSearchHelper.jm_getNode_2(AlwaysActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", AlwaysActionScriptConditionData.jstatic_IS_ON()) == 0) {
                    booleanString <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setIsOn_1", JR.send(booleanString, "jm_booleanValue_0"))
                } else {
                    JR.throw(Exception.jnew_1("Action Script Condition Unknown Node"))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Action Script Condition Node Null"))
        }
        JR.send(this, "jm_init_0")
    invisible(this)
}
AlwaysActionScriptCondition.jnew_1 <- function(jp1) { this <- JR.newObject(AlwaysActionScriptCondition.jclass); AlwaysActionScriptCondition.jinit_1(this, jp1); this }

AlwaysActionScriptCondition.jinit_0 <- function(this) {
        BasicProfileActionScriptCondition.jinit_1(this, AlwaysActionScriptCondition.jstatic_NAME())
        AlwaysActionScriptCondition.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
AlwaysActionScriptCondition.jnew_0 <- function() { this <- JR.newObject(AlwaysActionScriptCondition.jclass); AlwaysActionScriptCondition.jinit_0(this); this }

AlwaysActionScriptCondition.jvm_init_0 <- function(this) {
        this$alwaysActionScriptConditionJPanel <- AlwaysActionScriptConditionJPanel.jnew_1(this)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_init_0", AlwaysActionScriptCondition.jvm_init_0)

AlwaysActionScriptCondition.jvm_isIsOn_0 <- function(this) {
        return(this$isOn)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_isIsOn_0", AlwaysActionScriptCondition.jvm_isIsOn_0)

AlwaysActionScriptCondition.jvm_setIsOn_1 <- function(this, isOn) {
        this$isOn <- isOn
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_setIsOn_1", AlwaysActionScriptCondition.jvm_setIsOn_1)

AlwaysActionScriptCondition.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$alwaysActionScriptConditionJPanel, "jm_getAlwaysActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_showDialog_0", AlwaysActionScriptCondition.jvm_showDialog_0)

AlwaysActionScriptCondition.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", AlwaysActionScriptConditionData.jstatic_IS_ON(), JR.boolean(JR.send(this, "jm_isIsOn_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_toHashMap_0", AlwaysActionScriptCondition.jvm_toHashMap_0)

AlwaysActionScriptCondition.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(AlwaysActionScriptCondition.jclass, this, "jm_toXmlNode_1", document)
        JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNodeWithValueNodes_3(document, AlwaysActionScriptConditionData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0")))
        return(node)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_toXmlNode_1", AlwaysActionScriptCondition.jvm_toXmlNode_1)

AlwaysActionScriptCondition.jvm_shouldProcess_1 <- function(this, frame) {
        if (JR.send(this, "jm_isIsOn_0")) {
            return(JR.sendSuper(AlwaysActionScriptCondition.jclass, this, "jm_shouldProcess_1", frame))
        }
        return(FALSE)
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_shouldProcess_1", AlwaysActionScriptCondition.jvm_shouldProcess_1)

AlwaysActionScriptCondition.jvm_log_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Is On: ", JR.boolean(JR.send(this, "jm_isIsOn_0"))), this, "log")
}
JR.defineMethod(AlwaysActionScriptCondition.jclass, "jm_log_0", AlwaysActionScriptCondition.jvm_log_0)



