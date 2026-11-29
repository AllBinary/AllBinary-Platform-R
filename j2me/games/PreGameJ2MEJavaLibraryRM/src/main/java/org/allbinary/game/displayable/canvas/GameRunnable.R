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
# package org.allbinary.game.displayable.canvas

GameRunnable.jclass <- JR.newClass("GameRunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(WAIT = 0, FAST = 0, waitInMillis = 0), FALSE)
GameRunnable.jclinitDone <- FALSE
GameRunnable.jclinit <- function() {
    if (!GameRunnable.jclinitDone) {
        GameRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameRunnable.jfields <- function(this) {
    this$WAIT <- 240
    this$FAST <- 60
    this$waitInMillis <- this$WAIT
    invisible(NULL)
}

GameRunnable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameRunnable.jfields(this)
    invisible(this)
}
GameRunnable.jnew_0 <- function() { this <- JR.newObject(GameRunnable.jclass); GameRunnable.jinit_0(this); this }

GameRunnable.jvm_run_0 <- function(this) {
        JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_process_0")
}
JR.defineMethod(GameRunnable.jclass, "jm_run_0", GameRunnable.jvm_run_0)

GameRunnable.jvm_processLoopSleep_0 <- function(this) {
        Thread.jm_sleep_1(this$waitInMillis)
}
JR.defineMethod(GameRunnable.jclass, "jm_processLoopSleep_0", GameRunnable.jvm_processLoopSleep_0)



