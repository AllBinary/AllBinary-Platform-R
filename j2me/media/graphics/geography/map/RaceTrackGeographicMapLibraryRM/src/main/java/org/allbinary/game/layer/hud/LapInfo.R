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
# package org.allbinary.game.layer.hud

LapInfo.jclass <- JR.newClass("LapInfo", function() JObject.jclass, function() list(),
    list(numberOfLaps = 0, totalLaps = 0), FALSE)
LapInfo.jcell_NULL_LAP_INFO <- NULL
LapInfo.jclinitDone <- FALSE
LapInfo.jclinit <- function() {
    if (!LapInfo.jclinitDone) {
        LapInfo.jclinitDone <<- TRUE
        LapInfo.jcell_NULL_LAP_INFO <<- LapInfo.jnew_1(JR.i32(-1))
    }
    invisible(NULL)
}
LapInfo.jstatic_NULL_LAP_INFO <- function() { LapInfo.jclinit(); LapInfo.jcell_NULL_LAP_INFO }
LapInfo.jsetstatic_NULL_LAP_INFO <- function(jvalue) { LapInfo.jclinit(); LapInfo.jcell_NULL_LAP_INFO <<- jvalue; invisible(jvalue) }

LapInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LapInfo.jinit_1 <- function(this, totalLaps) {
    JObject.jinit_0(this)
    LapInfo.jfields(this)
        this$totalLaps <- totalLaps
        this$numberOfLaps <- 1
    invisible(this)
}
LapInfo.jnew_1 <- function(jp1) { this <- JR.newObject(LapInfo.jclass); LapInfo.jinit_1(this, jp1); this }

LapInfo.jvm_add_0 <- function(this) {
        this$numberOfLaps <- JR.i32(this$numberOfLaps + 1)
}
JR.defineMethod(LapInfo.jclass, "jm_add_0", LapInfo.jvm_add_0)

LapInfo.jvm_getCurrentLap_0 <- function(this) {
        return(this$numberOfLaps)
}
JR.defineMethod(LapInfo.jclass, "jm_getCurrentLap_0", LapInfo.jvm_getCurrentLap_0)

LapInfo.jvm_getTotalLaps_0 <- function(this) {
        return(this$totalLaps)
}
JR.defineMethod(LapInfo.jclass, "jm_getTotalLaps_0", LapInfo.jvm_getTotalLaps_0)

LapInfo.jvm_isDone_0 <- function(this) {
        if (this$numberOfLaps >= this$totalLaps) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(LapInfo.jclass, "jm_isDone_0", LapInfo.jvm_isDone_0)

LapInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "isDone: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isDone_0"))
        JR.send(stringBuffer, "jm_append_1", " CurrentLap: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getCurrentLap_0"))
        JR.send(stringBuffer, "jm_append_1", " Total Laps: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getTotalLaps_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(LapInfo.jclass, "jm_toString_0", LapInfo.jvm_toString_0)



