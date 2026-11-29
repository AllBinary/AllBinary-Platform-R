# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.time

GameTickTimeDelayHelper.jclass <- JR.newClass("GameTickTimeDelayHelper", function() JObject.jclass, function() list(),
    list(timeDelta = 0, startTime = 0, lastStartTime = 0), FALSE)
GameTickTimeDelayHelper.jclinitDone <- FALSE
GameTickTimeDelayHelper.jclinit <- function() {
    if (!GameTickTimeDelayHelper.jclinitDone) {
        GameTickTimeDelayHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameTickTimeDelayHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameTickTimeDelayHelper.jinit_1 <- function(this, startTime) {
    JObject.jinit_0(this)
    GameTickTimeDelayHelper.jfields(this)
        this$startTime <- startTime
        this$lastStartTime <- 0
    invisible(this)
}
GameTickTimeDelayHelper.jnew_1 <- function(jp1) { this <- JR.newObject(GameTickTimeDelayHelper.jclass); GameTickTimeDelayHelper.jinit_1(this, jp1); this }

GameTickTimeDelayHelper.jvm_setStartTime_0 <- function(this) {
        this$startTime <- System.jm_currentTimeMillis_0()
        return(this$startTime)
}
JR.defineMethod(GameTickTimeDelayHelper.jclass, "jm_setStartTime_0", GameTickTimeDelayHelper.jvm_setStartTime_0)

GameTickTimeDelayHelper.jvm_loop_0 <- function(this) {
        if (this$lastStartTime == Long.jstatic_MIN_VALUE()) {
            this$timeDelta <- 0
        } else {
            this$timeDelta <- JR.i64(System.jm_currentTimeMillis_0() - this$lastStartTime)
        }
}
JR.defineMethod(GameTickTimeDelayHelper.jclass, "jm_loop_0", GameTickTimeDelayHelper.jvm_loop_0)

GameTickTimeDelayHelper.jvm_getTimeFromStart_0 <- function(this) {
        return(JR.i64(this$startTime - this$lastStartTime))
}
JR.defineMethod(GameTickTimeDelayHelper.jclass, "jm_getTimeFromStart_0", GameTickTimeDelayHelper.jvm_getTimeFromStart_0)



