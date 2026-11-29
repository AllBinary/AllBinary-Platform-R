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

TimeIntervalActionScriptCondition.jclass <- JR.newClass("TimeIntervalActionScriptCondition", function() BasicProfileActionScriptCondition.jclass, function() list(TimeIntervalActionScriptConditionInterface.jclass),
    list(logUtil = NULL, timeIntervalActionScriptConditionJPanel = NULL, timeHelper = NULL), FALSE)
TimeIntervalActionScriptCondition.jcell_NAME <- NULL
TimeIntervalActionScriptCondition.jclinitDone <- FALSE
TimeIntervalActionScriptCondition.jclinit <- function() {
    if (!TimeIntervalActionScriptCondition.jclinitDone) {
        TimeIntervalActionScriptCondition.jclinitDone <<- TRUE
        TimeIntervalActionScriptCondition.jcell_NAME <<- "Time Interval"
    }
    invisible(NULL)
}
TimeIntervalActionScriptCondition.jstatic_NAME <- function() { TimeIntervalActionScriptCondition.jclinit(); TimeIntervalActionScriptCondition.jcell_NAME }
TimeIntervalActionScriptCondition.jsetstatic_NAME <- function(jvalue) { TimeIntervalActionScriptCondition.jclinit(); TimeIntervalActionScriptCondition.jcell_NAME <<- jvalue; invisible(jvalue) }

TimeIntervalActionScriptCondition.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TimeIntervalActionScriptCondition.jinit_1 <- function(this, node) {
        BasicProfileActionScriptCondition.jinit_2(this, TimeIntervalActionScriptCondition.jstatic_NAME(), node)
        TimeIntervalActionScriptCondition.jfields(this)
        actionNode <- DomSearchHelper.jm_getNode_2(TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", TimeIntervalActionScriptConditionData.jstatic_TIME()) == 0) {
                    interval <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setTimeDelayHelper_1", TimeDelayHelper.jnew_1(Integer.jm_valueOf_1(interval)))
                } else {
                    JR.throw(Exception.jnew_1("Time Interval Action Script Condition Unknown Node"))
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            JR.throw(Exception.jnew_1("Time Interval Action Script Condition Node Null"))
        }
        JR.send(this, "jm_init_0")
    invisible(this)
}
TimeIntervalActionScriptCondition.jnew_1 <- function(jp1) { this <- JR.newObject(TimeIntervalActionScriptCondition.jclass); TimeIntervalActionScriptCondition.jinit_1(this, jp1); this }

TimeIntervalActionScriptCondition.jinit_0 <- function(this) {
        BasicProfileActionScriptCondition.jinit_1(this, TimeIntervalActionScriptCondition.jstatic_NAME())
        TimeIntervalActionScriptCondition.jfields(this)
        JR.send(this, "jm_setTimeDelayHelper_1", TimeDelayHelper.jnew_1(0))
        JR.send(this, "jm_init_0")
    invisible(this)
}
TimeIntervalActionScriptCondition.jnew_0 <- function() { this <- JR.newObject(TimeIntervalActionScriptCondition.jclass); TimeIntervalActionScriptCondition.jinit_0(this); this }

TimeIntervalActionScriptCondition.jvm_init_0 <- function(this) {
        this$timeIntervalActionScriptConditionJPanel <- TimeIntervalActionScriptConditionJPanel.jnew_1(this)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_init_0", TimeIntervalActionScriptCondition.jvm_init_0)

TimeIntervalActionScriptCondition.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$timeIntervalActionScriptConditionJPanel, "jm_getTimeIntervalActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_showDialog_0", TimeIntervalActionScriptCondition.jvm_showDialog_0)

TimeIntervalActionScriptCondition.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", TimeIntervalActionScriptConditionData.jstatic_TIME(), JR.str(JR.get(this$timeHelper, "delay")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_toHashMap_0", TimeIntervalActionScriptCondition.jvm_toHashMap_0)

TimeIntervalActionScriptCondition.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(TimeIntervalActionScriptCondition.jclass, this, "jm_toXmlNode_1", document)
        JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNodeWithValueNodes_3(document, TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0")))
        return(node)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_toXmlNode_1", TimeIntervalActionScriptCondition.jvm_toXmlNode_1)

TimeIntervalActionScriptCondition.jvm_log_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Time Interval: ", JR.str(JR.get(this$timeHelper, "delay"))), this, "log")
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_log_0", TimeIntervalActionScriptCondition.jvm_log_0)

TimeIntervalActionScriptCondition.jvm_getTimeDelayHelper_0 <- function(this) {
        return(this$timeHelper)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_getTimeDelayHelper_0", TimeIntervalActionScriptCondition.jvm_getTimeDelayHelper_0)

TimeIntervalActionScriptCondition.jvm_setTimeDelayHelper_1 <- function(this, timeHelper) {
        this$timeHelper <- timeHelper
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_setTimeDelayHelper_1", TimeIntervalActionScriptCondition.jvm_setTimeDelayHelper_1)

TimeIntervalActionScriptCondition.jvm_shouldProcess_1 <- function(this, frame) {
        timeHelper <- JR.send(this, "jm_getTimeDelayHelper_0")
        if (JR.send(timeHelper, "jm_isTimeTNT_0")) {
            JR.send(timeHelper, "jm_setStartTimeTNT_0")
            return(JR.sendSuper(TimeIntervalActionScriptCondition.jclass, this, "jm_shouldProcess_1", frame))
        }
        return(FALSE)
}
JR.defineMethod(TimeIntervalActionScriptCondition.jclass, "jm_shouldProcess_1", TimeIntervalActionScriptCondition.jvm_shouldProcess_1)



