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
# package org.allbinary.game.midlet

DemoGameMidlet.jclass <- JR.newClass("DemoGameMidlet", function() GameMidlet.jclass, function() list(),
    list(), FALSE)
DemoGameMidlet.jclinitDone <- FALSE
DemoGameMidlet.jclinit <- function() {
    if (!DemoGameMidlet.jclinitDone) {
        DemoGameMidlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoGameMidlet.jfields <- function(this) {
    invisible(NULL)
}

DemoGameMidlet.jinit_1 <- function(this, clientInformationFactory) {
        GameMidlet.jinit_1(this, clientInformationFactory)
        DemoGameMidlet.jfields(this)
    invisible(this)
}
DemoGameMidlet.jnew_1 <- function(jp1) { this <- JR.newObject(DemoGameMidlet.jclass); DemoGameMidlet.jinit_1(this, jp1); this }

DemoGameMidlet.jvm_isContinue_0 <- function(this) {
        hashtable <- JR.send(this, "jm_getStartStateHashtable_0")
        if (!is.null(hashtable) && JR.send(hashtable, "jm_size_0") > 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_isContinue_0", DemoGameMidlet.jvm_isContinue_0)

DemoGameMidlet.jvm_getHighestLevel_0 <- function(this) {
        return(1)
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_getHighestLevel_0", DemoGameMidlet.jvm_getHighestLevel_0)

DemoGameMidlet.jvm_createDemoGameCanvasRunnableInterface_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this, JR.get(this$commonStrings, "CREATE"))
        return(NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_createDemoGameCanvasRunnableInterface_0", DemoGameMidlet.jvm_createDemoGameCanvasRunnableInterface_0)

DemoGameMidlet.jvm_createGameCanvasRunnable_1 <- function(this, allBinaryGameLayerManager) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_createGameCanvasRunnable_1", DemoGameMidlet.jvm_createGameCanvasRunnable_1)

DemoGameMidlet.jvm_createGameCanvasRunnableInterface_0 <- function(this) {
        return(JR.send(this, "jm_createGameCanvasRunnable_1", JR.send(this, "jm_createGameLayerManager_0")))
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_createGameCanvasRunnableInterface_0", DemoGameMidlet.jvm_createGameCanvasRunnableInterface_0)

DemoGameMidlet.jvm_demoSetup_0 <- function(this) {
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_demoSetup_0", DemoGameMidlet.jvm_demoSetup_0)

DemoGameMidlet.jvm_postDemoSetup_0 <- function(this) {
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_postDemoSetup_0", DemoGameMidlet.jvm_postDemoSetup_0)

DemoGameMidlet.jvm_setDemo_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "setDemo")
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_start_0")
        JR.send(PrimaryThreadPool.jm_getInstance_0(), "jm_runTask_1", DemoRunnable.jnew_1(this))
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_setDemo_0", DemoGameMidlet.jvm_setDemo_0)

DemoGameMidlet.jvm_createGame_0 <- function(this) {
        CREATE_GAME <- "createGame"
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, CREATE_GAME)
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_start_0")
        hashtable <- JR.send(this, "jm_getStartStateHashtable_0")
        JR.send(this, "jm_setStartStateHashtable_1", JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
        JR.send(PrimaryThreadPool.jm_getInstance_0(), "jm_runTask_1", CreateGameRunnable.jnew_2(this, hashtable))
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, CREATE_GAME)
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_createGame_0", DemoGameMidlet.jvm_createGame_0)

DemoGameMidlet.jvm_isReady_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(DemoGameMidlet.jclass, "jm_isReady_0", DemoGameMidlet.jvm_isReady_0)



