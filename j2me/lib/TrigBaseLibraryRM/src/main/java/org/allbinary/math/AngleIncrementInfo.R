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
# package org.allbinary.math

AngleIncrementInfo.jclass <- JR.newClass("AngleIncrementInfo", function() JObject.jclass, function() list(),
    list(angleIncrement = 0, DOWN_FRAME = NULL, UP_FRAME = NULL, LEFT_FRAME = NULL, RIGHT_FRAME = NULL, frameUtil = NULL), FALSE)
AngleIncrementInfo.jcell_INCREMENT <- NULL
AngleIncrementInfo.jclinitDone <- FALSE
AngleIncrementInfo.jclinit <- function() {
    if (!AngleIncrementInfo.jclinitDone) {
        AngleIncrementInfo.jclinitDone <<- TRUE
        AngleIncrementInfo.jcell_INCREMENT <<- "Inc: "
    }
    invisible(NULL)
}
AngleIncrementInfo.jstatic_INCREMENT <- function() { AngleIncrementInfo.jclinit(); AngleIncrementInfo.jcell_INCREMENT }
AngleIncrementInfo.jsetstatic_INCREMENT <- function(jvalue) { AngleIncrementInfo.jclinit(); AngleIncrementInfo.jcell_INCREMENT <<- jvalue; invisible(jvalue) }

AngleIncrementInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$frameUtil <- FrameUtil.jm_getInstance_0()
    invisible(NULL)
}

AngleIncrementInfo.jinit_1 <- function(this, angleIncrement) {
    JObject.jinit_0(this)
    AngleIncrementInfo.jfields(this)
        this$angleIncrement <- angleIncrement
        angleFactory <- AngleFactory.jm_getInstance_0()
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        this$DOWN_FRAME <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.idiv(JR.send(JR.get(angleFactory, "DOWN"), "jm_getValue_0"), this$angleIncrement))
        this$UP_FRAME <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.send(JR.get(angleFactory, "UP"), "jm_getValue_0"))
        this$LEFT_FRAME <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.idiv(JR.send(JR.get(angleFactory, "LEFT"), "jm_getValue_0"), this$angleIncrement))
        this$RIGHT_FRAME <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.idiv(JR.send(JR.get(angleFactory, "RIGHT"), "jm_getValue_0"), this$angleIncrement))
    invisible(this)
}
AngleIncrementInfo.jnew_1 <- function(jp1) { this <- JR.newObject(AngleIncrementInfo.jclass); AngleIncrementInfo.jinit_1(this, jp1); this }

AngleIncrementInfo.jvm_getFrameAngle_1 <- function(this, frame) {
        return(JR.send(this$frameUtil, "jm_getFrameAngle_2", frame, this$angleIncrement))
}
JR.defineMethod(AngleIncrementInfo.jclass, "jm_getFrameAngle_1", AngleIncrementInfo.jvm_getFrameAngle_1)

AngleIncrementInfo.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(AngleIncrementInfo.jclass, "jm_getAngleIncrement_0", AngleIncrementInfo.jvm_getAngleIncrement_0)

AngleIncrementInfo.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", AngleIncrementInfo.jstatic_INCREMENT()), "jm_appendshort_1", this$angleIncrement)))
}
JR.defineMethod(AngleIncrementInfo.jclass, "jm_toString_0", AngleIncrementInfo.jvm_toString_0)

AngleIncrementInfo.jvm_getClosestGeneralDirection_1 <- function(this, angle) {
        closestDirection <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 360)
        if (JR.i32(JR.send(this$UP_FRAME, "jm_intValue_0") - angle) < JR.i32(JR.send(closestDirection, "jm_intValue_0") - angle)) {
            closestDirection <- this$UP_FRAME
        }
        if (JR.i32(JR.send(this$DOWN_FRAME, "jm_intValue_0") - angle) < JR.i32(JR.send(closestDirection, "jm_intValue_0") - angle)) {
            closestDirection <- this$DOWN_FRAME
        }
        if (JR.i32(JR.send(this$LEFT_FRAME, "jm_intValue_0") - angle) < JR.i32(JR.send(closestDirection, "jm_intValue_0") - angle)) {
            closestDirection <- this$LEFT_FRAME
        }
        if (JR.i32(JR.send(this$RIGHT_FRAME, "jm_intValue_0") - angle) < JR.i32(JR.send(closestDirection, "jm_intValue_0") - angle)) {
            closestDirection <- this$RIGHT_FRAME
        }
        return(JR.send(closestDirection, "jm_intValue_0"))
}
JR.defineMethod(AngleIncrementInfo.jclass, "jm_getClosestGeneralDirection_1", AngleIncrementInfo.jvm_getClosestGeneralDirection_1)



