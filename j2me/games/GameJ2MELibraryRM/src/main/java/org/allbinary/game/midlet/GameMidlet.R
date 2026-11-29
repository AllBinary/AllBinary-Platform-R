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

GameMidlet.jclass <- JR.newClass("GameMidlet", function() ProgressMidlet.jclass, function() list(CommandListener.jclass),
    list(enumerationUtil = NULL, basicColorFactory = NULL, features = NULL, midletStrings = NULL, myCommandsFactory = NULL, gameStrings = NULL, gameAdStateFactory = NULL, gameStateFactory = NULL, tsUtil = NULL, DISPLAYABLE = NULL, COMMAND_NAME = NULL, NO_COMMAND = NULL, NO_DISPLAYABLE = NULL, COMMAND_ACTION = NULL, PAUSE_APP_BACKGROUND = NULL, UN_PAUSE_APP_BACKGROUND = NULL, aboutCommandProcessor = NULL, webCommandProcessor = NULL, gameMidletStateFactory = NULL, gameStartTimeHelper = NULL, fullScreenUtil = NULL, debugInterface = NULL, allbinaryGameCanvasRunnableInterface = NULL, thread = NULL, loadGameForm = NULL, isFullScreen = FALSE, resized = FALSE, startedBefore = FALSE), FALSE)
GameMidlet.jclinitDone <- FALSE
GameMidlet.jclinit <- function() {
    if (!GameMidlet.jclinitDone) {
        GameMidlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameMidlet.jfields <- function(this) {
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$midletStrings <- MidletStrings.jm_getInstance_0()
    this$myCommandsFactory <- MyCommandsFactory.jm_getInstance_0()
    this$gameStrings <- GameStrings.jm_getInstance_0()
    this$gameAdStateFactory <- GameAdStateFactory.jm_getInstance_0()
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$DISPLAYABLE <- " Displayable: "
    this$COMMAND_NAME <- "command Name/Label: "
    this$NO_COMMAND <- "No Command"
    this$NO_DISPLAYABLE <- "No Displayable"
    this$COMMAND_ACTION <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "GameMidlet::"), "jm_append_1", JR.get(this$midletStrings, "COMMAND_ACTION")))
    this$PAUSE_APP_BACKGROUND <- "pauseAppBackground"
    this$UN_PAUSE_APP_BACKGROUND <- "unPauseAppBackground"
    this$aboutCommandProcessor <- AboutCommandProcessor.jm_getInstance_0()
    this$webCommandProcessor <- WebCommandProcessor.jm_getInstance_0()
    this$gameMidletStateFactory <- GameMidletStateFactory.jm_getInstance_0()
    this$gameStartTimeHelper <- TimeDelayHelper.jnew_1(240)
    this$fullScreenUtil <- FullScreenUtil.jm_getInstance_0()
    invisible(NULL)
    this$allbinaryGameCanvasRunnableInterface <- NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE()
    this$thread <- NullThread.jstatic_NULL_THREAD()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$startedBefore <- FALSE
    invisible(NULL)
}

GameMidlet.jinit_1 <- function(this, clientInformationFactory) {
        ProgressMidlet.jinit_1(this, clientInformationFactory)
        GameMidlet.jfields(this)
        JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_initWithRange_2", 0x291, 6)
        this$loadGameForm <- CommandForm.jm_getNullCommandForm_0()
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_init_1", this)
        JR.send(GameFeatureEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", ChangedGameFeatureListener.jm_getInstance_0())
        JR.send(GamePersistanceSingleton.jm_getInstance_0(), "jm_clear_0")
        this$debugInterface <- DebugFactory.jm_getInstance_0()
        JR.send(this, "jm_init_0")
    invisible(this)
}
GameMidlet.jnew_1 <- function(jp1) { this <- JR.newObject(GameMidlet.jclass); GameMidlet.jinit_1(this, jp1); this }

GameMidlet.jvm_init_0 <- function(this) {
}
JR.defineMethod(GameMidlet.jclass, "jm_init_0", GameMidlet.jvm_init_0)

GameMidlet.jvm_setDemo_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(GameMidlet.jclass, "jm_setDemo_0", GameMidlet.jvm_setDemo_0)

GameMidlet.jvm_createGame_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(GameMidlet.jclass, "jm_createGame_0", GameMidlet.jvm_createGame_0)

GameMidlet.jvm_mediaShutdown_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(GameMidlet.jclass, "jm_mediaShutdown_0", GameMidlet.jvm_mediaShutdown_0)

GameMidlet.jvm_stopAll_0 <- function(this) {
}
JR.defineMethod(GameMidlet.jclass, "jm_stopAll_0", GameMidlet.jvm_stopAll_0)

GameMidlet.jvm_pauseApp_0 <- function(this) {
        JR.send(this, "jm_pauseAppBackground_1", TRUE)
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(JR.send(gameAdState, "jm_getAdvertisements_0"), "jm_stopAll_0")
}
JR.defineMethod(GameMidlet.jclass, "jm_pauseApp_0", GameMidlet.jvm_pauseApp_0)

GameMidlet.jvm_pauseAppBackground_1 <- function(this, background) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$PAUSE_APP_BACKGROUND)
        if (!JR.same(this$allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())) {
            JR.send(this$allbinaryGameCanvasRunnableInterface, "jm_pause_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "<<<<<< Null", this, this$PAUSE_APP_BACKGROUND)
        }
        JR.send(AllBinarySensorManager.jm_getInstance_0(), "jm_shutdown_0")
}
JR.defineMethod(GameMidlet.jclass, "jm_pauseAppBackground_1", GameMidlet.jvm_pauseAppBackground_1)

GameMidlet.jvm_unPauseApp_0 <- function(this) {
        JR.send(this, "jm_unPauseAppBackground_1", TRUE)
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(JR.send(gameAdState, "jm_getAdvertisements_0"), "jm_startAll_0")
}
JR.defineMethod(GameMidlet.jclass, "jm_unPauseApp_0", GameMidlet.jvm_unPauseApp_0)

GameMidlet.jvm_unPauseAppBackground_1 <- function(this, background) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$UN_PAUSE_APP_BACKGROUND)
        JR.send(AllBinarySensorManager.jm_getInstance_0(), "jm_init_0")
        gameCanvasRunnableInterface <- this$allbinaryGameCanvasRunnableInterface
        if (!JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())) {
            JR.send(gameCanvasRunnableInterface, "jm_unPause_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "<<<<<< Null", this, this$UN_PAUSE_APP_BACKGROUND)
        }
}
JR.defineMethod(GameMidlet.jclass, "jm_unPauseAppBackground_1", GameMidlet.jvm_unPauseAppBackground_1)

GameMidlet.jvm_destroyAppInRunnable_2 <- function(this, unconditional, isProgress) {
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        if (isProgress) {
            JR.send(progressCanvas, "jm_start_0")
            JR.send(this, "jm_commandAction_2", JR.get(this$myCommandsFactory, "SET_DISPLAYABLE"), progressCanvas)
        }
        JR.send(this, "jm_destroyApp_1", unconditional)
        if (isProgress) {
            JR.send(progressCanvas, "jm_end_0")
        }
}
JR.defineMethod(GameMidlet.jclass, "jm_destroyAppInRunnable_2", GameMidlet.jvm_destroyAppInRunnable_2)

GameMidlet.jvm_destroyApp_1 <- function(this, unconditional) {
        METHOD_NAME <- "GameMidlet::destroyApp"
        jcaught1 <- tryCatch({
            PreLogUtil.jm_put_3(JR.toString(GameStatisticsFactory.jm_getInstance_0()), this, METHOD_NAME)
            gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
            JR.send(JR.send(gameAdState, "jm_getAdvertisements_0"), "jm_stopAll_0")
            if (!JR.send(this, "jm_isDestroyed_0")) {
                JR.send(this, "jm_stopGameCanvasRunnableInterface_0")
                JR.send(this, "jm_setGameCanvasRunnableInterface_1", NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())
                JR.send(this, "jm_mediaShutdown_0")
            } else {
                JR.send(this$logUtil, "jm_putF_3", "Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, METHOD_NAME)
            }
            JR.sendSuper(GameMidlet.jclass, this, "jm_destroyApp_1", TRUE)
            PreLogUtil.jm_put_3(JR.get(this$commonStrings, "END"), this, METHOD_NAME)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, METHOD_NAME, e)
            } else JR.throw(jcaught1)
        }
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, METHOD_NAME)
}
JR.defineMethod(GameMidlet.jclass, "jm_destroyApp_1", GameMidlet.jvm_destroyApp_1)

GameMidlet.jvm_startApp_0 <- function(this) {
        jcaught1 <- tryCatch({
            gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
            JR.send(JR.send(gameAdState, "jm_getAdvertisements_0"), "jm_startAll_0")
            START_APP <- "startApp"
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, START_APP)
            gameCanvasRunnableInterface <- this$allbinaryGameCanvasRunnableInterface
            if (JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())) {
                JR.send(this$gameMidletStateFactory, "jm_setCurrentGameState_1", JR.get(this$gameStateFactory, "NO_GAME_STATE"))
                JR.send(this, "jm_setDemo_0")
            } else {
                JR.send(this$logUtil, "jm_putF_3", "GameCanvasRunnableInterface is available", this, START_APP)
                if (JR.same(gameCanvasRunnableInterface, JR.send(this, "jm_getCurrentDisplayable_0"))) {
                    JR.send(this, "jm_unPauseAppBackground_1", FALSE)
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "GameCanvasRunnableInterface is not current displayable", this, START_APP)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "startApp", e)
            JR.send(this, "jm_destroyApp_1", FALSE)
            JR.send(this, "jm_notifyDestroyed_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameMidlet.jclass, "jm_startApp_0", GameMidlet.jvm_startApp_0)

GameMidlet.jvm_commandAction_2 <- function(this, command, displayable) {
        jcaught1 <- tryCatch({
            displayableAsString <- this$NO_DISPLAYABLE
            if (!is.null(displayable)) {
                displayableAsString <- JR.toString(displayable)
            }
            label <- this$NO_COMMAND
            if (!is.null(command)) {
                label <- JR.send(command, "jm_getLabel_0")
            }
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$COMMAND_NAME), "jm_append_1", label), "jm_append_1", this$DISPLAYABLE), "jm_append_1", displayableAsString)), this, this$COMMAND_ACTION)
            gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
            allbinaryGameCanvasRunnableInterface <- this$allbinaryGameCanvasRunnableInterface
            gameCanvasRunnableInterface <- allbinaryGameCanvasRunnableInterface
            if (JR.same(command, JR.get(gameCommandsFactory, "SHOW_GAME_CANVAS"))) {
                if (!JR.same(JR.send(JR.send(this, "jm_getDisplay_0"), "jm_getCurrent_0"), gameCanvasRunnableInterface) && !JR.same(JR.send(allbinaryGameCanvasRunnableInterface, "jm_getType_0"), JR.send(NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE(), "jm_getType_0"))) {
                    JR.send(this, "jm_setDisplay_1", gameCanvasRunnableInterface)
                }
                JR.send(this, "jm_unPauseAppBackground_1", FALSE)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"))) {
                menuListener <- displayable
                JR.send(menuListener, "jm_close_0")
                JR.send(this, "jm_setDisplay_1", gameCanvasRunnableInterface)
                JR.send(this, "jm_unPauseAppBackground_1", FALSE)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "EXIT_COMMAND"))) {
                if (JR.send(JR.send(GameMidletEventHandler.jm_getInstance_0(), "jm_getEventListenerInterfaceListP_0"), "jm_size_0") == 0) {
                    JR.send(this, "jm_exitProgress_1", TRUE)
                }
                JR.send(GameMidletEventHandler.jm_getInstance_0(), "jm_fireEvent_1", DemoGameMidletEvent.jnew_2(this, JR.get(DemoGameMidletStateFactory.jm_getInstance_0(), "NONE")))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "EXIT_WITHOUT_PROGRESS_COMMAND"))) {
                JR.send(this, "jm_exitProgress_1", FALSE)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "START_COMMAND")) || JR.same(command, JR.get(gameCommandsFactory, "RESTART_COMMAND")) || JR.same(command, JR.get(gameCommandsFactory, "CONTINUE_COMMAND"))) {
                if (!JR.same(JR.send(this$gameMidletStateFactory, "jm_getCurrentGameState_0"), JR.get(this$gameStateFactory, "PLAYING_GAME_STATE")) || JR.same(command, JR.get(gameCommandsFactory, "RESTART_COMMAND"))) {
                    if (JR.send(this$gameStartTimeHelper, "jm_isTimeTNT_0")) {
                        if (JR.same(command, JR.get(gameCommandsFactory, "START_COMMAND")) && JR.send(this, "jm_isDemoLoading_0")) {
                            JR.send(this$logUtil, "jm_putF_3", "Trying to Start Game Before Loading Complete", this, JR.get(this$midletStrings, "COMMAND_ACTION"))
                        } else {
                            this$startedBefore <- TRUE
                            JR.send(this, "jm_createGame_0")
                            JR.send(this$gameMidletStateFactory, "jm_setCurrentGameState_1", JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))
                        }
                    } else {
                        JR.send(this$logUtil, "jm_putF_3", "Starting Game Too Often", this, JR.get(this$midletStrings, "COMMAND_ACTION"))
                    }
                } else {
                    JR.send(this$logUtil, "jm_putF_3", "Already in playing state", this, this$COMMAND_ACTION)
                }
            } else if (JR.same(command, JR.get(gameCommandsFactory, "BUY_COMMAND"))) {
                inApplicationPurchaseFactory <- InApplicationPurchaseFactory.jm_getInstance_0()
                list <- JR.send(LockableFeatureFactory.jm_getInstance_0(), "jm_getList_0")
                lockableFeature <- JR.send(list, "jm_get_1", 0)
                if (JR.send(list, "jm_size_0") > 0 && !JR.send(inApplicationPurchaseFactory, "jm_isPurchased_1", lockableFeature)) {
                    JR.send(inApplicationPurchaseFactory, "jm_purchase_1", lockableFeature)
                } else {
                    JR.send(TextNotificationUtil.jm_getInstance_0(), "jm_fireSuccess_1", "Already Purchased")
                }
            } else if (JR.same(command, JR.get(gameCommandsFactory, "QUIT_COMMAND"))) {
                if (JR.send(this$gameStartTimeHelper, "jm_isTimeTNT_0")) {
                    if (JR.instanceOf(displayable, HighScoreTextBox.jclass)) {
                        menuListener <- displayable
                        JR.send(menuListener, "jm_close_0")
                    }
                    JR.send(this, "jm_stopGameCanvasRunnableInterface_0")
                    JR.send(this$gameMidletStateFactory, "jm_setCurrentGameState_1", JR.get(this$gameStateFactory, "NO_GAME_STATE"))
                    JR.send(this, "jm_setDemo_0")
                }
            } else if (JR.same(command, JR.get(this$myCommandsFactory, "RESUME_COMMAND"))) {
                JR.send(this, "jm_unPauseAppBackground_1", FALSE)
            } else if (JR.same(command, JR.get(this$myCommandsFactory, "PAUSE_COMMAND"))) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
            } else if (JR.same(command, JR.get(this$myCommandsFactory, "SET_DISPLAYABLE"))) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                JR.send(this, "jm_setDisplay_1", displayable)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"))) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                menuListener <- displayable
                JR.send(menuListener, "jm_open_0")
                JR.send(this, "jm_setDisplay_1", displayable)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "START_TRACE"))) {
                JR.send(this$debugInterface, "jm_start_0")
                gameCanvas <- allbinaryGameCanvasRunnableInterface
                JR.send(gameCanvas, "jm_addCommand_1", JR.get(gameCommandsFactory, "STOP_TRACE"))
                JR.send(gameCanvas, "jm_removeCommand_1", JR.get(gameCommandsFactory, "START_TRACE"))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "STOP_TRACE"))) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                JR.send(this$debugInterface, "jm_stop_0")
                JR.send(this, "jm_unPauseAppBackground_1", FALSE)
                gameCanvas <- allbinaryGameCanvasRunnableInterface
                JR.send(gameCanvas, "jm_addCommand_1", JR.get(gameCommandsFactory, "START_TRACE"))
                JR.send(gameCanvas, "jm_removeCommand_1", JR.get(gameCommandsFactory, "STOP_TRACE"))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "DEFAULT_OPTIONS"))) {
                tempDisplayable <- displayable
                if (JR.instanceOf(tempDisplayable, GameOptionsForm.jclass)) {
                    JR.send(GameFeatureFormUtil.jm_getInstance_0(), "jm_setDefault_1", tempDisplayable)
                }
            } else if (JR.same(command, GameInputMappingInstructionsCanvas.jstatic_DISPLAY())) {
                tempDisplayable <- displayable
                if (JR.instanceOf(tempDisplayable, GameInputMappingCanvas.jclass)) {
                    gameInputMappingCanvas <- tempDisplayable
                    JR.send(gameInputMappingCanvas, "jm_update_0")
                }
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_getInputMappingInstructionsCanvas_0"))
            } else if (JR.send(HighScoreCommandsFactory.jm_getInstance_0(), "jm_isHighScoreCommand_1", command)) {
                tempDisplayable <- displayable
                if (JR.instanceOf(tempDisplayable, HighScoresCanvas.jclass)) {
                    highScoresCanvas <- tempDisplayable
                    JR.send(highScoresCanvas, "jm_updateCommand_1", command)
                }
            } else if (JR.same(command, JR.get(HighScoreCommands.jm_getInstance_0(), "DISPLAY"))) {
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_createHighScoresCanvas_0"))
            } else if (JR.same(command, GameInputMappingInstructionsCanvas.jstatic_CLOSE())) {
                menuListener <- displayable
                JR.send(menuListener, "jm_close_0")
                JR.send(this, "jm_commandAction_2", GameInputMappingCanvas.jstatic_DISPLAY(), NullCanvas.jstatic_NULL_CANVAS())
            } else if (JR.same(command, GameInputMappingCanvas.jstatic_DISPLAY())) {
                if (J2MEUtil.jm_isHTML_0()) {
                    JR.send(this, "jm_pauseAppBackground_1", FALSE)
                }
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_getInputMappingCanvas_0"))
            } else if (JR.same(command, GameInputMappingCanvas.jstatic_DEFAULT())) {
                tempDisplayable <- displayable
                if (JR.instanceOf(tempDisplayable, GameInputMappingCanvas.jclass)) {
                    gameInputMappingCanvas <- tempDisplayable
                    JR.send(gameInputMappingCanvas, "jm_setDefault_0")
                }
            } else if (JR.same(command, InGameOptionsForm.jstatic_DISPLAY())) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
                JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "In Game Options")
                layerManager <- JR.send(this, "jm_createGameLayerManager_0")
                inGameOptionsFormFactory <- InGameOptionsFormFactory.jm_getInstance_0()
                JR.send(inGameOptionsFormFactory, "jm_init_5", this, InGameFeatures.jnew_0(), "Options In Game", JR.send(layerManager, "jm_getBackgroundBasicColor_0"), JR.send(layerManager, "jm_getForegroundBasicColor_0"))
                inGameOptionsForm <- JR.send(inGameOptionsFormFactory, "jm_get_0")
                JR.send(inGameOptionsForm, "jm_setItemStateListener_1", allbinaryGameCanvasRunnableInterface)
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), inGameOptionsForm)
            } else if (JR.same(command, InGameOptionsForm.jstatic_DEFAULT())) {
                inGameOptionsForm <- JR.send(InGameOptionsFormFactory.jm_getInstance_0(), "jm_get_0")
                JR.send(GameFeatureFormUtil.jm_getInstance_0(), "jm_setDefault_1", inGameOptionsForm)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "DISPLAY_OPTIONS"))) {
                AllBinaryMediaManager.jm_setMuted_1(TRUE)
                JR.send(this, "jm_stopAll_0")
                mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
                this$isFullScreen <- JR.send(this$features, "jm_isFeature_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))
                JR.send(ResizableListenerHandler.jm_getInstance_0(), "jm_fireEvent_1", TRUE)
                JR.send(this, "jm_setResized_1", FALSE)
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_getGameOptionsForm_0"))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "CLOSE_OPTIONS"))) {
                JR.send(ResizableListenerHandler.jm_getInstance_0(), "jm_fireEvent_1", FALSE)
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"), displayable)
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Close isFullScreen/change: ")
                JR.send(stringBuffer, "jm_appendboolean_1", this$isFullScreen)
                JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this$fullScreenUtil, "jm_isScreenChange_1", this$isFullScreen))
                JR.send(stringBuffer, "jm_append_1", " isResized: ")
                JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isResized_0"))
                PreLogUtil.jm_put_3(JR.toString(stringBuffer), this, this$COMMAND_ACTION)
                if (JR.send(this, "jm_isResized_0") || JR.send(this$fullScreenUtil, "jm_isScreenChange_1", this$isFullScreen)) {
                    JR.send(this, "jm_updateFullScreen_0")
                }
                AllBinaryMediaManager.jm_setMuted_1(FALSE)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "DISPLAY_LOAD_FORM"))) {
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                keyValuePersistance <- GamePersistanceSingleton.jm_getInstance_0()
                JR.send(keyValuePersistance, "jm_clear_0")
                JR.send(keyValuePersistance, "jm_loadAll_1", this$abeClientInformation)
                if (JR.same(JR.send(this, "jm_getLoadGameForm_0"), CommandForm.jm_getNullCommandForm_0())) {
                    layerManager <- JR.send(this, "jm_createGameLayerManager_0")
                    JR.send(this, "jm_setLoadGameForm_1", LoadGameForm.jnew_4(this, "Load Game", JR.send(layerManager, "jm_getBackgroundBasicColor_0"), JR.send(layerManager, "jm_getForegroundBasicColor_0")))
                } else {
                    JR.send(JR.send(this, "jm_getLoadGameForm_0"), "jm_update_0")
                }
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_getLoadGameForm_0"))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "LOAD_FILE"))) {
                loadGameForm <- JR.send(this, "jm_getLoadGameForm_0")
                index <- JR.send(loadGameForm, "jm_getSelectedId_0")
                if (index != JR.i32(-1)) {
                    keyValuePersistance <- GamePersistanceSingleton.jm_getInstance_0()
                    JR.send(this, "jm_setStartStateHashtable_1", JR.send(keyValuePersistance, "jm_get_1", index))
                    menuListener <- JR.send(this, "jm_getLoadGameForm_0")
                    JR.send(menuListener, "jm_close_0")
                    PreLogUtil.jm_put_3(JR.toString(BasicMotionGesturesHandler.jm_getInstance_0()), this, this$COMMAND_ACTION)
                    JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "START_COMMAND"), NullCanvas.jstatic_NULL_CANVAS())
                    PreLogUtil.jm_put_3(JR.toString(BasicMotionGesturesHandler.jm_getInstance_0()), this, this$COMMAND_ACTION)
                }
            } else if (JR.same(command, JR.get(gameCommandsFactory, "DELETE_FILE"))) {
                loadGameForm <- JR.send(this, "jm_getLoadGameForm_0")
                index <- JR.send(loadGameForm, "jm_getSelectedText_0")
                if (index != JR.i32(-1)) {
                    keyValuePersistance <- GamePersistanceSingleton.jm_getInstance_0()
                    JR.send(keyValuePersistance, "jm_delete_2", this$abeClientInformation, index)
                    JR.send(keyValuePersistance, "jm_clear_0")
                    JR.send(keyValuePersistance, "jm_loadAllSize_2", this$abeClientInformation, 1)
                    JR.send(JR.send(this, "jm_getLoadGameForm_0"), "jm_update_0")
                }
            } else if (JR.same(command, JR.get(gameCommandsFactory, "SAVE"))) {
                keyValuePersistance <- GamePersistanceSingleton.jm_getInstance_0()
                JR.send(this, "jm_pauseAppBackground_1", FALSE)
                JR.send(keyValuePersistance, "jm_save_2", this$abeClientInformation, JR.send(this, "jm_getCurrentStateHashtable_0"))
                JR.send(this, "jm_unPauseAppBackground_1", FALSE)
            } else if (JR.same(command, HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND())) {
                JR.send(this$logUtil, "jm_putF_3", "Submitted Score", this, this$COMMAND_ACTION)
                if (JR.instanceOf(displayable, HighScoreTextBox.jclass)) {
                    highScoreTextBox <- displayable
                    JR.set(highScoreTextBox, "submitted", TRUE)
                }
                JR.send(allbinaryGameCanvasRunnableInterface, "jm_setHighScoreSubmitted_1", TRUE)
                JR.send(this, "jm_commandAction_2", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"), displayable)
            } else if (JR.same(command, JR.get(gameCommandsFactory, "DISPLAY_ABOUT"))) {
                JR.send(this$aboutCommandProcessor, "jm_process_3", this, JR.get(gameCommandsFactory, "SET_MENU_DISPLAYABLE"), JR.send(this, "jm_getAboutCanvas_0"))
            } else if (JR.same(command, JR.get(gameCommandsFactory, "OPEN_WEB_URL"))) {
                JR.send(this$webCommandProcessor, "jm_process_3", this, JR.get(gameCommandsFactory, "OPEN_WEB_URL"), NullCanvas.jstatic_NULL_CANVAS())
            } else if (JR.same(command, JR.get(gameCommandsFactory, "TOGGLE_KEYBOARD"))) {
                virtualKeyboardEventHandler <- VirtualKeyboardEventHandler.jm_getInstance_0()
                JR.send(virtualKeyboardEventHandler, "jm_fireEvent_1", JR.get(virtualKeyboardEventHandler, "SHOW_EVENT"))
            } else if (JR.send(this$tsUtil, "jm_compareTo_2", JR.send(command, "jm_getLabel_0"), JR.send(JR.get(gameCommandsFactory, "TOGGLE_FULLSCREEN"), "jm_getLabel_0")) == 0) {
                mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
                isFullScreen <- JR.send(this$features, "jm_isFeature_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))
                if (isFullScreen) {
                    JR.send(this$features, "jm_removeDefault_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))
                } else {
                    JR.send(this$features, "jm_addDefault_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))
                }
                JR.send(this, "jm_updateFullScreen_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL")), "jm_append_1", JR.send(command, "jm_getLabel_0"))), this, JR.get(this$midletStrings, "COMMAND_ACTION"), e)
            if (!JR.same(command, JR.get(GameCommandsFactory.jm_getInstance_0(), "EXIT_COMMAND"))) {
                JR.send(this, "jm_exitProgress_1", FALSE)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameMidlet.jclass, "jm_commandAction_2", GameMidlet.jvm_commandAction_2)

GameMidlet.jvm_updateFullScreen_0 <- function(this) {
        mainFeatureFactory <- MainFeatureFactory.jm_getInstance_0()
        isFullScreen <- JR.send(this$features, "jm_isFeature_1", JR.get(mainFeatureFactory, "FULL_SCREEN"))
        displayable <- JR.send(JR.send(this, "jm_getDisplay_0"), "jm_getCurrent_0")
        if (JR.instanceOf(displayable, Canvas.jclass)) {
            canvas <- displayable
            JR.send(canvas, "jm_setFullScreenMode_1", isFullScreen)
        }
}
JR.defineMethod(GameMidlet.jclass, "jm_updateFullScreen_0", GameMidlet.jvm_updateFullScreen_0)

GameMidlet.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GameMidlet.jclass, "jm_onEvent_1", GameMidlet.jvm_onEvent_1)

GameMidlet.jvm_getInputMappingInstructionsCanvas_0 <- function(this) {
        return(GameInputMappingInstructionsCanvas.jnew_2(this, JR.send(this, "jm_createGameLayerManager_0")))
}
JR.defineMethod(GameMidlet.jclass, "jm_getInputMappingInstructionsCanvas_0", GameMidlet.jvm_getInputMappingInstructionsCanvas_0)

GameMidlet.jvm_getInputMappingCanvas_0 <- function(this) {
        return(GameInputMappingCanvas.jnew_4(this$abeClientInformation, this, JR.send(this, "jm_createGameLayerManager_0"), JR.send(this, "jm_getHelpPaintable_0")))
}
JR.defineMethod(GameMidlet.jclass, "jm_getInputMappingCanvas_0", GameMidlet.jvm_getInputMappingCanvas_0)

GameMidlet.jvm_getAboutCanvas_0 <- function(this) {
        return(BasicPaintablesCanvas.jnew_4(this, JR.get(CanvasStrings.jm_getInstance_0(), "ABOUT"), JR.send(this, "jm_createGameLayerManager_0"), JR.get(AboutPaintableFactory.jm_getInstance_0(), "paintableArray")))
}
JR.defineMethod(GameMidlet.jclass, "jm_getAboutCanvas_0", GameMidlet.jvm_getAboutCanvas_0)

GameMidlet.jvm_getHelpPaintable_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(GameMidlet.jclass, "jm_getHelpPaintable_0", GameMidlet.jvm_getHelpPaintable_0)

GameMidlet.jvm_createHighScoresCanvas_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(GameMidlet.jclass, "jm_createHighScoresCanvas_0", GameMidlet.jvm_createHighScoresCanvas_0)

GameMidlet.jvm_startGameCanvasRunnableInterface_0 <- function(this) {
        threadFactoryUtil <- ThreadFactoryUtil.jm_getInstance_0()
        this$thread <- JR.send(threadFactoryUtil, "jm_getInstanceGameCanvasRunnable_1", this$allbinaryGameCanvasRunnableInterface)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Thread Priority: "), "jm_appendint_1", JR.send(this$thread, "jm_getPriority_0"))), this, "startGameCanvasRunnableInterface")
        JR.send(this$allbinaryGameCanvasRunnableInterface, "jm_setThread_1", this$thread)
        JR.send(threadFactoryUtil, "jm_start_1", this$thread)
}
JR.defineMethod(GameMidlet.jclass, "jm_startGameCanvasRunnableInterface_0", GameMidlet.jvm_startGameCanvasRunnableInterface_0)

GameMidlet.jvm_stopGameCanvasRunnableInterface_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$gameStrings, "STOP_GAME_CANVAS_RUNNABLE_INTERFACE"))
        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_removeAllListeners_0")
        JR.send(ColorChangeEventHandler.jm_getInstance_0(), "jm_removeAllListeners_0")
        GameEventHandlerUtil.jm_removeAllListeners_0()
        gameCanvasRunnableInterface <- this$allbinaryGameCanvasRunnableInterface
        if (!JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Set Running False: "), "jm_append_1", JR.toString(gameCanvasRunnableInterface))), this, JR.get(this$gameStrings, "STOP_GAME_CANVAS_RUNNABLE_INTERFACE"))
            JR.send(gameCanvasRunnableInterface, "jm_setRunning_1", FALSE)
        } else {
            JR.send(this$logUtil, "jm_putF_3", "StopGame - Could Not Stop", this, JR.get(this$gameStrings, "STOP_GAME_CANVAS_RUNNABLE_INTERFACE"))
        }
        JR.send(ThreadUtil.jm_getInstance_0(), "jm_join_1", this$thread)
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        if (JR.send(this$features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ALL"))) {
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Stopped Game Runnable")
        } else {
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Stopped Main Runnable")
        }
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, JR.get(this$gameStrings, "STOP_GAME_CANVAS_RUNNABLE_INTERFACE"))
}
JR.defineMethod(GameMidlet.jclass, "jm_stopGameCanvasRunnableInterface_0", GameMidlet.jvm_stopGameCanvasRunnableInterface_0)

GameMidlet.jvm_getGameCanvasRunnableInterface_0 <- function(this) {
        return(this$allbinaryGameCanvasRunnableInterface)
}
JR.defineMethod(GameMidlet.jclass, "jm_getGameCanvasRunnableInterface_0", GameMidlet.jvm_getGameCanvasRunnableInterface_0)

GameMidlet.jvm_setGameCanvasRunnableInterface_1 <- function(this, gameCanvasRunnableInterface) {
        this$allbinaryGameCanvasRunnableInterface <- gameCanvasRunnableInterface
}
JR.defineMethod(GameMidlet.jclass, "jm_setGameCanvasRunnableInterface_1", GameMidlet.jvm_setGameCanvasRunnableInterface_1)

GameMidlet.jvm_createGameLayerManager_0 <- function(this) {
        gameInfo <- GameInfo.jnew_5(JR.get(GameTypeFactory.jm_getInstance_0(), "SINGLE_PLAYER"), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance_0(), "PLAYER_TYPE_ONE"), 1, 1)
        return(AllBinaryGameLayerManager.jnew_3(JR.get(this$basicColorFactory, "BLACK"), JR.get(this$basicColorFactory, "WHITE"), gameInfo))
}
JR.defineMethod(GameMidlet.jclass, "jm_createGameLayerManager_0", GameMidlet.jvm_createGameLayerManager_0)

GameMidlet.jvm_getGameOptionsForm_0 <- function(this) {
        layerManager <- JR.send(this, "jm_createGameLayerManager_0")
        return(JR.send(GameOptionsFormFactory.jm_getInstance_0(), "jm_init_4", this, "Game Options", JR.send(layerManager, "jm_getBackgroundBasicColor_0"), JR.send(layerManager, "jm_getForegroundBasicColor_0")))
}
JR.defineMethod(GameMidlet.jclass, "jm_getGameOptionsForm_0", GameMidlet.jvm_getGameOptionsForm_0)

GameMidlet.jvm_save_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "SAVE"))
        hashtable <- JR.send(this, "jm_getCurrentStateHashtable_0")
        JR.send(GamePersistanceSingleton.jm_getInstance_0(), "jm_save_2", this$abeClientInformation, hashtable)
}
JR.defineMethod(GameMidlet.jclass, "jm_save_0", GameMidlet.jvm_save_0)

GameMidlet.jvm_getCurrentStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getCurrentStateHashtable")
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        if (!JR.same(this$allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE())) {
            currentHashtable <- JR.send(this$allbinaryGameCanvasRunnableInterface, "jm_getCurrentStateHashtable_0")
            enumeration <- JR.send(currentHashtable, "jm_keys_0")
            key <- NULL
            while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
                key <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
                JR.send(hashtable, "jm_put_2", key, JR.send(currentHashtable, "jm_get_1", key))
            }
        }
        return(hashtable)
}
JR.defineMethod(GameMidlet.jclass, "jm_getCurrentStateHashtable_0", GameMidlet.jvm_getCurrentStateHashtable_0)

GameMidlet.jvm_setLoadGameForm_1 <- function(this, loadGameForm) {
        this$loadGameForm <- loadGameForm
}
JR.defineMethod(GameMidlet.jclass, "jm_setLoadGameForm_1", GameMidlet.jvm_setLoadGameForm_1)

GameMidlet.jvm_getLoadGameForm_0 <- function(this) {
        return(this$loadGameForm)
}
JR.defineMethod(GameMidlet.jclass, "jm_getLoadGameForm_0", GameMidlet.jvm_getLoadGameForm_0)

GameMidlet.jvm_setResized_1 <- function(this, resized) {
        this$resized <- resized
}
JR.defineMethod(GameMidlet.jclass, "jm_setResized_1", GameMidlet.jvm_setResized_1)

GameMidlet.jvm_isResized_0 <- function(this) {
        return(this$resized)
}
JR.defineMethod(GameMidlet.jclass, "jm_isResized_0", GameMidlet.jvm_isResized_0)

GameMidlet.jvm_isDemoLoading_0 <- function(this) {
        if (this$startedBefore) {
            return(FALSE)
        }
        displayable <- JR.send(JR.send(this, "jm_getDisplay_0"), "jm_getCurrent_0")
        if (JR.instanceOf(displayable, DemoCanvas.jclass)) {
            demoCanvas <- displayable
            if (JR.send(demoCanvas, "jm_isDemoLoading_0")) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(GameMidlet.jclass, "jm_isDemoLoading_0", GameMidlet.jvm_isDemoLoading_0)



