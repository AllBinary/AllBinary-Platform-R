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

DemoCanvas.jclass <- JR.newClass("DemoCanvas", function() RunnableCanvas.jclass, function() list(GameCanvasRunnableInterface.jclass, MenuListener.jclass, DisplayChangeEventListener.jclass, DemoPaintableInterface.jclass),
    list(basicColorFactory = NULL, myCommandsFactory = NULL, gameAdStateFactory = NULL, gameInputStrings = NULL, gameStateFactory = NULL, threadFactoryUtil = NULL, formUtil = NULL, fullscreenPaintable = NULL, basicGameDemoPaintable = NULL, specialAnimationInterface = NULL, paintedSpecialAnimationInterface = NULL, fullScreenUtil = NULL, gameCanvas = NULL, highScoresHelper = NULL, realHighScoresPaintable = NULL, highScoresPaintable = NULL, state = 0, canvasThread = NULL, timeDelayHelper = NULL, basicColor = NULL, abeClientInformation = NULL, highScoresFactoryInterface = NULL, menuInputProcessor = NULL, menuForm = NULL, gameInitializationInterfaceFactoryInterface = NULL, initialized = FALSE, demoGameRunnable = NULL, defaultPaintableInterface = NULL, paintableInterface = NULL, overlayPaintable = NULL, progressPaintable = NULL, tempWait = 0, inputToGameKeyMapping = NULL, gameRunnable = NULL, isSingleKeyRepeatableProcessing = FALSE, NONE = NULL, gameKeyEventFactory = NULL, lastKeyNotMapped = 0, SET_STATE = NULL, baseGameStatistics = NULL), FALSE)
DemoCanvas.jcell_id <- 0
DemoCanvas.jcell_BOT_GAME_STATS <- NULL
DemoCanvas.jcell_TYPE <- 0
DemoCanvas.jclinitDone <- FALSE
DemoCanvas.jclinit <- function() {
    if (!DemoCanvas.jclinitDone) {
        DemoCanvas.jclinitDone <<- TRUE
        DemoCanvas.jcell_id <<- 0
        DemoCanvas.jcell_BOT_GAME_STATS <<- "Bot Game Statistics: "
        DemoCanvas.jcell_TYPE <<- 3
    }
    invisible(NULL)
}
DemoCanvas.jstatic_id <- function() { DemoCanvas.jclinit(); DemoCanvas.jcell_id }
DemoCanvas.jsetstatic_id <- function(jvalue) { DemoCanvas.jclinit(); DemoCanvas.jcell_id <<- jvalue; invisible(jvalue) }
DemoCanvas.jstatic_BOT_GAME_STATS <- function() { DemoCanvas.jclinit(); DemoCanvas.jcell_BOT_GAME_STATS }
DemoCanvas.jsetstatic_BOT_GAME_STATS <- function(jvalue) { DemoCanvas.jclinit(); DemoCanvas.jcell_BOT_GAME_STATS <<- jvalue; invisible(jvalue) }
DemoCanvas.jstatic_TYPE <- function() { DemoCanvas.jclinit(); DemoCanvas.jcell_TYPE }
DemoCanvas.jsetstatic_TYPE <- function(jvalue) { DemoCanvas.jclinit(); DemoCanvas.jcell_TYPE <<- jvalue; invisible(jvalue) }

DemoCanvas.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$myCommandsFactory <- MyCommandsFactory.jm_getInstance_0()
    this$gameAdStateFactory <- GameAdStateFactory.jm_getInstance_0()
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    this$threadFactoryUtil <- ThreadFactoryUtil.jm_getInstance_0()
    this$formUtil <- FormUtil.jm_getInstance_0()
    this$fullscreenPaintable <- JR.get(FullScreenPaintableFactory.jm_getInstance_0(), "paintable")
    this$basicGameDemoPaintable <- StatePaintableFactory.jm_getInstance_0()
    this$specialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
    this$paintedSpecialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
    this$fullScreenUtil <- FullScreenUtil.jm_getInstance_0()
    this$gameCanvas <- NullGameCanvas.jm_getInstance_0()
    this$highScoresHelper <- HighScoresHelper.jnew_0()
    this$realHighScoresPaintable <- HighScoresPaintable.jnew_0()
    this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
    this$state <- 0
    this$canvasThread <- NullThread.jstatic_NULL_THREAD()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(6000)
    this$basicColor <- JR.get(this$basicColorFactory, "RED")
    invisible(NULL)
    invisible(NULL)
    this$menuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$menuForm <- ScrollSelectionForm.jm_getNullScrollSelectionForm_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$defaultPaintableInterface <- NullPaintable.jm_getInstance_0()
    this$paintableInterface <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
    this$progressPaintable <- ProgressCanvasFactory.jm_getLazyInstance_0()
    this$tempWait <- JR.get(NullWaitGameRunnable.jm_getInstance_0(), "WAIT")
    this$inputToGameKeyMapping <- JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0")
    this$gameRunnable <- NullWaitGameRunnable.jm_getInstance_0()
    this$isSingleKeyRepeatableProcessing <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS"))
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$lastKeyNotMapped <- JR.i32(-1)
    this$SET_STATE <- "setState"
    this$baseGameStatistics <- GameStatisticsFactory.jm_getInstance_0()
    invisible(NULL)
}

DemoCanvas.jinit_7 <- function(this, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) {
        RunnableCanvas.jinit_3(this, commandListener, JR.get(CurrentDisplayableFactory.jm_getInstance_0(), "DEFAULT_CHILD_NAME_LIST"), TRUE)
        DemoCanvas.jfields(this)
        this$abeClientInformation <- abeClientInformation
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
        this$demoGameRunnable <- DemoGameStartupRunnable.jnew_1(this)
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
DemoCanvas.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(DemoCanvas.jclass); DemoCanvas.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

DemoCanvas.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(DemoCanvas.jclass, "jm_onEvent_1", DemoCanvas.jvm_onEvent_1)

DemoCanvas.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonLabels, "START_LABEL")), "jm_append_1", JR.toString(this$displayInfo))), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"))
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
JR.defineMethod(DemoCanvas.jclass, "jm_onDisplayChangeEvent_1", DemoCanvas.jvm_onDisplayChangeEvent_1)

DemoCanvas.jvm_getCustomCommands_0 <- function(this) {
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
JR.defineMethod(DemoCanvas.jclass, "jm_getCustomCommands_0", DemoCanvas.jvm_getCustomCommands_0)

DemoCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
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
JR.defineMethod(DemoCanvas.jclass, "jm_initCommands_1", DemoCanvas.jvm_initCommands_1)

DemoCanvas.jvm_initPostPaint_0 <- function(this) {
}
JR.defineMethod(DemoCanvas.jclass, "jm_initPostPaint_0", DemoCanvas.jvm_initPostPaint_0)

DemoCanvas.jvm_mediaInit_0 <- function(this) {
        AllBinaryMediaManager.jm_init_1(EarlySoundsFactory.jm_getInstance_0())
}
JR.defineMethod(DemoCanvas.jclass, "jm_mediaInit_0", DemoCanvas.jvm_mediaInit_0)

DemoCanvas.jvm_itemStateChanged_1 <- function(this, item) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(DemoCanvas.jclass, "jm_itemStateChanged_1", DemoCanvas.jvm_itemStateChanged_1)

DemoCanvas.jvm_initMenu_0 <- function(this) {
        JR.send(this, "jm_close_0")
        commandTextItemArrayFactory <- JR.send(DemoLimitedCommandTextItemArrayFactory.jm_getInstance_0(), "jm_getCommandTextItemArrayFactory_0")
        items <- JR.send(commandTextItemArrayFactory, "jm_getInstance_3", JR.send(this, "jm_getCommandStack_0"), JR.get(this$basicColorFactory, "BLACK"), JR.get(this$basicColorFactory, "WHITE"))
        formType <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
        rectangle <- JR.send(this$formUtil, "jm_createFormRectangle_0")
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonLabels, "START_LABEL")), "jm_append_1", JR.toString(this$displayInfo))), this, "initMenu")
        scrollSelectionForm <- CommandCurrentSelectionFormFactory.jm_getInstance_8(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), items, rectangle, formType, 15, TRUE, JR.get(this$basicColorFactory, "BLACK"), JR.get(this$basicColorFactory, "WHITE"))
        JR.send(this, "jm_setMenuForm_1", scrollSelectionForm)
        formType2 <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
        rectangle2 <- JR.send(this$formUtil, "jm_createFormRectangle_0")
        JR.send(scrollSelectionForm, "jm_init_2", rectangle2, formType2)
        if (!JR.same(JR.send(this, "jm_getMenuForm_0"), ScrollSelectionFormNoneFactory.jm_getInstance_0())) {
            JR.send(this, "jm_setMenuInputProcessor_1", CommandFormInputProcessor.jnew_4(BasicArrayListD.jnew_0(), JR.i32(-1), this, JR.send(this, "jm_getMenuForm_0")))
        }
        JR.send(this, "jm_open_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_initMenu_0", DemoCanvas.jvm_initMenu_0)

DemoCanvas.jvm_open_0 <- function(this) {
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_addListenerInterface_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_addListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_open_0", DemoCanvas.jvm_open_0)

DemoCanvas.jvm_close_0 <- function(this) {
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_close_0", DemoCanvas.jvm_close_0)

DemoCanvas.jvm_getSourceId_0 <- function(this) {
        return(DemoCanvas.jstatic_id())
}
JR.defineMethod(DemoCanvas.jclass, "jm_getSourceId_0", DemoCanvas.jvm_getSourceId_0)

DemoCanvas.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyPressed_1", DemoCanvas.jvm_keyPressed_1)

DemoCanvas.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyReleased_1", DemoCanvas.jvm_keyReleased_1)

DemoCanvas.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyRepeated_1", DemoCanvas.jvm_keyRepeated_1)

DemoCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_addGameKeyEvent_2", keyCode, FALSE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyPressedByDevice_2", DemoCanvas.jvm_keyPressedByDevice_2)

DemoCanvas.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_removeGameKeyEvent_2", keyCode, FALSE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyReleasedByDevice_2", DemoCanvas.jvm_keyReleasedByDevice_2)

DemoCanvas.jvm_keyRepeatedByDevice_2 <- function(this, keyCode, deviceId) {
        if (this$isSingleKeyRepeatableProcessing) {
            JR.send(this, "jm_addGameKeyEvent_2", keyCode, TRUE)
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_keyRepeatedByDevice_2", DemoCanvas.jvm_keyRepeatedByDevice_2)

DemoCanvas.jvm_addGameKeyEvent_2 <- function(this, keyCode, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            if (!JR.same(gameKey, this$NONE)) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
                JR.send(DownGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameKeyEvent)
            } else {
                if (this$lastKeyNotMapped != keyCode) {
                    this$lastKeyNotMapped <- keyCode
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "NO_KEY")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"))
                }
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
JR.defineMethod(DemoCanvas.jclass, "jm_addGameKeyEvent_2", DemoCanvas.jvm_addGameKeyEvent_2)

DemoCanvas.jvm_removeGameKeyEvent_2 <- function(this, keyCode, repeated) {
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
JR.defineMethod(DemoCanvas.jclass, "jm_removeGameKeyEvent_2", DemoCanvas.jvm_removeGameKeyEvent_2)

DemoCanvas.jvm_pause_0 <- function(this) {
        JR.send(this, "jm_close_0")
        JR.send(this, "jm_setPaused_1", TRUE)
        this$gameRunnable <- NullWaitGameRunnable.jm_getInstance_0()
        JR.send(this$gameCanvas, "jm_pause_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_pause_0", DemoCanvas.jvm_pause_0)

DemoCanvas.jvm_unPause_0 <- function(this) {
        JR.send(this, "jm_open_0")
        JR.send(this$gameCanvas, "jm_unPause_0")
        this$gameRunnable <- JR.get(this$gameCanvas, "gameRunnable")
        JR.send(this, "jm_setPaused_1", FALSE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_unPause_0", DemoCanvas.jvm_unPause_0)

DemoCanvas.jvm_isPausable_0 <- function(this) {
        if (JR.same(JR.send(CurrentDisplayableFactory.jm_getInstance_0(), "jm_getUsedRunnable_0"), NullWaitGameRunnable.jm_getInstance_0())) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_isPausable_0", DemoCanvas.jvm_isPausable_0)

DemoCanvas.jvm_isGameOver_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "NOT_IMPLEMENTED")), "jm_append_1", " since not a game")), this, "isGameOver")
        return(FALSE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_isGameOver_0", DemoCanvas.jvm_isGameOver_0)

DemoCanvas.jvm_setLoadStateHashtable_1 <- function(this, hashtable) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable")
}
JR.defineMethod(DemoCanvas.jclass, "jm_setLoadStateHashtable_1", DemoCanvas.jvm_setLoadStateHashtable_1)

DemoCanvas.jvm_getLoadStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable")
        return(JR.get(this$stdUtil, "NULL_TABLE"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_getLoadStateHashtable_0", DemoCanvas.jvm_getLoadStateHashtable_0)

DemoCanvas.jvm_getCurrentStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Trying to save the AI lol", this, "getCurrentStateHashtable")
        return(JR.get(this$stdUtil, "NULL_TABLE"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_getCurrentStateHashtable_0", DemoCanvas.jvm_getCurrentStateHashtable_0)

DemoCanvas.jvm_setHighScoreSubmitted_1 <- function(this, isNotUsed) {
}
JR.defineMethod(DemoCanvas.jclass, "jm_setHighScoreSubmitted_1", DemoCanvas.jvm_setHighScoreSubmitted_1)

DemoCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$paintableInterface, "jm_paint_1", graphics)
        JR.send(this$paintedSpecialAnimationInterface, "jm_paintXY_3", graphics, 0, 0)
        JR.send(this$highScoresPaintable, "jm_paint_1", graphics)
        JR.send(JR.send(this, "jm_getBasicGameDemoPaintable_0"), "jm_paint_1", graphics)
        JR.send(this$overlayPaintable, "jm_paint_1", graphics)
        JR.send(this$fullscreenPaintable, "jm_paint_1", graphics)
        JR.send(this$progressPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(DemoCanvas.jclass, "jm_paint_1", DemoCanvas.jvm_paint_1)

DemoCanvas.jvm_paintThreed_1 <- function(this, graphics) {
        JR.send(this$paintableInterface, "jm_paintThreed_1", graphics)
        JR.send(this$paintedSpecialAnimationInterface, "jm_paintThreedXYZ_4", graphics, 0, 0, 0)
}
JR.defineMethod(DemoCanvas.jclass, "jm_paintThreed_1", DemoCanvas.jvm_paintThreed_1)

DemoCanvas.jvm_processGameOver_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Not Implemented since not a game", this, "setGameOver")
}
JR.defineMethod(DemoCanvas.jclass, "jm_processGameOver_0", DemoCanvas.jvm_processGameOver_0)

DemoCanvas.jvm_demoStateChange_0 <- function(this) {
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
JR.defineMethod(DemoCanvas.jclass, "jm_demoStateChange_0", DemoCanvas.jvm_demoStateChange_0)

DemoCanvas.jvm_updateDemoState_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_createInstance_1", this$state)), this, this$SET_STATE)
        JR.send(JR.send(this, "jm_getBasicGameDemoPaintable_0"), "jm_setState_1", this$state)
        if (this$state == 0) {
            this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
            this$paintedSpecialAnimationInterface <- JR.send(this, "jm_getSpecialAnimationInterface_0")
            if (!JR.send(this$demoGameRunnable, "jm_isRunning_0") && JR.send(this$gameCanvas, "jm_isInitialized_0")) {
                JR.send(JR.send(this, "jm_getSpecialAnimationInterface_0"), "jm_reset_0")
            }
        } else if (this$state == 1) {
            this$paintedSpecialAnimationInterface <- SpecialAnimation.jm_getInstance_0()
        } else if (this$state == 2) {
            this$highScoresPaintable <- JR.send(this, "jm_getRealHighScoresPaintable_0")
        }
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(gameAdState, "jm_processPageAdState_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_updateDemoState_0", DemoCanvas.jvm_updateDemoState_0)

DemoCanvas.jvm_getNextRandom_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(DemoCanvas.jclass, "jm_getNextRandom_0", DemoCanvas.jvm_getNextRandom_0)

DemoCanvas.jvm_createGameLayerManager_1 <- function(this, randomValue) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(DemoCanvas.jclass, "jm_createGameLayerManager_1", DemoCanvas.jvm_createGameLayerManager_1)

DemoCanvas.jvm_createRunnable_1 <- function(this, randomLevel) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(DemoCanvas.jclass, "jm_createRunnable_1", DemoCanvas.jvm_createRunnable_1)

DemoCanvas.jvm_create_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.get(this$commonStrings, "START"), this, "create")
        this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
        randomLevel <- JR.send(this, "jm_getNextRandom_0")
        this$gameCanvas <- JR.send(this, "jm_createRunnable_1", randomLevel)
        this$basicColor <- JR.send(JR.send(this$gameCanvas, "jm_getLayerManager_0"), "jm_getForegroundBasicColor_0")
        JR.send(JR.send(this, "jm_getRealHighScoresPaintable_0"), "jm_setBasicColorP_1", this$basicColor)
        JR.send(this$gameCanvas, "jm_setGameCanvasStartListener_1", this)
        gameInfo <- JR.send(JR.send(this$gameCanvas, "jm_getLayerManager_0"), "jm_getGameInfo_0")
        JR.send(JR.send(this, "jm_getHighScoresFactoryInterface_0"), "jm_fetchHighScores_2", gameInfo, this$highScoresHelper)
}
JR.defineMethod(DemoCanvas.jclass, "jm_create_0", DemoCanvas.jvm_create_0)

DemoCanvas.jvm_start_0 <- function(this) {
        gameCanvas <- this$gameCanvas
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Game Thread in DemoCanvas: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", gameCanvas))), this, JR.get(this$commonStrings, "START"))
        this$canvasThread <- JR.send(this$threadFactoryUtil, "jm_getInstanceGameCanvasRunnable_1", gameCanvas)
        JR.send(this$gameCanvas, "jm_setThread_1", this$canvasThread)
        JR.send(this$threadFactoryUtil, "jm_start_1", this$canvasThread)
        if (JR.send(this, "jm_getWait_0") == JR.get(NullWaitGameRunnable.jm_getInstance_0(), "WAIT")) {
            JR.send(this, "jm_setWait_1", JR.send(this, "jm_getTempWait_0"))
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_start_0", DemoCanvas.jvm_start_0)

DemoCanvas.jvm_preDemoProcess_0 <- function(this) {
        if (!JR.send(this$gameCanvas, "jm_isInitialized_0") || JR.same(JR.send(this$gameCanvas, "jm_getTitle_0"), NullGameCanvas.jstatic_NO_GAME())) {
            if (AllBinaryMediaManager.jm_update_0()) {
                if (!JR.send(PrimaryPlayerQueueFactory.jm_getInstance_0(), "jm_process_0")) {
                    JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_process_0")
                }
            }
        }
        JR.send(this$overlayPaintable, "jm_update_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_preDemoProcess_0", DemoCanvas.jvm_preDemoProcess_0)

DemoCanvas.jvm_process_0 <- function(this) {
        JR.sendSuper(DemoCanvas.jclass, this, "jm_process_0")
        JR.send(JR.send(this, "jm_getMenuInputProcessor_0"), "jm_processInputList_0")
        JR.send(this, "jm_preDemoProcess_0")
        if (this$state == 0) {
            indexedAnimationBehavior <- (JR.send(JR.send(this, "jm_getSpecialAnimationInterface_0"), "jm_getAnimationBehavior_0"))
            if (JR.get(indexedAnimationBehavior, "loopIndex") < 1) {
                JR.send(this$timeDelayHelper, "jm_setStartTimeTNT_0")
            }
            demoGameMidlet <- JR.send(this, "jm_getCustomCommandListener_0")
            if (!JR.same(this$gameCanvas, NullGameCanvas.jm_getInstance_0()) && JR.send(this$gameCanvas, "jm_isGameOver_0")) {
                JR.send(this, "jm_stopGameDemo_0")
                randomLevel <- JR.send(this, "jm_getNextRandom_0")
                gameInfo <- JR.send(JR.send(this$gameCanvas, "jm_getLayerManager_0"), "jm_getGameInfo_0")
                JR.send(gameInfo, "jm_setCurrentLevel_1", randomLevel)
                JR.send(this$gameCanvas, "jm_setGameOver_1", FALSE)
                JR.send(this, "jm_start_0")
            } else if (JR.same(this$gameCanvas, NullGameCanvas.jm_getInstance_0()) && JR.send(demoGameMidlet, "jm_isReady_0")) {
                if (!JR.send(this$demoGameRunnable, "jm_isRunning_0")) {
                    JR.send(this, "jm_startDemoGame_0")
                    JR.send(this$demoGameRunnable, "jm_setRunning_1", TRUE)
                    thread <- JR.send(this$threadFactoryUtil, "jm_getInstanceForRunnable_1", this$demoGameRunnable)
                    JR.send(this$demoGameRunnable, "jm_setThread_1", thread)
                    JR.send(this$threadFactoryUtil, "jm_start_1", thread)
                }
            }
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_process_0", DemoCanvas.jvm_process_0)

DemoCanvas.jvm_startDemoGame_0 <- function(this) {
        DemoCanvasProgressUtil.jm_showProgress_1(this)
}
JR.defineMethod(DemoCanvas.jclass, "jm_startDemoGame_0", DemoCanvas.jvm_startDemoGame_0)

DemoCanvas.jvm_stopGameDemo_0 <- function(this) {
        if (!JR.same(this$gameCanvas, NullGameCanvas.jm_getInstance_0())) {
            JR.send(this$logUtil, "jm_putF_3", "Set Running False", this, "stopGameDemo")
            JR.send(this$gameCanvas, "jm_setRunning_1", FALSE)
        }
        JR.send(ThreadUtil.jm_getInstance_0(), "jm_join_1", this$canvasThread)
}
JR.defineMethod(DemoCanvas.jclass, "jm_stopGameDemo_0", DemoCanvas.jvm_stopGameDemo_0)

DemoCanvas.jvm_showGamePaintable_0 <- function(this) {
        METHOD_NAME <- "showGamePaintable"
        PreLogUtil.jm_put_3(JR.get(this$commonStrings, "START"), this, METHOD_NAME)
        isDefault <- J2MEUtil.jm_isHTML_0()
        if (!JR.same(this$gameCanvas, NullGameCanvas.jm_getInstance_0()) && (JR.send(this$gameCanvas, "jm_isRunning_0") || isDefault || SWTUtil.jstatic_isSWT()) && !(JR.same(JR.send(this$gameCanvas, "jm_getType_0"), NullGameCanvas.jstatic_TYPE()))) {
            this$gameRunnable <- JR.get(this$gameCanvas, "gameRunnable")
            PreLogUtil.jm_put_3("Showing Game", this, METHOD_NAME)
            JR.send(this, "jm_setPaintableInterface_1", this$gameCanvas)
        } else {
            this$gameRunnable <- NullWaitGameRunnable.jm_getInstance_0()
            PreLogUtil.jm_put_3("Not Showing Game", this, METHOD_NAME)
            JR.send(this, "jm_setPaintableInterface_1", JR.send(this, "jm_getDefaultPaintableInterface_0"))
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_showGamePaintable_0", DemoCanvas.jvm_showGamePaintable_0)

DemoCanvas.jvm_isReadyForStateChange_0 <- function(this) {
        return(!JR.send(this$demoGameRunnable, "jm_isRunning_0") && JR.send(this$gameCanvas, "jm_isInitialized_0"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_isReadyForStateChange_0", DemoCanvas.jvm_isReadyForStateChange_0)

DemoCanvas.jvm_processGame_0 <- function(this) {
        JR.send(this$gameRunnable, "jm_run_0")
        if (!JR.send(this$specialAnimationInterface, "jm_isComplete_0") && JR.send(this, "jm_isReadyForStateChange_0")) {
            JR.send(this$specialAnimationInterface, "jm_nextFrame_0")
        }
        if (JR.send(this$timeDelayHelper, "jm_isTimeTNT_0") && JR.send(this, "jm_isReadyForStateChange_0")) {
            JR.send(this, "jm_demoStateChange_0")
        } else {
            JR.send(this, "jm_process_0")
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_processGame_0", DemoCanvas.jvm_processGame_0)

DemoCanvas.jvm_run_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
        jcaught1 <- tryCatch({
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            features <- Features.jm_getInstance_0()
            openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Demo Thread")
            JR.send(this, "jm_setCurrentThread_0")
            JR.send(this, "jm_setRunning_1", TRUE)
            if (JR.send(features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))) {
                JR.send(progressCanvas, "jm_end_0")
            } else {
                JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Demo Thread Running")
            }
            JR.send(this$fullScreenUtil, "jm_initOnRun_2", this, JR.send(this, "jm_getCustomCommandListener_0"))
            JR.send(this, "jm_initMenu_0")
            JR.send(this, "jm_initPostPaint_0")
            JR.send(this, "jm_updateDemoState_0")
            if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
                while (JR.same(this$gameCanvas, NullGameCanvas.jm_getInstance_0()) || !JR.send(this$gameCanvas, "jm_isInitialized_0")) {
                    JR.send(this$loopTimeHelper, "jm_setStartTimeTNT_0")
                    JR.send(this, "jm_processGame_0")
                    JR.send(this, "jm_processLoopSleep_0")
                }
                demoGameRunnable <- DemoGameRunnable.jnew_1(this)
                currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
                JR.send(currentDisplayableFactory, "jm_setRunnable_1", demoGameRunnable)
                JR.send(currentDisplayableFactory, "jm_setMyCanvas_1", this)
                JR.send(OpenGLThreadUtil.jm_getInstance_0(), "jm_onResume_0")
            }
            if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD")) || J2MEUtil.jm_isHTML_0()) {
                demoGameRunnable <- DemoGameRunnable.jnew_1(this)
                currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
                JR.send(currentDisplayableFactory, "jm_setRunnable_1", demoGameRunnable)
                JR.send(currentDisplayableFactory, "jm_setMyCanvas_1", this)
            } else {
                while (JR.send(this, "jm_isRunning_0")) {
                    JR.send(this, "jm_run3_0")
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
JR.defineMethod(DemoCanvas.jclass, "jm_run_0", DemoCanvas.jvm_run_0)

DemoCanvas.jvm_run3_0 <- function(this) {
        JR.send(this$loopTimeHelper, "jm_setStartTimeTNT_0")
        JR.send(this, "jm_processGame_0")
        JR.send(this, "jm_processLoopSleep_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_run3_0", DemoCanvas.jvm_run3_0)

DemoCanvas.jvm_setRunning_1 <- function(this, running) {
        JR.sendSuper(DemoCanvas.jclass, this, "jm_setRunning_1", running)
        jcaught1 <- tryCatch({
            features <- Features.jm_getInstance_0()
            openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
            if (running) {
                invisible(NULL)
            } else {
                if ((JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL")) || J2MEUtil.jm_isHTML_0()) || SWTUtil.jstatic_isSWT()) {
                    currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
                    JR.send(currentDisplayableFactory, "jm_clearRunnable_0")
                    JR.send(this, "jm_end_0")
                }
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
JR.defineMethod(DemoCanvas.jclass, "jm_setRunning_1", DemoCanvas.jvm_setRunning_1)

DemoCanvas.jvm_end_0 <- function(this) {
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        JR.send(this$baseGameStatistics, "jm_add_1", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", DemoCanvas.jstatic_BOT_GAME_STATS()), "jm_append_1", JR.toString(this$baseGameStatistics)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))))
        JR.send(this$baseGameStatistics, "jm_init_0")
        if (JR.send(features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))) {
            JR.send(progressCanvas, "jm_start_0")
        }
        JR.send(this$logUtil, "jm_putF_3", "Demo End", this, JR.get(this$commonStrings, "RUN"))
        JR.send(this, "jm_close_0")
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
        JR.send(this, "jm_stopGameDemo_0")
}
JR.defineMethod(DemoCanvas.jclass, "jm_end_0", DemoCanvas.jvm_end_0)

DemoCanvas.jvm_setGameState_1 <- function(this, gameState) {
}
JR.defineMethod(DemoCanvas.jclass, "jm_setGameState_1", DemoCanvas.jvm_setGameState_1)

DemoCanvas.jvm_getGameState_0 <- function(this) {
        return(JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_getGameState_0", DemoCanvas.jvm_getGameState_0)

DemoCanvas.jvm_getGameCanvasRunnableInterface_0 <- function(this) {
        return(this$gameCanvas)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getGameCanvasRunnableInterface_0", DemoCanvas.jvm_getGameCanvasRunnableInterface_0)

DemoCanvas.jvm_isDemoLoading_0 <- function(this) {
        gameCanvas <- this$gameCanvas
        if (JR.same(gameCanvas, NullGameCanvas.jm_getInstance_0())) {
            return(TRUE)
        } else if (JR.send(gameCanvas, "jm_isInitialized_0")) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_isDemoLoading_0", DemoCanvas.jvm_isDemoLoading_0)

DemoCanvas.jvm_getState_0 <- function(this) {
        return(this$state)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getState_0", DemoCanvas.jvm_getState_0)

DemoCanvas.jvm_setState_1 <- function(this, state) {
        this$state <- state
}
JR.defineMethod(DemoCanvas.jclass, "jm_setState_1", DemoCanvas.jvm_setState_1)

DemoCanvas.jvm_isHighScoreSubmitted_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Wow the AI got a high score!", this, "isHighScoreSubmitted")
        return(FALSE)
}
JR.defineMethod(DemoCanvas.jclass, "jm_isHighScoreSubmitted_0", DemoCanvas.jvm_isHighScoreSubmitted_0)

DemoCanvas.jvm_getRealHighScoresPaintable_0 <- function(this) {
        return(this$realHighScoresPaintable)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getRealHighScoresPaintable_0", DemoCanvas.jvm_getRealHighScoresPaintable_0)

DemoCanvas.jvm_setSpecialAnimationInterface_1 <- function(this, specialAnimationInterface) {
        JR.send(specialAnimationInterface, "jm_setFrame_1", 0)
        this$specialAnimationInterface <- specialAnimationInterface
}
JR.defineMethod(DemoCanvas.jclass, "jm_setSpecialAnimationInterface_1", DemoCanvas.jvm_setSpecialAnimationInterface_1)

DemoCanvas.jvm_getSpecialAnimationInterface_0 <- function(this) {
        return(this$specialAnimationInterface)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getSpecialAnimationInterface_0", DemoCanvas.jvm_getSpecialAnimationInterface_0)

DemoCanvas.jvm_setPaintableInterface_1 <- function(this, paintableInterface) {
        this$paintableInterface <- paintableInterface
}
JR.defineMethod(DemoCanvas.jclass, "jm_setPaintableInterface_1", DemoCanvas.jvm_setPaintableInterface_1)

DemoCanvas.jvm_getPaintableInterface_0 <- function(this) {
        return(this$paintableInterface)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getPaintableInterface_0", DemoCanvas.jvm_getPaintableInterface_0)

DemoCanvas.jvm_setDefaultPaintableInterface_1 <- function(this, defaultPaintableInterface) {
        this$defaultPaintableInterface <- defaultPaintableInterface
}
JR.defineMethod(DemoCanvas.jclass, "jm_setDefaultPaintableInterface_1", DemoCanvas.jvm_setDefaultPaintableInterface_1)

DemoCanvas.jvm_getDefaultPaintableInterface_0 <- function(this) {
        return(this$defaultPaintableInterface)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getDefaultPaintableInterface_0", DemoCanvas.jvm_getDefaultPaintableInterface_0)

DemoCanvas.jvm_getHighScoresFactoryInterface_0 <- function(this) {
        return(this$highScoresFactoryInterface)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getHighScoresFactoryInterface_0", DemoCanvas.jvm_getHighScoresFactoryInterface_0)

DemoCanvas.jvm_setMenuInputProcessor_1 <- function(this, menuInputProcessor) {
        this$menuInputProcessor <- menuInputProcessor
}
JR.defineMethod(DemoCanvas.jclass, "jm_setMenuInputProcessor_1", DemoCanvas.jvm_setMenuInputProcessor_1)

DemoCanvas.jvm_getMenuInputProcessor_0 <- function(this) {
        return(this$menuInputProcessor)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getMenuInputProcessor_0", DemoCanvas.jvm_getMenuInputProcessor_0)

DemoCanvas.jvm_getMenuForm_0 <- function(this) {
        return(this$menuForm)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getMenuForm_0", DemoCanvas.jvm_getMenuForm_0)

DemoCanvas.jvm_setMenuForm_1 <- function(this, menuForm) {
        this$menuForm <- menuForm
}
JR.defineMethod(DemoCanvas.jclass, "jm_setMenuForm_1", DemoCanvas.jvm_setMenuForm_1)

DemoCanvas.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(DemoCanvas.jclass, "jm_isInitialized_0", DemoCanvas.jvm_isInitialized_0)

DemoCanvas.jvm_getOverlayPaintable_0 <- function(this) {
        return(this$overlayPaintable)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getOverlayPaintable_0", DemoCanvas.jvm_getOverlayPaintable_0)

DemoCanvas.jvm_setBasicGameDemoPaintable_1 <- function(this, basicGameDemoPaintable) {
        this$basicGameDemoPaintable <- basicGameDemoPaintable
}
JR.defineMethod(DemoCanvas.jclass, "jm_setBasicGameDemoPaintable_1", DemoCanvas.jvm_setBasicGameDemoPaintable_1)

DemoCanvas.jvm_getBasicGameDemoPaintable_0 <- function(this) {
        return(this$basicGameDemoPaintable)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getBasicGameDemoPaintable_0", DemoCanvas.jvm_getBasicGameDemoPaintable_0)

DemoCanvas.jvm_setTempWait_1 <- function(this, tempWait) {
        this$tempWait <- tempWait
}
JR.defineMethod(DemoCanvas.jclass, "jm_setTempWait_1", DemoCanvas.jvm_setTempWait_1)

DemoCanvas.jvm_getTempWait_0 <- function(this) {
        return(this$tempWait)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getTempWait_0", DemoCanvas.jvm_getTempWait_0)

DemoCanvas.jvm_isSingleThread_0 <- function(this) {
        return(JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0") || SWTUtil.jstatic_isSWT())
}
JR.defineMethod(DemoCanvas.jclass, "jm_isSingleThread_0", DemoCanvas.jvm_isSingleThread_0)

DemoCanvas.jvm_isRunningInAnotherThread_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
            return(TRUE)
        } else {
            return(JR.send(this, "jm_isRunning_0"))
        }
}
JR.defineMethod(DemoCanvas.jclass, "jm_isRunningInAnotherThread_0", DemoCanvas.jvm_isRunningInAnotherThread_0)

DemoCanvas.jvm_getGameInitializationInterfaceFactoryInterface_0 <- function(this) {
        return(this$gameInitializationInterfaceFactoryInterface)
}
JR.defineMethod(DemoCanvas.jclass, "jm_getGameInitializationInterfaceFactoryInterface_0", DemoCanvas.jvm_getGameInitializationInterfaceFactoryInterface_0)

DemoCanvas.jvm_getType_0 <- function(this) {
        return(DemoCanvas.jstatic_TYPE())
}
JR.defineMethod(DemoCanvas.jclass, "jm_getType_0", DemoCanvas.jvm_getType_0)

DemoCanvas.jvm_getTitle_0 <- function(this) {
        return(JR.sendSuper(DemoCanvas.jclass, this, "jm_getTitle_0"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_getTitle_0", DemoCanvas.jvm_getTitle_0)

DemoCanvas.jvm_isPaused_0 <- function(this) {
        return(JR.sendSuper(DemoCanvas.jclass, this, "jm_isPaused_0"))
}
JR.defineMethod(DemoCanvas.jclass, "jm_isPaused_0", DemoCanvas.jvm_isPaused_0)



