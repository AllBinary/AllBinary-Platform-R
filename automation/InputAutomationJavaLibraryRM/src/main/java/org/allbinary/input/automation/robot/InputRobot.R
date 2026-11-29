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

InputRobot.jclass <- JR.newClass("InputRobot", function() JObject.jclass, function() list(InputRobotInterface.jclass),
    list(logUtil = NULL, robot = NULL), FALSE)
InputRobot.jcell_NAME <- NULL
InputRobot.jclinitDone <- FALSE
InputRobot.jclinit <- function() {
    if (!InputRobot.jclinitDone) {
        InputRobot.jclinitDone <<- TRUE
        InputRobot.jcell_NAME <<- "Java Robot"
    }
    invisible(NULL)
}
InputRobot.jstatic_NAME <- function() { InputRobot.jclinit(); InputRobot.jcell_NAME }
InputRobot.jsetstatic_NAME <- function(jvalue) { InputRobot.jclinit(); InputRobot.jcell_NAME <<- jvalue; invisible(jvalue) }

InputRobot.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

InputRobot.jinit_1 <- function(this, graphicsDevice) {
    JObject.jinit_0(this)
    InputRobot.jfields(this)
        this$robot <- Robot.jnew_1(graphicsDevice)
    invisible(this)
}
InputRobot.jnew_1 <- function(jp1) { this <- JR.newObject(InputRobot.jclass); InputRobot.jinit_1(this, jp1); this }

InputRobot.jvm_getName_0 <- function(this) {
        return(InputRobot.jstatic_NAME())
}
JR.defineMethod(InputRobot.jclass, "jm_getName_0", InputRobot.jvm_getName_0)

InputRobot.jvm_getHelpSet_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(InputRobot.jclass, "jm_getHelpSet_0", InputRobot.jvm_getHelpSet_0)

InputRobot.jvm_getMousePoint_0 <- function(this) {
        point <- JR.send(MouseInfo.jm_getPointerInfo_0(), "jm_getLocation_0")
        return(point)
}
JR.defineMethod(InputRobot.jclass, "jm_getMousePoint_0", InputRobot.jvm_getMousePoint_0)

InputRobot.jvm_mouseMoveToTarget_3 <- function(this, rectangle, x, y) {
        point <- PointHelper.jm_getCenterPoint_1(rectangle)
        JR.send(this$robot, "jm_mouseMove_2", JR.i32(JR.get(point, "x") + x), JR.i32(JR.get(point, "y") + y))
        message <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Moved Mouse To: x: "), "jm_appendint_1", JR.get(point, "x")), "jm_append_1", " y: "), "jm_appendint_1", JR.get(point, "y")), "jm_append_1", " in the middle of: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", rectangle)))
        JR.send(this$logUtil, "jm_putF_3", message, this, "moveMouseToTarget")
}
JR.defineMethod(InputRobot.jclass, "jm_mouseMoveToTarget_3", InputRobot.jvm_mouseMoveToTarget_3)

InputRobot.jvm_mouseMove_1 <- function(this, point) {
        JR.send(this, "jm_mouseMove_2", JR.get(point, "x"), JR.get(point, "y"))
}
JR.defineMethod(InputRobot.jclass, "jm_mouseMove_1", InputRobot.jvm_mouseMove_1)

InputRobot.jvm_mouseMove_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(InputRobot.jclass, "jm_mouseMove_2", InputRobot.jvm_mouseMove_2)

InputRobot.jvm_mouseMoveToTarget_1 <- function(this, rectangle) {
        JR.send(this, "jm_mouseMoveToTarget_3", rectangle, 0, 0)
}
JR.defineMethod(InputRobot.jclass, "jm_mouseMoveToTarget_1", InputRobot.jvm_mouseMoveToTarget_1)

InputRobot.jvm_createScreenCapture_1 <- function(this, screenRect) {
        return(JR.send(this$robot, "jm_createScreenCapture_1", screenRect))
}
JR.defineMethod(InputRobot.jclass, "jm_createScreenCapture_1", InputRobot.jvm_createScreenCapture_1)

InputRobot.jvm_delay_1 <- function(this, ms) {
        JR.send(this$robot, "jm_delay_1", ms)
}
JR.defineMethod(InputRobot.jclass, "jm_delay_1", InputRobot.jvm_delay_1)

InputRobot.jvm_getAutoDelay_0 <- function(this) {
        return(JR.send(this$robot, "jm_getAutoDelay_0"))
}
JR.defineMethod(InputRobot.jclass, "jm_getAutoDelay_0", InputRobot.jvm_getAutoDelay_0)

InputRobot.jvm_getPixelColor_2 <- function(this, x, y) {
        return(JR.send(this$robot, "jm_getPixelColor_2", x, y))
}
JR.defineMethod(InputRobot.jclass, "jm_getPixelColor_2", InputRobot.jvm_getPixelColor_2)

InputRobot.jvm_isAutoWaitForIdle_0 <- function(this) {
        return(JR.send(this$robot, "jm_isAutoWaitForIdle_0"))
}
JR.defineMethod(InputRobot.jclass, "jm_isAutoWaitForIdle_0", InputRobot.jvm_isAutoWaitForIdle_0)

InputRobot.jvm_keyPress_1 <- function(this, keycode) {
        JR.send(this$robot, "jm_keyPress_1", keycode)
}
JR.defineMethod(InputRobot.jclass, "jm_keyPress_1", InputRobot.jvm_keyPress_1)

InputRobot.jvm_keyRelease_1 <- function(this, keycode) {
        JR.send(this$robot, "jm_keyRelease_1", keycode)
}
JR.defineMethod(InputRobot.jclass, "jm_keyRelease_1", InputRobot.jvm_keyRelease_1)

InputRobot.jvm_mousePress_1 <- function(this, buttons) {
        JR.send(this$robot, "jm_mousePress_1", buttons)
}
JR.defineMethod(InputRobot.jclass, "jm_mousePress_1", InputRobot.jvm_mousePress_1)

InputRobot.jvm_mouseRelease_1 <- function(this, buttons) {
        JR.send(this$robot, "jm_mouseRelease_1", buttons)
}
JR.defineMethod(InputRobot.jclass, "jm_mouseRelease_1", InputRobot.jvm_mouseRelease_1)

InputRobot.jvm_mouseWheel_1 <- function(this, wheelAmt) {
        JR.send(this$robot, "jm_mouseWheel_1", wheelAmt)
}
JR.defineMethod(InputRobot.jclass, "jm_mouseWheel_1", InputRobot.jvm_mouseWheel_1)

InputRobot.jvm_setAutoDelay_1 <- function(this, ms) {
        JR.send(this$robot, "jm_setAutoDelay_1", ms)
}
JR.defineMethod(InputRobot.jclass, "jm_setAutoDelay_1", InputRobot.jvm_setAutoDelay_1)

InputRobot.jvm_setAutoWaitForIdle_1 <- function(this, isOn) {
        JR.send(this$robot, "jm_setAutoWaitForIdle_1", isOn)
}
JR.defineMethod(InputRobot.jclass, "jm_setAutoWaitForIdle_1", InputRobot.jvm_setAutoWaitForIdle_1)

InputRobot.jvm_toString_0 <- function(this) {
        return(JR.toString(this$robot))
}
JR.defineMethod(InputRobot.jclass, "jm_toString_0", InputRobot.jvm_toString_0)

InputRobot.jvm_waitForIdle_0 <- function(this) {
        JR.send(this$robot, "jm_waitForIdle_0")
}
JR.defineMethod(InputRobot.jclass, "jm_waitForIdle_0", InputRobot.jvm_waitForIdle_0)

InputRobot.jvm_on_0 <- function(this) {
}
JR.defineMethod(InputRobot.jclass, "jm_on_0", InputRobot.jvm_on_0)

InputRobot.jvm_off_0 <- function(this) {
}
JR.defineMethod(InputRobot.jclass, "jm_off_0", InputRobot.jvm_off_0)



