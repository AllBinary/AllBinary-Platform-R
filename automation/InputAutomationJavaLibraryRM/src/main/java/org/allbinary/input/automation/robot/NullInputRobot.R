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
# package org.allbinary.input.automation.robot

NullInputRobot.jclass <- JR.newClass("NullInputRobot", function() AbstractInputRobot.jclass, function() list(InputRobotInterface.jclass),
    list(logUtil = NULL), FALSE)
NullInputRobot.jcell_LIBRARY_NAME <- NULL
NullInputRobot.jcell_NAME <- NULL
NullInputRobot.jclinitDone <- FALSE
NullInputRobot.jclinit <- function() {
    if (!NullInputRobot.jclinitDone) {
        NullInputRobot.jclinitDone <<- TRUE
        NullInputRobot.jcell_LIBRARY_NAME <<- "null"
        NullInputRobot.jcell_NAME <<- "NULL"
    }
    invisible(NULL)
}
NullInputRobot.jstatic_LIBRARY_NAME <- function() { NullInputRobot.jclinit(); NullInputRobot.jcell_LIBRARY_NAME }
NullInputRobot.jsetstatic_LIBRARY_NAME <- function(jvalue) { NullInputRobot.jclinit(); NullInputRobot.jcell_LIBRARY_NAME <<- jvalue; invisible(jvalue) }
NullInputRobot.jstatic_NAME <- function() { NullInputRobot.jclinit(); NullInputRobot.jcell_NAME }
NullInputRobot.jsetstatic_NAME <- function(jvalue) { NullInputRobot.jclinit(); NullInputRobot.jcell_NAME <<- jvalue; invisible(jvalue) }

NullInputRobot.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NullInputRobot.jinit_0 <- function(this) {
        AbstractInputRobot.jinit_1(this, NULL)
        NullInputRobot.jfields(this)
    invisible(this)
}
NullInputRobot.jnew_0 <- function() { this <- JR.newObject(NullInputRobot.jclass); NullInputRobot.jinit_0(this); this }

NullInputRobot.jvm_getName_0 <- function(this) {
        return(NullInputRobot.jstatic_NAME())
}
JR.defineMethod(NullInputRobot.jclass, "jm_getName_0", NullInputRobot.jvm_getName_0)

NullInputRobot.jvm_getHelpSet_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(NullInputRobot.jclass, "jm_getHelpSet_0", NullInputRobot.jvm_getHelpSet_0)

NullInputRobot.jvm_getMousePoint_0 <- function(this) {
        return(PointFactory.jm_getInstance_2(0, 0))
}
JR.defineMethod(NullInputRobot.jclass, "jm_getMousePoint_0", NullInputRobot.jvm_getMousePoint_0)

NullInputRobot.jvm_keyPress_1 <- function(this, keycode) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("KeyCode: ", JR.str(keycode)), this, "keyPress")
}
JR.defineMethod(NullInputRobot.jclass, "jm_keyPress_1", NullInputRobot.jvm_keyPress_1)

NullInputRobot.jvm_keyRelease_1 <- function(this, keycode) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("KeyCode: ", JR.str(keycode)), this, "keyRelease")
}
JR.defineMethod(NullInputRobot.jclass, "jm_keyRelease_1", NullInputRobot.jvm_keyRelease_1)

NullInputRobot.jvm_mouseMove_2 <- function(this, x, y) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("X: ", JR.str(x))), " Y: ")), JR.str(y)), this, "mouseMove")
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseMove_2", NullInputRobot.jvm_mouseMove_2)

NullInputRobot.jvm_mousePress_1 <- function(this, buttons) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Buttons: ", JR.str(buttons)), this, "mousePress")
}
JR.defineMethod(NullInputRobot.jclass, "jm_mousePress_1", NullInputRobot.jvm_mousePress_1)

NullInputRobot.jvm_mouseRelease_1 <- function(this, buttons) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Buttons: ", JR.str(buttons)), this, "mouseRelease")
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseRelease_1", NullInputRobot.jvm_mouseRelease_1)

NullInputRobot.jvm_createScreenCapture_1 <- function(this, screenRect) {
        return(NULL)
}
JR.defineMethod(NullInputRobot.jclass, "jm_createScreenCapture_1", NullInputRobot.jvm_createScreenCapture_1)

NullInputRobot.jvm_delay_1 <- function(this, ms) {
}
JR.defineMethod(NullInputRobot.jclass, "jm_delay_1", NullInputRobot.jvm_delay_1)

NullInputRobot.jvm_getAutoDelay_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(NullInputRobot.jclass, "jm_getAutoDelay_0", NullInputRobot.jvm_getAutoDelay_0)

NullInputRobot.jvm_getPixelColor_2 <- function(this, x, y) {
        return(NULL)
}
JR.defineMethod(NullInputRobot.jclass, "jm_getPixelColor_2", NullInputRobot.jvm_getPixelColor_2)

NullInputRobot.jvm_isAutoWaitForIdle_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullInputRobot.jclass, "jm_isAutoWaitForIdle_0", NullInputRobot.jvm_isAutoWaitForIdle_0)

NullInputRobot.jvm_mouseWheel_1 <- function(this, wheelAmt) {
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseWheel_1", NullInputRobot.jvm_mouseWheel_1)

NullInputRobot.jvm_setAutoDelay_1 <- function(this, ms) {
}
JR.defineMethod(NullInputRobot.jclass, "jm_setAutoDelay_1", NullInputRobot.jvm_setAutoDelay_1)

NullInputRobot.jvm_setAutoWaitForIdle_1 <- function(this, isOn) {
}
JR.defineMethod(NullInputRobot.jclass, "jm_setAutoWaitForIdle_1", NullInputRobot.jvm_setAutoWaitForIdle_1)

NullInputRobot.jvm_toString_0 <- function(this) {
        return("DirectXWindowsInputRobot")
}
JR.defineMethod(NullInputRobot.jclass, "jm_toString_0", NullInputRobot.jvm_toString_0)

NullInputRobot.jvm_waitForIdle_0 <- function(this) {
}
JR.defineMethod(NullInputRobot.jclass, "jm_waitForIdle_0", NullInputRobot.jvm_waitForIdle_0)

NullInputRobot.jvm_mouseMove_1 <- function(this, point) {
        JR.sendSuper(NullInputRobot.jclass, this, "jm_mouseMove_1", point)
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseMove_1", NullInputRobot.jvm_mouseMove_1)

NullInputRobot.jvm_mouseMoveToTarget_1 <- function(this, rectangle) {
        JR.sendSuper(NullInputRobot.jclass, this, "jm_mouseMoveToTarget_1", rectangle)
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseMoveToTarget_1", NullInputRobot.jvm_mouseMoveToTarget_1)

NullInputRobot.jvm_mouseMoveToTarget_3 <- function(this, rectangle, x, y) {
        JR.sendSuper(NullInputRobot.jclass, this, "jm_mouseMoveToTarget_3", rectangle, x, y)
}
JR.defineMethod(NullInputRobot.jclass, "jm_mouseMoveToTarget_3", NullInputRobot.jvm_mouseMoveToTarget_3)



