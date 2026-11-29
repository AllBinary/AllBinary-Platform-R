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

MouseInputAutomationProcessor.jclass <- JR.newClass("MouseInputAutomationProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
MouseInputAutomationProcessor.jclinitDone <- FALSE
MouseInputAutomationProcessor.jclinit <- function() {
    if (!MouseInputAutomationProcessor.jclinitDone) {
        MouseInputAutomationProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MouseInputAutomationProcessor.jfields <- function(this) {
    invisible(NULL)
}

MouseInputAutomationProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MouseInputAutomationProcessor.jfields(this)
    invisible(this)
}
MouseInputAutomationProcessor.jnew_0 <- function() { this <- JR.newObject(MouseInputAutomationProcessor.jclass); MouseInputAutomationProcessor.jinit_0(this); this }

MouseInputAutomationProcessor.jm_process_1 <- function(mouseActionScriptInputInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Start - Processing Mouse Input at: "), "jm_append_1", JR.toString(JR.send(mouseActionScriptInputInterface, "jm_getPoint_0"))), "jm_append_1", " clicks: "), "jm_appendint_1", JR.send(mouseActionScriptInputInterface, "jm_getButtonClicks_0"))), "MouseInputAutomationProcessor", JR.get(commonStrings, "PROCESS"))
        inputRobotInterface <- JR.send(mouseActionScriptInputInterface, "jm_getInputRobotInterface_0")
        if (JR.get(JR.send(mouseActionScriptInputInterface, "jm_getPoint_0"), "x") != JR.i32(-1) && JR.get(JR.send(mouseActionScriptInputInterface, "jm_getPoint_0"), "y") != JR.i32(-1)) {
            JR.send(inputRobotInterface, "jm_mouseMove_1", JR.send(mouseActionScriptInputInterface, "jm_getPoint_0"))
        }
        Thread.jm_sleep_1(JR.send(mouseActionScriptInputInterface, "jm_getTime_0"))
        if (JR.send(mouseActionScriptInputInterface, "jm_getButtonClicks_0") != 0) {
            JR.send(inputRobotInterface, "jm_mousePress_1", JR.send(mouseActionScriptInputInterface, "jm_getButtonClicks_0"))
            Thread.jm_sleep_1(JR.send(mouseActionScriptInputInterface, "jm_getTime_0"))
            JR.send(inputRobotInterface, "jm_mouseRelease_1", JR.send(mouseActionScriptInputInterface, "jm_getButtonClicks_0"))
        }
        Thread.jm_sleep_1(JR.send(mouseActionScriptInputInterface, "jm_getTime_0"))
}



