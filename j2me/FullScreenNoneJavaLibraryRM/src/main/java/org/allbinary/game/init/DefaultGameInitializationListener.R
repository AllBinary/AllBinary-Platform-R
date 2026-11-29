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
# package org.allbinary.game.init

DefaultGameInitializationListener.jclass <- JR.newClass("DefaultGameInitializationListener", function() JObject.jclass, function() list(GameInitializedListenerInterface.jclass),
    list(logUtil = NULL, swtJOGLProcessor = NULL, firstTime = FALSE), FALSE)
DefaultGameInitializationListener.jclinitDone <- FALSE
DefaultGameInitializationListener.jclinit <- function() {
    if (!DefaultGameInitializationListener.jclinitDone) {
        DefaultGameInitializationListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DefaultGameInitializationListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$swtJOGLProcessor <- SWTJOGLProcessor.jm_getInstance_0()
    this$firstTime <- TRUE
    invisible(NULL)
}

DefaultGameInitializationListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DefaultGameInitializationListener.jfields(this)
        gameInitializedEventHandler <- GameInitializedEventHandler.jm_getInstance_0()
        JR.send(gameInitializedEventHandler, "jm_removeAllListeners_0")
        JR.send(gameInitializedEventHandler, "jm_addListenerInterface_1", this)
    invisible(this)
}
DefaultGameInitializationListener.jnew_0 <- function() { this <- JR.newObject(DefaultGameInitializationListener.jclass); DefaultGameInitializationListener.jinit_0(this); this }

DefaultGameInitializationListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(DefaultGameInitializationListener.jclass, "jm_onEvent_1", DefaultGameInitializationListener.jvm_onEvent_1)

DefaultGameInitializationListener.jvm_onGameInitialized_1 <- function(this, gameInitializedEvent) {
        ON_GAME_INITIALIZED <- "onGameInitialized"
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, ON_GAME_INITIALIZED)
            while (!JR.send(this$swtJOGLProcessor, "jm_isHolderCreated_0")) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "UPDATE"), this, ON_GAME_INITIALIZED)
                Thread.jm_sleep_1(20)
            }
            JR.send(FeatureResourceInitializationUtil.jm_getInstance_0(), "jm_init_1", JR.send(gameInitializedEvent, "jm_getLevel_0"))
            if (this$firstTime) {
                this$firstTime <- FALSE
            } else {
                JR.send(this$swtJOGLProcessor, "jm_onSurfaceChanged_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, ON_GAME_INITIALIZED, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DefaultGameInitializationListener.jclass, "jm_onGameInitialized_1", DefaultGameInitializationListener.jvm_onGameInitialized_1)



