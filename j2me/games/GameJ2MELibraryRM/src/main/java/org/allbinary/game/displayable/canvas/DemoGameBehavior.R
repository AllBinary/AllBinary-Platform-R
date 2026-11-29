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
# package org.allbinary.game.displayable.canvas

DemoGameBehavior.jclass <- JR.newClass("DemoGameBehavior", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DemoGameBehavior.jcell_instance <- NULL
DemoGameBehavior.jclinitDone <- FALSE
DemoGameBehavior.jclinit <- function() {
    if (!DemoGameBehavior.jclinitDone) {
        DemoGameBehavior.jclinitDone <<- TRUE
        DemoGameBehavior.jcell_instance <<- DemoGameBehavior.jnew_0()
    }
    invisible(NULL)
}
DemoGameBehavior.jstatic_instance <- function() { DemoGameBehavior.jclinit(); DemoGameBehavior.jcell_instance }
DemoGameBehavior.jsetstatic_instance <- function(jvalue) { DemoGameBehavior.jclinit(); DemoGameBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

DemoGameBehavior.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
DemoGameBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DemoGameBehavior.jfields(this)
    invisible(this)
}
DemoGameBehavior.jnew_0 <- function() { this <- JR.newObject(DemoGameBehavior.jclass); DemoGameBehavior.jinit_0(this); this }

DemoGameBehavior.jm_getInstance_0 <- function() {
        return(DemoGameBehavior.jstatic_instance())
}

DemoGameBehavior.jvm_init_0 <- function(this) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_init_0", DemoGameBehavior.jvm_init_0)

DemoGameBehavior.jvm_pause_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_pause_1", DemoGameBehavior.jvm_pause_1)

DemoGameBehavior.jvm_unPause_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_unPause_1", DemoGameBehavior.jvm_unPause_1)

DemoGameBehavior.jvm_updateTouch_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_updateTouch_1", DemoGameBehavior.jvm_updateTouch_1)

DemoGameBehavior.jvm_updateScreenButtonPaintable_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_setTouchPaintableP_1", NullPaintable.jm_getInstance_0())
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_updateScreenButtonPaintable_1", DemoGameBehavior.jvm_updateScreenButtonPaintable_1)

DemoGameBehavior.jvm_setGameState_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_setGameState_1", DemoGameBehavior.jvm_setGameState_1)

DemoGameBehavior.jvm_removeAllGameKeyInputListeners_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_removeAllGameKeyInputListeners_1", DemoGameBehavior.jvm_removeAllGameKeyInputListeners_1)

DemoGameBehavior.jvm_updateEndGameProcessor_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_updateEndGameProcessor_1", DemoGameBehavior.jvm_updateEndGameProcessor_1)

DemoGameBehavior.jvm_buildGame_1 <- function(this, allBinaryGameCanvas) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_buildGame_1", DemoGameBehavior.jvm_buildGame_1)

DemoGameBehavior.jvm_run_1 <- function(this, allBinaryGameCanvas) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.get(GameTypeFactory.jm_getInstance_0(), "BOT")), this, JR.get(commonStrings, "RUN"))
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_run_1", DemoGameBehavior.jvm_run_1)

DemoGameBehavior.jvm_setHighScore_6 <- function(this, abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) {
}
JR.defineMethod(DemoGameBehavior.jclass, "jm_setHighScore_6", DemoGameBehavior.jvm_setHighScore_6)



