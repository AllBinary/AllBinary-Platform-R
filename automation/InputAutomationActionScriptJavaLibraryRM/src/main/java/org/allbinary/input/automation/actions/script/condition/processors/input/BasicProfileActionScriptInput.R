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

BasicProfileActionScriptInput.jclass <- JR.newClass("BasicProfileActionScriptInput", function() BasicProfileActionScriptProcessor.jclass, function() list(ProfileActionScriptInputInterface.jclass),
    list(logUtil = NULL, inputRobotInterface = NULL, time = 0), FALSE)
BasicProfileActionScriptInput.jclinitDone <- FALSE
BasicProfileActionScriptInput.jclinit <- function() {
    if (!BasicProfileActionScriptInput.jclinitDone) {
        BasicProfileActionScriptInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProfileActionScriptInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicProfileActionScriptInput.jinit_2 <- function(this, label, node) {
        BasicProfileActionScriptProcessor.jinit_2(this, label, node)
        BasicProfileActionScriptInput.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "START")), JR.str(label)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        actionNode <- DomSearchHelper.jm_getNode_2(GenericProfileActionScriptInputData.jstatic_TYPE(), JR.send(node, "jm_getChildNodes_0"))
        inputTypeString <- DomNodeHelper.jm_getTextNodeValue_1(actionNode)
        timeNode <- DomSearchHelper.jm_getNodeNoThrow_2(GenericProfileActionScriptInputData.jstatic_DELAY(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(timeNode)) {
            delayString <- DomNodeHelper.jm_getTextNodeValue_1(timeNode)
            JR.send(this, "jm_setTime_1", JR.send(Integer.jm_valueOf_1(delayString), "jm_intValue_0"))
        } else {
            JR.send(this, "jm_setTime_1", 0)
        }
        JR.send(this, "jm_setInputRobotInterface_1", JR.send(InputRobotFactory.jm_getInstance_0(), "jm_get_1", inputTypeString))
    invisible(this)
}
BasicProfileActionScriptInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicProfileActionScriptInput.jclass); BasicProfileActionScriptInput.jinit_2(this, jp1, jp2); this }

BasicProfileActionScriptInput.jinit_1 <- function(this, label) {
        BasicProfileActionScriptProcessor.jinit_1(this, label)
        BasicProfileActionScriptInput.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "START")), JR.str(label)), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        inputRobotFactory <- InputRobotFactory.jm_getInstance_0()
        hashtable <- JR.send(inputRobotFactory, "jm_get_0")
        set <- JR.send(hashtable, "jm_keySet_0")
        iterator <- JR.send(set, "jm_iterator_0")
        JR.send(this, "jm_setInputRobotInterface_1", JR.send(inputRobotFactory, "jm_get_1", JR.send(iterator, "jm_next_0")))
        JR.send(this, "jm_setTime_1", 0)
    invisible(this)
}
BasicProfileActionScriptInput.jnew_1 <- function(jp1) { this <- JR.newObject(BasicProfileActionScriptInput.jclass); BasicProfileActionScriptInput.jinit_1(this, jp1); this }

BasicProfileActionScriptInput.jvm_getTime_0 <- function(this) {
        return(this$time)
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_getTime_0", BasicProfileActionScriptInput.jvm_getTime_0)

BasicProfileActionScriptInput.jvm_setTime_1 <- function(this, time) {
        this$time <- time
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_setTime_1", BasicProfileActionScriptInput.jvm_setTime_1)

BasicProfileActionScriptInput.jvm_BasicProfileActionScriptInput_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", GenericProfileActionScriptInputData.jstatic_TYPE(), JR.send(JR.send(this, "jm_getInputRobotInterface_0"), "jm_getName_0"))
        JR.send(hashMap, "jm_put_2", GenericProfileActionScriptInputData.jstatic_DELAY(), JR.str(JR.send(this, "jm_getTime_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_BasicProfileActionScriptInput_toHashMap_0", BasicProfileActionScriptInput.jvm_BasicProfileActionScriptInput_toHashMap_0)

BasicProfileActionScriptInput.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNodeWithValueNodes_3(document, GenericProfileActionScriptInputData.jstatic_NAME(), JR.send(this, "jm_BasicProfileActionScriptInput_toHashMap_0"))
        return(node)
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_toXmlNode_1", BasicProfileActionScriptInput.jvm_toXmlNode_1)

BasicProfileActionScriptInput.jvm_setInputRobotInterface_1 <- function(this, inputRobotInterface) {
        this$inputRobotInterface <- inputRobotInterface
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_setInputRobotInterface_1", BasicProfileActionScriptInput.jvm_setInputRobotInterface_1)

BasicProfileActionScriptInput.jvm_getInputRobotInterface_0 <- function(this) {
        return(this$inputRobotInterface)
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_getInputRobotInterface_0", BasicProfileActionScriptInput.jvm_getInputRobotInterface_0)

BasicProfileActionScriptInput.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(BasicProfileActionScriptInput.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", " Input Type: ")
        if (!is.null(JR.send(this, "jm_getInputRobotInterface_0"))) {
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this, "jm_getInputRobotInterface_0"), "jm_getName_0"))
        } else {
            JR.send(stringBuffer, "jm_append_1", JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
        }
        JR.send(stringBuffer, "jm_append_1", " Time: ")
        JR.send(stringBuffer, "jm_appendlong_1", JR.send(this, "jm_getTime_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicProfileActionScriptInput.jclass, "jm_toString_0", BasicProfileActionScriptInput.jvm_toString_0)



