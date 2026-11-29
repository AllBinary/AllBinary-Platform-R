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

StartCanvas.jclass <- JR.newClass("StartCanvas", function() RunnableCanvas.jclass, function() list(GameCanvasRunnableInterface.jclass, MenuListener.jclass, DisplayChangeEventListener.jclass),
    list(basicColorFactory = NULL, features = NULL, openGLFeatureFactory = NULL, myCommandsFactory = NULL, gameAdStateFactory = NULL, gameStateFactory = NULL, gameInputStrings = NULL, formUtil = NULL, basicGameDemoPaintable = NULL, specialAnimationInterface = NULL, paintedSpecialAnimationInterface = NULL, fullScreenUtil = NULL, highScoresHelper = NULL, realHighScoresPaintable = NULL, highScoresPaintable = NULL, state = 0, timeDelayHelper = NULL, highScoresFactoryInterface = NULL, menuInputProcessor = NULL, menuForm = NULL, gameInitializationInterfaceFactoryInterface = NULL, initialized = FALSE, defaultPaintableInterface = NULL, paintableInterface = NULL, overlayPaintable = NULL, tempWait = 0, inputToGameKeyMapping = NULL, gameRunnable = NULL, progressPaintable = NULL, isSingleKeyRepeatableProcessing = FALSE, NONE = NULL, gameKeyEventFactory = NULL, SET_STATE = NULL, baseGameStatistics = NULL), FALSE)
StartCanvas.jcell_id <- 0
StartCanvas.jcell_BOT_GAME_STATS <- NULL
StartCanvas.jclinitDone <- FALSE
StartCanvas.jclinit <- function() {
    if (!StartCanvas.jclinitDone) {
        StartCanvas.jclinitDone <<- TRUE
        StartCanvas.jcell_id <<- 0
        StartCanvas.jcell_BOT_GAME_STATS <<- "Bot Game Statistics: "
    }
    invisible(NULL)
}
StartCanvas.jstatic_id <- function() { StartCanvas.jclinit(); StartCanvas.jcell_id }
StartCanvas.jsetstatic_id <- function(jvalue) { StartCanvas.jclinit(); StartCanvas.jcell_id <<- jvalue; invisible(jvalue) }
StartCanvas.jstatic_BOT_GAME_STATS <- function() { StartCanvas.jclinit(); StartCanvas.jcell_BOT_GAME_STATS }
StartCanvas.jsetstatic_BOT_GAME_STATS <- function(jvalue) { StartCanvas.jclinit(); StartCanvas.jcell_BOT_GAME_STATS <<- jvalue; invisible(jvalue) }

StartCanvas.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
    this$myCommandsFactory <- MyCommandsFactory.jm_getInstance_0()
    this$gameAdStateFactory <- GameAdStateFactory.jm_getInstance_0()
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    this$formUtil <- FormUtil.jm_getInstance_0()
    this$basicGameDemoPaintable <- StatePaintableFactory.jm_getInstance_0()
    this$specialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
    this$paintedSpecialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
    this$fullScreenUtil <- FullScreenUtil.jm_getInstance_0()
    this$highScoresHelper <- HighScoresHelper.jnew_0()
    this$realHighScoresPaintable <- HighScoresPaintable.jnew_0()
    this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
    this$state <- 0
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(6000)
    invisible(NULL)
    this$menuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$menuForm <- ScrollSelectionForm.jm_getNullScrollSelectionForm_0()
    invisible(NULL)
    invisible(NULL)
    this$defaultPaintableInterface <- NullPaintable.jm_getInstance_0()
    this$paintableInterface <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
    this$tempWait <- JR.get(NullWaitGameRunnable.jm_getInstance_0(), "WAIT")
    this$inputToGameKeyMapping <- JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0")
    this$gameRunnable <- NullWaitGameRunnable.jm_getInstance_0()
    this$progressPaintable <- ProgressCanvasFactory.jm_getLazyInstance_0()
    this$isSingleKeyRepeatableProcessing <- JR.send(this$features, "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS"))
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$SET_STATE <- "setState"
    this$baseGameStatistics <- GameStatisticsFactory.jm_getInstance_0()
    invisible(NULL)
}

StartCanvas.jinit_7 <- function(this, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) {
        RunnableCanvas.jinit_3(this, commandListener, JR.get(CurrentDisplayableFactory.jm_getInstance_0(), "DEFAULT_CHILD_NAME_LIST"), TRUE)
        StartCanvas.jfields(this)
        JR.send(this, "jm_setWait_1", JR.get(NullWaitGameRunnable.jm_getInstance_0(), "WAIT"))
        this$gameInitializationInterfaceFactoryInterface <- gameInitializationInterfaceFactoryInterface
        JR.send(GameInitializationUtil.jm_getInstance_0(), "jm_initDemo_3", abeClientInformation, this, gameInitializationInterfaceFactoryInterface)
        JR.send(ResizableListenerHandler.jm_getInstance_0(), "jm_fireEvent_1", FALSE)
        this$overlayPaintable <- overlayPaintable
        this$highScoresFactoryInterface <- highScoresFactoryInterface
        JR.send(this, "jm_setDefaultPaintableInterface_1", paintable)
        JR.send(this, "jm_setPaintableInterface_1", JR.send(this, "jm_getDefaultPaintableInterface_0"))
        if (isContinue) {
            JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CONTINUE_COMMAND"))
        }
        if (JR.send(ChangedGameFeatureListener.jm_getInstance_0(), "jm_isChangedFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "SOUND"))) {
            JR.send(this, "jm_mediaInit_0")
        }
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
StartCanvas.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(StartCanvas.jclass); StartCanvas.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

StartCanvas.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(StartCanvas.jclass, "jm_onEvent_1", StartCanvas.jvm_onEvent_1)

StartCanvas.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            scrollSelectionForm <- JR.send(this, "jm_getMenuForm_0")
            if (!is.null(scrollSelectionForm)) {
                formType <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
                rectangle <- JR.send(this$formUtil, "jm_createFormRectangle_0")
                JR.send(scrollSelectionForm, "jm_init_2", rectangle, formType)
            }
            JR.send(this$overlayPaintable, "jm_init_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_onDisplayChangeEvent_1", StartCanvas.jvm_onDisplayChangeEvent_1)

StartCanvas.jvm_getCustomCommands_0 <- function(this) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        if (J2MEUtil.jm_isHTML_0()) {
            commandArray <- JR.arrayOf(list(), JR.get(gameCommandsFactory, "START_COMMAND"), JR.get(HighScoreCommands.jm_getInstance_0(), "DISPLAY"), GameInputMappingCanvas.jstatic_DISPLAY(), JR.get(gameCommandsFactory, "DISPLAY_ABOUT"))
            return(commandArray)
        } else {
            commandList <- BasicArrayListD.jnew_0()
            JR.send(commandList, "jm_add_1", JR.get(gameCommandsFactory, "START_COMMAND"))
            inApplicationPurchaseFactory <- InApplicationPurchaseFactory.jm_getInstance_0()
            if (JR.send(inApplicationPurchaseFactory, "jm_isEnabled_0")) {
                list <- JR.send(LockableFeatureFactory.jm_getInstance_0(), "jm_getList_0")
                if (JR.send(list, "jm_size_0") > 0 && !JR.send(inApplicationPurchaseFactory, "jm_isPurchased_1", JR.send(list, "jm_get_1", 0))) {
                    JR.send(commandList, "jm_add_1", JR.get(gameCommandsFactory, "BUY_COMMAND"))
                }
            }
            JR.send(commandList, "jm_add_1", JR.get(HighScoreCommands.jm_getInstance_0(), "DISPLAY"))
            jcaught1 <- tryCatch({
                isOverScan <- JR.send(JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"), "jm_isOverScan_0")
                if (SWTUtil.jstatic_isSWT()) {
                    JR.send(commandList, "jm_add_1", GameInputMappingCanvas.jstatic_DISPLAY())
                } else if (!isOverScan) {
                    JR.send(commandList, "jm_add_1", JR.get(gameCommandsFactory, "DISPLAY_OPTIONS"))
                    JR.send(commandList, "jm_add_1", JR.get(gameCommandsFactory, "DISPLAY_LOAD_FORM"))
                    JR.send(commandList, "jm_add_1", GameInputMappingCanvas.jstatic_DISPLAY())
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                invisible(NULL)
                } else JR.throw(jcaught1)
            }
            JR.send(commandList, "jm_add_1", JR.get(gameCommandsFactory, "DISPLAY_ABOUT"))
            commandArray <- JR.send(commandList, "jm_toArray_0")
            return(commandArray)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_getCustomCommands_0", StartCanvas.jvm_getCustomCommands_0)

StartCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        commandArray <- JR.send(this, "jm_getCustomCommands_0")
        size <- JR.alength(commandArray)
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_addCommand_1", JR.aget(commandArray, index))
                index <- JR.i32(index + 1)
            }
        }
        CustomGameMenuUtil.jm_add_1(this)
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(StartCanvas.jclass, "jm_initCommands_1", StartCanvas.jvm_initCommands_1)

StartCanvas.jvm_initPostPaint_0 <- function(this) {
}
JR.defineMethod(StartCanvas.jclass, "jm_initPostPaint_0", StartCanvas.jvm_initPostPaint_0)

StartCanvas.jvm_mediaInit_0 <- function(this) {
        AllBinaryMediaManager.jm_init_1(EarlySoundsFactory.jm_getInstance_0())
}
JR.defineMethod(StartCanvas.jclass, "jm_mediaInit_0", StartCanvas.jvm_mediaInit_0)

StartCanvas.jvm_itemStateChanged_1 <- function(this, item) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(StartCanvas.jclass, "jm_itemStateChanged_1", StartCanvas.jvm_itemStateChanged_1)

StartCanvas.jvm_initMenu_0 <- function(this) {
        JR.send(this, "jm_close_0")
        JR.send(this, "jm_open_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_initMenu_0", StartCanvas.jvm_initMenu_0)

StartCanvas.jvm_open_0 <- function(this) {
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_addListenerInterface_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_addListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
}
JR.defineMethod(StartCanvas.jclass, "jm_open_0", StartCanvas.jvm_open_0)

StartCanvas.jvm_close_0 <- function(this) {
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
}
JR.defineMethod(StartCanvas.jclass, "jm_close_0", StartCanvas.jvm_close_0)

StartCanvas.jvm_getSourceId_0 <- function(this) {
        return(StartCanvas.jstatic_id())
}
JR.defineMethod(StartCanvas.jclass, "jm_getSourceId_0", StartCanvas.jvm_getSourceId_0)

StartCanvas.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(StartCanvas.jclass, "jm_keyPressed_1", StartCanvas.jvm_keyPressed_1)

StartCanvas.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(StartCanvas.jclass, "jm_keyReleased_1", StartCanvas.jvm_keyReleased_1)

StartCanvas.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(StartCanvas.jclass, "jm_keyRepeated_1", StartCanvas.jvm_keyRepeated_1)

StartCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_addGameKeyEvent_2", keyCode, FALSE)
}
JR.defineMethod(StartCanvas.jclass, "jm_keyPressedByDevice_2", StartCanvas.jvm_keyPressedByDevice_2)

StartCanvas.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_removeGameKeyEvent_2", keyCode, FALSE)
}
JR.defineMethod(StartCanvas.jclass, "jm_keyReleasedByDevice_2", StartCanvas.jvm_keyReleasedByDevice_2)

StartCanvas.jvm_keyRepeatedByDevice_2 <- function(this, keyCode, deviceId) {
        if (this$isSingleKeyRepeatableProcessing) {
            JR.send(this, "jm_addGameKeyEvent_2", keyCode, TRUE)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_keyRepeatedByDevice_2", StartCanvas.jvm_keyRepeatedByDevice_2)

StartCanvas.jvm_addGameKeyEvent_2 <- function(this, keyCode, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            if (!JR.same(gameKey, this$NONE)) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
                JR.send(DownGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameKeyEvent)
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "NO_KEY")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Key Event Error", this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_addGameKeyEvent_2", StartCanvas.jvm_addGameKeyEvent_2)

StartCanvas.jvm_removeGameKeyEvent_2 <- function(this, keyCode, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            if (!JR.same(gameKey, this$NONE)) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
                JR.send(UpGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameKeyEvent)
            } else {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "NO_KEY")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "REMOVE_KEY_EVENT"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Key Event Error", this, JR.get(this$gameInputStrings, "REMOVE_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_removeGameKeyEvent_2", StartCanvas.jvm_removeGameKeyEvent_2)

StartCanvas.jvm_pause_0 <- function(this) {
        JR.send(this, "jm_close_0")
        JR.send(this, "jm_setPaused_1", TRUE)
}
JR.defineMethod(StartCanvas.jclass, "jm_pause_0", StartCanvas.jvm_pause_0)

StartCanvas.jvm_unPause_0 <- function(this) {
        JR.send(this, "jm_open_0")
        JR.send(this, "jm_setPaused_1", FALSE)
}
JR.defineMethod(StartCanvas.jclass, "jm_unPause_0", StartCanvas.jvm_unPause_0)

StartCanvas.jvm_isPausable_0 <- function(this) {
        if (JR.same(JR.send(CurrentDisplayableFactory.jm_getInstance_0(), "jm_getUsedRunnable_0"), NullWaitGameRunnable.jm_getInstance_0())) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_isPausable_0", StartCanvas.jvm_isPausable_0)

StartCanvas.jvm_isGameOver_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "NOT_IMPLEMENTED")), "jm_append_1", " since not a game")), this, "isGameOver")
        return(FALSE)
}
JR.defineMethod(StartCanvas.jclass, "jm_isGameOver_0", StartCanvas.jvm_isGameOver_0)

StartCanvas.jvm_setLoadStateHashtable_1 <- function(this, hashtable) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable")
}
JR.defineMethod(StartCanvas.jclass, "jm_setLoadStateHashtable_1", StartCanvas.jvm_setLoadStateHashtable_1)

StartCanvas.jvm_getLoadStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable")
        return(JR.get(this$stdUtil, "NULL_TABLE"))
}
JR.defineMethod(StartCanvas.jclass, "jm_getLoadStateHashtable_0", StartCanvas.jvm_getLoadStateHashtable_0)

StartCanvas.jvm_getCurrentStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to save the AI lol", this, "getCurrentStateHashtable")
        return(JR.get(this$stdUtil, "NULL_TABLE"))
}
JR.defineMethod(StartCanvas.jclass, "jm_getCurrentStateHashtable_0", StartCanvas.jvm_getCurrentStateHashtable_0)

StartCanvas.jvm_setHighScoreSubmitted_1 <- function(this, isNotUsed) {
}
JR.defineMethod(StartCanvas.jclass, "jm_setHighScoreSubmitted_1", StartCanvas.jvm_setHighScoreSubmitted_1)

StartCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$paintableInterface, "jm_paint_1", graphics)
        JR.send(this$paintedSpecialAnimationInterface, "jm_paintXY_3", graphics, 0, 0)
        JR.send(this$highScoresPaintable, "jm_paint_1", graphics)
        JR.send(JR.send(this, "jm_getBasicGameDemoPaintable_0"), "jm_paint_1", graphics)
        JR.send(this$overlayPaintable, "jm_paint_1", graphics)
        JR.send(this$progressPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(StartCanvas.jclass, "jm_paint_1", StartCanvas.jvm_paint_1)

StartCanvas.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$paintableInterface, "jm_paintThreed_1", graphics)
        JR.send(this$paintedSpecialAnimationInterface, "jm_paintThreedXYZ_4", graphics, 0, 0, 0)
}
JR.defineMethod(StartCanvas.jclass, "jm_paintThreed_1", StartCanvas.jvm_paintThreed_1)

StartCanvas.jvm_processGameOver_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Not Implemented since not a game", this, "setGameOver")
}
JR.defineMethod(StartCanvas.jclass, "jm_processGameOver_0", StartCanvas.jvm_processGameOver_0)

StartCanvas.jvm_demoStateChange_0 <- function(this) {
        newState <- JR.i32(this$state + 1)
        if (newState > 2) {
            newState <- 0
        } else if (newState == 2) {
            if (!JR.send(this$highScoresHelper, "jm_isAnyHighScores_0")) {
                newState <- 0
            } else {
                highScores <- JR.send(this$highScoresHelper, "jm_getNextHighScores_0")
                if (JR.same(highScores, NullHighScoresSingletonFactory.jm_getInstance_0())) {
                    newState <- 0
                } else {
                    JR.send(JR.send(this, "jm_getRealHighScoresPaintable_0"), "jm_setHighScores_1", highScores)
                }
            }
        }
        JR.send(this, "jm_setState_1", newState)
        JR.send(this, "jm_updateDemoState_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_demoStateChange_0", StartCanvas.jvm_demoStateChange_0)

StartCanvas.jvm_updateDemoState_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_createInstance_1", this$state)), this, this$SET_STATE)
        JR.send(JR.send(this, "jm_getBasicGameDemoPaintable_0"), "jm_setState_1", this$state)
        if (this$state == 0) {
            this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
            this$paintedSpecialAnimationInterface <- JR.send(this, "jm_getSpecialAnimationInterface_0")
            JR.send(JR.send(this, "jm_getSpecialAnimationInterface_0"), "jm_reset_0")
        } else if (this$state == 1) {
            this$paintedSpecialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
        } else if (this$state == 2) {
            this$highScoresPaintable <- JR.send(this, "jm_getRealHighScoresPaintable_0")
        }
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(gameAdState, "jm_processPageAdState_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_updateDemoState_0", StartCanvas.jvm_updateDemoState_0)

StartCanvas.jvm_getNextRandom_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(StartCanvas.jclass, "jm_getNextRandom_0", StartCanvas.jvm_getNextRandom_0)

StartCanvas.jvm_createGameLayerManager_1 <- function(this, randomValue) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(StartCanvas.jclass, "jm_createGameLayerManager_1", StartCanvas.jvm_createGameLayerManager_1)

StartCanvas.jvm_createRunnable_1 <- function(this, randomLevel) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(StartCanvas.jclass, "jm_createRunnable_1", StartCanvas.jvm_createRunnable_1)

StartCanvas.jvm_createCanvas_0 <- function(this) {
        this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
        randomLevel <- JR.send(this, "jm_getNextRandom_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_createCanvas_0", StartCanvas.jvm_createCanvas_0)

StartCanvas.jvm_start_0 <- function(this) {
}
JR.defineMethod(StartCanvas.jclass, "jm_start_0", StartCanvas.jvm_start_0)

StartCanvas.jvm_preDemoProcess_0 <- function(this) {
        JR.send(this$overlayPaintable, "jm_update_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_preDemoProcess_0", StartCanvas.jvm_preDemoProcess_0)

StartCanvas.jvm_process_0 <- function(this) {
        JR.send(JR.send(this, "jm_getMenuInputProcessor_0"), "jm_processInputList_0")
        JR.send(this, "jm_preDemoProcess_0")
        if (this$state == 0) {
            indexedAnimationBehavior <- JR.send(JR.send(this, "jm_getSpecialAnimationInterface_0"), "jm_getAnimationBehavior_0")
            if (JR.get(indexedAnimationBehavior, "loopIndex") < 1) {
                JR.send(this$timeDelayHelper, "jm_setStartTimeTNT_0")
            }
            demoGameMidlet <- JR.send(this, "jm_getCustomCommandListener_0")
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_process_0", StartCanvas.jvm_process_0)

StartCanvas.jvm_startDemoGame_0 <- function(this) {
}
JR.defineMethod(StartCanvas.jclass, "jm_startDemoGame_0", StartCanvas.jvm_startDemoGame_0)

StartCanvas.jvm_processGame_0 <- function(this) {
        JR.send(this$gameRunnable, "jm_run_0")
        JR.send(this$specialAnimationInterface, "jm_nextFrame_0")
        JR.send(this, "jm_process_0")
}
JR.defineMethod(StartCanvas.jclass, "jm_processGame_0", StartCanvas.jvm_processGame_0)

StartCanvas.jvm_run_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
        jcaught1 <- tryCatch({
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Demo Thread")
            JR.send(this, "jm_setCurrentThread_0")
            JR.send(this, "jm_setRunning_1", TRUE)
            if (JR.send(this$features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))) {
                JR.send(progressCanvas, "jm_end_0")
            } else {
                JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Demo Thread Running")
            }
            JR.send(this$fullScreenUtil, "jm_initOnRun_2", this, JR.send(this, "jm_getCustomCommandListener_0"))
            JR.send(this, "jm_initMenu_0")
            JR.send(this, "jm_initPostPaint_0")
            JR.send(this, "jm_updateDemoState_0")
            if (JR.send(this$features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
                JR.send(OpenGLThreadUtil.jm_getInstance_0(), "jm_onResume_0")
            }
            if (JR.send(this$features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL_AS_GAME_THREAD")) || J2MEUtil.jm_isHTML_0()) {
                invisible(NULL)
            } else {
                while (JR.send(this, "jm_isRunning_0")) {
                    JR.send(this$loopTimeHelper, "jm_setStartTimeTNT_0")
                    JR.send(this, "jm_processGame_0")
                    JR.send(this, "jm_processLoopSleep_0")
                }
                JR.send(this, "jm_end_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(StartCanvas.jclass, "jm_run_0", StartCanvas.jvm_run_0)

StartCanvas.jvm_setRunning_1 <- function(this, running) {
        JR.sendSuper(StartCanvas.jclass, this, "jm_setRunning_1", running)
        jcaught1 <- tryCatch({
            if ((JR.send(this$features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL")) || J2MEUtil.jm_isHTML_0()) && !running) {
                currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
                JR.send(currentDisplayableFactory, "jm_clearRunnable_0")
                JR.send(this, "jm_end_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$SET_RUNNING, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_setRunning_1", StartCanvas.jvm_setRunning_1)

StartCanvas.jvm_end_0 <- function(this) {
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(this$baseGameStatistics, "jm_add_1", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", StartCanvas.jstatic_BOT_GAME_STATS()), "jm_append_1", JR.toString(this$baseGameStatistics)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))))
        JR.send(this$baseGameStatistics, "jm_init_0")
        if (JR.send(this$features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))) {
            JR.send(progressCanvas, "jm_start_0")
        }
        JR.send(this$logUtil, "jm_putF_3", "Demo End", this, JR.get(this$commonStrings, "RUN"))
        JR.send(this, "jm_close_0")
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
}
JR.defineMethod(StartCanvas.jclass, "jm_end_0", StartCanvas.jvm_end_0)

StartCanvas.jvm_setGameState_1 <- function(this, gameState) {
}
JR.defineMethod(StartCanvas.jclass, "jm_setGameState_1", StartCanvas.jvm_setGameState_1)

StartCanvas.jvm_getGameState_0 <- function(this) {
        return(JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))
}
JR.defineMethod(StartCanvas.jclass, "jm_getGameState_0", StartCanvas.jvm_getGameState_0)

StartCanvas.jvm_getState_0 <- function(this) {
        return(this$state)
}
JR.defineMethod(StartCanvas.jclass, "jm_getState_0", StartCanvas.jvm_getState_0)

StartCanvas.jvm_setState_1 <- function(this, state) {
        this$state <- state
}
JR.defineMethod(StartCanvas.jclass, "jm_setState_1", StartCanvas.jvm_setState_1)

StartCanvas.jvm_isHighScoreSubmitted_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Wow the AI got a high score!", this, "isHighScoreSubmitted")
        return(FALSE)
}
JR.defineMethod(StartCanvas.jclass, "jm_isHighScoreSubmitted_0", StartCanvas.jvm_isHighScoreSubmitted_0)

StartCanvas.jvm_getRealHighScoresPaintable_0 <- function(this) {
        return(this$realHighScoresPaintable)
}
JR.defineMethod(StartCanvas.jclass, "jm_getRealHighScoresPaintable_0", StartCanvas.jvm_getRealHighScoresPaintable_0)

StartCanvas.jvm_setSpecialAnimationInterface_1 <- function(this, specialAnimationInterface) {
        JR.send(specialAnimationInterface, "jm_setFrame_1", 0)
        this$specialAnimationInterface <- specialAnimationInterface
}
JR.defineMethod(StartCanvas.jclass, "jm_setSpecialAnimationInterface_1", StartCanvas.jvm_setSpecialAnimationInterface_1)

StartCanvas.jvm_getSpecialAnimationInterface_0 <- function(this) {
        return(this$specialAnimationInterface)
}
JR.defineMethod(StartCanvas.jclass, "jm_getSpecialAnimationInterface_0", StartCanvas.jvm_getSpecialAnimationInterface_0)

StartCanvas.jvm_setPaintableInterface_1 <- function(this, paintableInterface) {
        this$paintableInterface <- paintableInterface
}
JR.defineMethod(StartCanvas.jclass, "jm_setPaintableInterface_1", StartCanvas.jvm_setPaintableInterface_1)

StartCanvas.jvm_getPaintableInterface_0 <- function(this) {
        return(this$paintableInterface)
}
JR.defineMethod(StartCanvas.jclass, "jm_getPaintableInterface_0", StartCanvas.jvm_getPaintableInterface_0)

StartCanvas.jvm_setDefaultPaintableInterface_1 <- function(this, defaultPaintableInterface) {
        this$defaultPaintableInterface <- defaultPaintableInterface
}
JR.defineMethod(StartCanvas.jclass, "jm_setDefaultPaintableInterface_1", StartCanvas.jvm_setDefaultPaintableInterface_1)

StartCanvas.jvm_getDefaultPaintableInterface_0 <- function(this) {
        return(this$defaultPaintableInterface)
}
JR.defineMethod(StartCanvas.jclass, "jm_getDefaultPaintableInterface_0", StartCanvas.jvm_getDefaultPaintableInterface_0)

StartCanvas.jvm_getHighScoresFactoryInterface_0 <- function(this) {
        return(this$highScoresFactoryInterface)
}
JR.defineMethod(StartCanvas.jclass, "jm_getHighScoresFactoryInterface_0", StartCanvas.jvm_getHighScoresFactoryInterface_0)

StartCanvas.jvm_setMenuInputProcessor_1 <- function(this, menuInputProcessor) {
        this$menuInputProcessor <- menuInputProcessor
}
JR.defineMethod(StartCanvas.jclass, "jm_setMenuInputProcessor_1", StartCanvas.jvm_setMenuInputProcessor_1)

StartCanvas.jvm_getMenuInputProcessor_0 <- function(this) {
        return(this$menuInputProcessor)
}
JR.defineMethod(StartCanvas.jclass, "jm_getMenuInputProcessor_0", StartCanvas.jvm_getMenuInputProcessor_0)

StartCanvas.jvm_getMenuForm_0 <- function(this) {
        return(this$menuForm)
}
JR.defineMethod(StartCanvas.jclass, "jm_getMenuForm_0", StartCanvas.jvm_getMenuForm_0)

StartCanvas.jvm_setMenuForm_1 <- function(this, menuForm) {
        this$menuForm <- menuForm
}
JR.defineMethod(StartCanvas.jclass, "jm_setMenuForm_1", StartCanvas.jvm_setMenuForm_1)

StartCanvas.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(StartCanvas.jclass, "jm_isInitialized_0", StartCanvas.jvm_isInitialized_0)

StartCanvas.jvm_getOverlayPaintable_0 <- function(this) {
        return(this$overlayPaintable)
}
JR.defineMethod(StartCanvas.jclass, "jm_getOverlayPaintable_0", StartCanvas.jvm_getOverlayPaintable_0)

StartCanvas.jvm_setBasicGameDemoPaintable_1 <- function(this, basicGameDemoPaintable) {
        this$basicGameDemoPaintable <- basicGameDemoPaintable
}
JR.defineMethod(StartCanvas.jclass, "jm_setBasicGameDemoPaintable_1", StartCanvas.jvm_setBasicGameDemoPaintable_1)

StartCanvas.jvm_getBasicGameDemoPaintable_0 <- function(this) {
        return(this$basicGameDemoPaintable)
}
JR.defineMethod(StartCanvas.jclass, "jm_getBasicGameDemoPaintable_0", StartCanvas.jvm_getBasicGameDemoPaintable_0)

StartCanvas.jvm_setTempWait_1 <- function(this, tempWait) {
        this$tempWait <- tempWait
}
JR.defineMethod(StartCanvas.jclass, "jm_setTempWait_1", StartCanvas.jvm_setTempWait_1)

StartCanvas.jvm_getTempWait_0 <- function(this) {
        return(this$tempWait)
}
JR.defineMethod(StartCanvas.jclass, "jm_getTempWait_0", StartCanvas.jvm_getTempWait_0)

StartCanvas.jvm_isSingleThread_0 <- function(this) {
        return(JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0") || SWTUtil.jstatic_isSWT())
}
JR.defineMethod(StartCanvas.jclass, "jm_isSingleThread_0", StartCanvas.jvm_isSingleThread_0)

StartCanvas.jvm_isRunningInAnotherThread_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
            return(TRUE)
        } else {
            return(JR.send(this, "jm_isRunning_0"))
        }
}
JR.defineMethod(StartCanvas.jclass, "jm_isRunningInAnotherThread_0", StartCanvas.jvm_isRunningInAnotherThread_0)

StartCanvas.jvm_getGameInitializationInterfaceFactoryInterface_0 <- function(this) {
        return(this$gameInitializationInterfaceFactoryInterface)
}
JR.defineMethod(StartCanvas.jclass, "jm_getGameInitializationInterfaceFactoryInterface_0", StartCanvas.jvm_getGameInitializationInterfaceFactoryInterface_0)

StartCanvas.jvm_getTitle_0 <- function(this) {
        return(JR.sendSuper(StartCanvas.jclass, this, "jm_getTitle_0"))
}
JR.defineMethod(StartCanvas.jclass, "jm_getTitle_0", StartCanvas.jvm_getTitle_0)

StartCanvas.jvm_isPaused_0 <- function(this) {
        return(JR.sendSuper(StartCanvas.jclass, this, "jm_isPaused_0"))
}
JR.defineMethod(StartCanvas.jclass, "jm_isPaused_0", StartCanvas.jvm_isPaused_0)

StartCanvas.jvm_getType_0 <- function(this) {
        return(JR.sendSuper(StartCanvas.jclass, this, "jm_getType_0"))
}
JR.defineMethod(StartCanvas.jclass, "jm_getType_0", StartCanvas.jvm_getType_0)



