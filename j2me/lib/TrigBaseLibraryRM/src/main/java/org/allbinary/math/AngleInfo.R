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

AngleInfo.jclass <- JR.newClass("AngleInfo", function() JObject.jclass, function() list(),
    list(angleIncrementInfo = NULL, angle = 0, frameUtil = NULL), FALSE)
AngleInfo.jcell_ANGLE <- NULL
AngleInfo.jclinitDone <- FALSE
AngleInfo.jclinit <- function() {
    if (!AngleInfo.jclinitDone) {
        AngleInfo.jclinitDone <<- TRUE
        AngleInfo.jcell_ANGLE <<- "Angle: "
    }
    invisible(NULL)
}
AngleInfo.jstatic_ANGLE <- function() { AngleInfo.jclinit(); AngleInfo.jcell_ANGLE }
AngleInfo.jsetstatic_ANGLE <- function(jvalue) { AngleInfo.jclinit(); AngleInfo.jcell_ANGLE <<- jvalue; invisible(jvalue) }

AngleInfo.jfields <- function(this) {
    invisible(NULL)
    this$angle <- 0
    this$frameUtil <- FrameUtil.jm_getInstance_0()
    invisible(NULL)
}

AngleInfo.jinit_1 <- function(this, angleIncrementInfo) {
    JObject.jinit_0(this)
    AngleInfo.jfields(this)
        this$angleIncrementInfo <- angleIncrementInfo
    invisible(this)
}
AngleInfo.jnew_1 <- function(jp1) { this <- JR.newObject(AngleInfo.jclass); AngleInfo.jinit_1(this, jp1); this }

AngleInfo.jm_getInstance_1 <- function(angleIncrement) {
        return(AngleInfo.jnew_1(JR.send(AngleIncrementInfoFactory.jm_getInstance_0(), "jm_getAt_1", angleIncrement)))
}

AngleInfo.jvm_adjustAngle_1 <- function(this, frame) {
        newAngle <- JR.i32(JR.imul(JR.send(this$angleIncrementInfo, "jm_getAngleIncrement_0"), frame) - 90)
        JR.send(this, "jm_setAngle_1", JR.i16(JR.send(this$frameUtil, "jm_adjustAngleToFrameAngle_1", newAngle)))
}
JR.defineMethod(AngleInfo.jclass, "jm_adjustAngle_1", AngleInfo.jvm_adjustAngle_1)

AngleInfo.jvm_getAngle_0 <- function(this) {
        return(this$angle)
}
JR.defineMethod(AngleInfo.jclass, "jm_getAngle_0", AngleInfo.jvm_getAngle_0)

AngleInfo.jvm_setAngle_1 <- function(this, angle) {
        this$angle <- angle
}
JR.defineMethod(AngleInfo.jclass, "jm_setAngle_1", AngleInfo.jvm_setAngle_1)

AngleInfo.jvm_getAngleIncrementInfo_0 <- function(this) {
        return(this$angleIncrementInfo)
}
JR.defineMethod(AngleInfo.jclass, "jm_getAngleIncrementInfo_0", AngleInfo.jvm_getAngleIncrementInfo_0)

AngleInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", AngleInfo.jstatic_ANGLE())
        JR.send(stringBuffer, "jm_appendshort_1", this$angle)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getAngleIncrementInfo_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AngleInfo.jclass, "jm_toString_0", AngleInfo.jvm_toString_0)



