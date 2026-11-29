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

FrameUtil.jclass <- JR.newClass("FrameUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
FrameUtil.jcell_instance <- NULL
FrameUtil.jclinitDone <- FALSE
FrameUtil.jclinit <- function() {
    if (!FrameUtil.jclinitDone) {
        FrameUtil.jclinitDone <<- TRUE
        FrameUtil.jcell_instance <<- FrameUtil.jnew_0()
    }
    invisible(NULL)
}
FrameUtil.jstatic_instance <- function() { FrameUtil.jclinit(); FrameUtil.jcell_instance }
FrameUtil.jsetstatic_instance <- function(jvalue) { FrameUtil.jclinit(); FrameUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FrameUtil.jfields <- function(this) {
    invisible(NULL)
}

FrameUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FrameUtil.jfields(this)
    invisible(this)
}
FrameUtil.jnew_0 <- function() { this <- JR.newObject(FrameUtil.jclass); FrameUtil.jinit_0(this); this }

FrameUtil.jm_getInstance_0 <- function() {
        return(FrameUtil.jstatic_instance())
}

FrameUtil.jvm_getFrameForAngle_2 <- function(this, angle, angleIncrement) {
        return(JR.idiv(JR.send(this, "jm_adjustAngleToFrameAngle_1", angle), angleIncrement))
}
JR.defineMethod(FrameUtil.jclass, "jm_getFrameForAngle_2", FrameUtil.jvm_getFrameForAngle_2)

FrameUtil.jvm_getFrameAngle_2 <- function(this, frame, angleIncrement) {
        frameAngle <- JR.i32(JR.imul(angleIncrement, frame) - 90)
        return(JR.send(this, "jm_adjustAngleToFrameAngle_1", frameAngle))
}
JR.defineMethod(FrameUtil.jclass, "jm_getFrameAngle_2", FrameUtil.jvm_getFrameAngle_2)

FrameUtil.jvm_adjustAngleToFrameAngle_1 <- function(this, currentAngle) {
        angleFactory <- AngleFactory.jm_getInstance_0()
        if (currentAngle > 359) {
            currentAngle <- (JR.i32(currentAngle - JR.get(angleFactory, "TOTAL_ANGLE")))
            while (currentAngle > 359) {
                currentAngle <- (JR.i32(currentAngle - JR.get(angleFactory, "TOTAL_ANGLE")))
            }
        }
        if (currentAngle < 0) {
            currentAngle <- (JR.i32(currentAngle + JR.get(angleFactory, "TOTAL_ANGLE")))
            while (currentAngle < 0) {
                currentAngle <- (JR.i32(currentAngle + JR.get(angleFactory, "TOTAL_ANGLE")))
            }
        }
        return(currentAngle)
}
JR.defineMethod(FrameUtil.jclass, "jm_adjustAngleToFrameAngle_1", FrameUtil.jvm_adjustAngleToFrameAngle_1)



