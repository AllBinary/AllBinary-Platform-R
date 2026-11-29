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

AngleFactory.jclass <- JR.newClass("AngleFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, TOTAL_ANGLE = 0, QUARTER_TOTAL_ANGLE = 0, angleArray = NULL, NEGATIVE_ONE = 0, NOT_ANGLE = NULL, DOWN = NULL, UP = NULL, LEFT = NULL, RIGHT = NULL, frameUtil = NULL), FALSE)
AngleFactory.jcell_instance <- NULL
AngleFactory.jclinitDone <- FALSE
AngleFactory.jclinit <- function() {
    if (!AngleFactory.jclinitDone) {
        AngleFactory.jclinitDone <<- TRUE
        AngleFactory.jcell_instance <<- AngleFactory.jnew_0()
    }
    invisible(NULL)
}
AngleFactory.jstatic_instance <- function() { AngleFactory.jclinit(); AngleFactory.jcell_instance }
AngleFactory.jsetstatic_instance <- function(jvalue) { AngleFactory.jclinit(); AngleFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AngleFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$TOTAL_ANGLE <- 360
    this$QUARTER_TOTAL_ANGLE <- 90
    this$angleArray <- JR.newArray(NULL, this$TOTAL_ANGLE)
    this$NEGATIVE_ONE <- JR.i16(JR.i32(-1))
    this$NOT_ANGLE <- NamedAngle.jnew_2(this$NEGATIVE_ONE, JR.get(CommonStrings.jm_getInstance_0(), "EMPTY"))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$frameUtil <- FrameUtil.jm_getInstance_0()
    invisible(NULL)
}

AngleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AngleFactory.jfields(this)
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        total <- JR.i16(JR.alength(this$angleArray))
        this$UP <- NamedAngle.jnew_2(JR.i16(0), JR.get(commonPhoneStrings, "UP"))
        JR.aset(this$angleArray, 0, this$UP)
        {
            index <- 1
            while (index < 90) {
            JR.aset(this$angleArray, index, Angle.jnew_1(JR.i16(index)))
                index <- JR.i32(index + 1)
            }
        }
        this$RIGHT <- NamedAngle.jnew_2(JR.i16(90), JR.get(commonPhoneStrings, "RIGHT"))
        JR.aset(this$angleArray, 90, this$RIGHT)
        {
            index <- 91
            while (index < 180) {
            JR.aset(this$angleArray, index, Angle.jnew_1(JR.i16(index)))
                index <- JR.i32(index + 1)
            }
        }
        this$DOWN <- NamedAngle.jnew_2(JR.i16(180), JR.get(commonPhoneStrings, "DOWN"))
        JR.aset(this$angleArray, 180, this$DOWN)
        {
            index <- 181
            while (index < 270) {
            JR.aset(this$angleArray, index, Angle.jnew_1(JR.i16(index)))
                index <- JR.i32(index + 1)
            }
        }
        this$LEFT <- NamedAngle.jnew_2(JR.i16(270), JR.get(commonPhoneStrings, "LEFT"))
        JR.aset(this$angleArray, 270, this$LEFT)
        {
            index <- 271
            while (index < total) {
            JR.aset(this$angleArray, index, Angle.jnew_1(JR.i16(index)))
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
AngleFactory.jnew_0 <- function() { this <- JR.newObject(AngleFactory.jclass); AngleFactory.jinit_0(this); this }

AngleFactory.jm_getInstance_0 <- function() {
        return(AngleFactory.jstatic_instance())
}

AngleFactory.jvm_getAt_1 <- function(this, index) {
        adjustedIndex <- JR.send(this$frameUtil, "jm_adjustAngleToFrameAngle_1", index)
        return(JR.aget(this$angleArray, adjustedIndex))
}
JR.defineMethod(AngleFactory.jclass, "jm_getAt_1", AngleFactory.jvm_getAt_1)

AngleFactory.jvm_getClosestDirection_1 <- function(this, angle) {
        if ((angle >= 315 && angle < 360) || (angle >= 0 && angle < 45)) {
            return(this$UP)
        } else if (angle >= 45 && angle < 135) {
            return(this$RIGHT)
        } else if (angle >= 135 && angle < 225) {
            return(this$DOWN)
        } else if (angle >= 225 && angle < 315) {
            return(this$LEFT)
        }
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(AngleFactory.jclass, "jm_getClosestDirection_1", AngleFactory.jvm_getClosestDirection_1)

AngleFactory.jvm_getGeneralDirection_0 <- function(this) {
        return(this$NOT_ANGLE)
}
JR.defineMethod(AngleFactory.jclass, "jm_getGeneralDirection_0", AngleFactory.jvm_getGeneralDirection_0)

AngleFactory.jm_main_1 <- function(args) {
        stringMaker <- StringMaker.jnew_0()
        angleFactory <- AngleFactory.jm_getInstance_0()
        {
            index <- 0
            while (index < 360) {
            JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_appendint_1", index), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "FORWARD_SLASH")), "jm_appendshort_1", JR.send(JR.send(angleFactory, "jm_getClosestDirection_1", index), "jm_getValue_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(LogUtil.jm_getInstance_0(), "jm_putF_3", JR.toString(stringMaker), "main", "main")
}



