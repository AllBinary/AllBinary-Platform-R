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

KeyboardInputAutomationProcessor.jclass <- JR.newClass("KeyboardInputAutomationProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
KeyboardInputAutomationProcessor.jclinitDone <- FALSE
KeyboardInputAutomationProcessor.jclinit <- function() {
    if (!KeyboardInputAutomationProcessor.jclinitDone) {
        KeyboardInputAutomationProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyboardInputAutomationProcessor.jfields <- function(this) {
    invisible(NULL)
}

KeyboardInputAutomationProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyboardInputAutomationProcessor.jfields(this)
    invisible(this)
}
KeyboardInputAutomationProcessor.jnew_0 <- function() { this <- JR.newObject(KeyboardInputAutomationProcessor.jclass); KeyboardInputAutomationProcessor.jinit_0(this); this }

KeyboardInputAutomationProcessor.jm_process_1 <- function(keyActionScriptInputInterface) {
        logUtil <- LogUtil.jm_getInstance_0()
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(JR.toString(keyActionScriptInputInterface))), "KeyInputAutomationProcessor", JR.get(commonStrings, "PROCESS"))
        inputRobotInterface <- JR.send(keyActionScriptInputInterface, "jm_getInputRobotInterface_0")
        integer <- JR.send(keyActionScriptInputInterface, "jm_getKeyArray_0")
        if (JR.send(keyActionScriptInputInterface, "jm_getDelayBetweenKeys_0") == 0) {
            {
                index <- 0
                while (index < JR.alength(JR.send(keyActionScriptInputInterface, "jm_getKeyArray_0"))) {
                if (JR.send(keyActionScriptInputInterface, "jm_isPress_0")) {
                    JR.send(inputRobotInterface, "jm_keyPress_1", JR.aget(integer, index))
                }
                    index <- JR.i32(index + 1)
                }
            }
            Thread.jm_sleep_1(JR.send(keyActionScriptInputInterface, "jm_getTime_0"))
            {
                index <- JR.i32(JR.alength(JR.send(keyActionScriptInputInterface, "jm_getKeyArray_0")) - 1)
                while (index >= 0) {
                if (JR.send(keyActionScriptInputInterface, "jm_isRelease_0")) {
                    JR.send(inputRobotInterface, "jm_keyRelease_1", JR.aget(integer, index))
                }
                    index <- JR.i32(index - 1)
                }
            }
        } else {
            {
                index <- 0
                while (index < JR.alength(JR.send(keyActionScriptInputInterface, "jm_getKeyArray_0"))) {
                if (JR.send(keyActionScriptInputInterface, "jm_isPress_0")) {
                    JR.send(inputRobotInterface, "jm_keyPress_1", JR.aget(integer, index))
                }
                Thread.jm_sleep_1(JR.send(keyActionScriptInputInterface, "jm_getTime_0"))
                if (JR.send(keyActionScriptInputInterface, "jm_isRelease_0")) {
                    JR.send(inputRobotInterface, "jm_keyRelease_1", JR.aget(integer, index))
                }
                timeHelper <- TimeDelayHelper.jnew_1(JR.send(keyActionScriptInputInterface, "jm_getDelayBetweenKeys_0"))
                toLong <- 0
                while (!JR.send(timeHelper, "jm_isTimeTNT_0") || toLong > 6000) {
                    toLong <- JR.i32(toLong + 1)
                    Thread.jm_sleep_1(50)
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}



