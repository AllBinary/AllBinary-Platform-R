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
# package org.allbinary.input.automation

AbstractInputRobot.jclass <- JR.newClass("AbstractInputRobot", function() JObject.jclass, function() list(),
    list(logUtil = NULL, helpSet = NULL), FALSE)
AbstractInputRobot.jclinitDone <- FALSE
AbstractInputRobot.jclinit <- function() {
    if (!AbstractInputRobot.jclinitDone) {
        AbstractInputRobot.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbstractInputRobot.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

AbstractInputRobot.jinit_1 <- function(this, helpSet) {
    JObject.jinit_0(this)
    AbstractInputRobot.jfields(this)
        JR.send(this, "jm_setHelpSet_1", helpSet)
    invisible(this)
}
AbstractInputRobot.jnew_1 <- function(jp1) { this <- JR.newObject(AbstractInputRobot.jclass); AbstractInputRobot.jinit_1(this, jp1); this }

AbstractInputRobot.jvm_getHelpSet_0 <- function(this) {
        return(this$helpSet)
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_getHelpSet_0", AbstractInputRobot.jvm_getHelpSet_0)

AbstractInputRobot.jvm_mouseMove_1 <- function(this, point) {
        JR.send(this, "jm_mouseMove_2", JR.get(point, "x"), JR.get(point, "y"))
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Moved Mouse To: x: ", JR.str(JR.get(point, "x")))), " y: ")), JR.str(JR.get(point, "y"))), this, "moveMouse")
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_mouseMove_1", AbstractInputRobot.jvm_mouseMove_1)

AbstractInputRobot.jvm_mouseMoveToTarget_3 <- function(this, rectangle, x, y) {
        point <- PointHelper.jm_getCenterPoint_1(rectangle)
        JR.send(this, "jm_mouseMove_2", JR.i32(JR.get(point, "x") + x), JR.i32(JR.get(point, "y") + y))
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Moved Mouse To: x: ", JR.str(JR.get(point, "x")))), " y: ")), JR.str(JR.get(point, "y")))), " in the middle of: ")), JR.str(rectangle)), this, "moveMouseToTarget")
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_mouseMoveToTarget_3", AbstractInputRobot.jvm_mouseMoveToTarget_3)

AbstractInputRobot.jvm_mouseMoveToTarget_1 <- function(this, rectangle) {
        JR.send(this, "jm_mouseMoveToTarget_3", rectangle, 0, 0)
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_mouseMoveToTarget_1", AbstractInputRobot.jvm_mouseMoveToTarget_1)

AbstractInputRobot.jvm_mouseMove_2 <- function(this, x, y) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_mouseMove_2", AbstractInputRobot.jvm_mouseMove_2)

AbstractInputRobot.jvm_setHelpSet_1 <- function(this, helpSet) {
        this$helpSet <- helpSet
}
JR.defineMethod(AbstractInputRobot.jclass, "jm_setHelpSet_1", AbstractInputRobot.jvm_setHelpSet_1)



