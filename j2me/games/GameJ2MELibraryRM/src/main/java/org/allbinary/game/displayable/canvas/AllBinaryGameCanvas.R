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

AllBinaryGameCanvas.jclass <- JR.newClass("AllBinaryGameCanvas", function() RunnableCanvas.jclass, function() list(AllBinaryGameCanvasInterface.jclass, GameCanvasRunnableInterface.jclass, MenuListener.jclass, IntermissionCompositeInterface.jclass, IntermissionEnableListenerInterface.jclass, PopupMenuInterface.jclass, DisplayChangeEventListener.jclass, UpdateMyFontInterface.jclass),
    list(basicColorFactory = NULL, basicSetColorUtil = NULL, touchFeatureFactory = NULL, openGLFeatureFactory = NULL, touchButtonFactory = NULL, gameAdStateFactory = NULL, gameStrings = NULL, gameInputStrings = NULL, gameStateFactory = NULL, gameTickTimeDelayHelper = NULL, gameTickDisplayInfoSingleton = NULL, gameRunnable = NULL, gamePauseRunnable = NULL, formUtil = NULL, myFormUtil = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, gameSpecificPaintable = NULL, sensorGameUpdateProcessor = NULL, endGameInfo = NULL, startIntermissionInterface = NULL, endLevelIntermissionInterface = NULL, gameLayerManager = NULL, gameState = NULL, gameOver = FALSE, initialized = FALSE, gameStateTimeHelper = NULL, highScoresHelper = NULL, highScoreSubmitted = FALSE, realHighScoresPaintable = NULL, highScoresPaintable = NULL, localPlayerGameInputList = NULL, isCheating = FALSE, hashtable = NULL, isSingleKeyRepeatableProcessing = FALSE, gameInitializationInterfaceFactoryInterface = NULL, touchButtonsPaintable = NULL, touchPaintable = NULL, cheatProcessor = NULL, gameInputProcessor = NULL, endGameProcessor = NULL, realEndGameProcessor = NULL, startIntermissionProcessor = NULL, realStartIntermissionProcessor = NULL, endGamePaintable = NULL, endGameStatePaintable = NULL, nonBotPaintable = NULL, intermissionPaintable = NULL, startIntermissionPaintable = NULL, mainStateProcessor = NULL, processGameProcessor = NULL, highScoresFactoryInterface = NULL, startLevel = 0, mainMenuInputProcessor = NULL, popupMenuInputProcessor = NULL, menuInputProcessor = NULL, menuForm = NULL, formPaintable = NULL, openMenuPaintable = NULL, menuPaintable = NULL, currentTouchInputFactory = NULL, colorFillPaintable = NULL, baseGameStatistics = NULL, primaryPlayerQueue = NULL, secondaryPlayerQueue = NULL, BUILD_GAME = NULL, gameTypeFactory = NULL, screenCapture = NULL, basicMotionGesturesHandler = NULL, gameKeyEventHandler = NULL, gameBehavior = NULL, menuBehavior = NULL, progressPaintable = NULL, fontHeightP = 0, gameCanvasStartListener = NULL, rawGameInputProcessor = NULL, rawInputProcessor = NULL, inputProcessor = NULL, YIELD_SLEEP = 0), FALSE)
AllBinaryGameCanvas.jcell_id <- 0
AllBinaryGameCanvas.jcell_TYPE <- 0
AllBinaryGameCanvas.jclinitDone <- FALSE
AllBinaryGameCanvas.jclinit <- function() {
    if (!AllBinaryGameCanvas.jclinitDone) {
        AllBinaryGameCanvas.jclinitDone <<- TRUE
        AllBinaryGameCanvas.jcell_id <<- 0
        AllBinaryGameCanvas.jcell_TYPE <<- 2
    }
    invisible(NULL)
}
AllBinaryGameCanvas.jstatic_id <- function() { AllBinaryGameCanvas.jclinit(); AllBinaryGameCanvas.jcell_id }
AllBinaryGameCanvas.jsetstatic_id <- function(jvalue) { AllBinaryGameCanvas.jclinit(); AllBinaryGameCanvas.jcell_id <<- jvalue; invisible(jvalue) }
AllBinaryGameCanvas.jstatic_TYPE <- function() { AllBinaryGameCanvas.jclinit(); AllBinaryGameCanvas.jcell_TYPE }
AllBinaryGameCanvas.jsetstatic_TYPE <- function(jvalue) { AllBinaryGameCanvas.jclinit(); AllBinaryGameCanvas.jcell_TYPE <<- jvalue; invisible(jvalue) }

AllBinaryGameCanvas.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$touchFeatureFactory <- TouchFeatureFactory.jm_getInstance_0()
    this$openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
    this$touchButtonFactory <- TouchButtonFactory.jm_getInstance_0()
    this$gameAdStateFactory <- GameAdStateFactory.jm_getInstance_0()
    this$gameStrings <- GameStrings.jm_getInstance_0()
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$gameTickDisplayInfoSingleton <- GameTickDisplayInfoSingleton.jm_getInstance_0()
    this$gameRunnable <- GameCanvasRunnable.jnew_1(this)
    this$gamePauseRunnable <- GameCanvasPauseRunnable.jnew_1(this)
    this$formUtil <- FormUtil.jm_getInstance_0()
    this$myFormUtil <- MyFormUtil.jm_getInstance_0()
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$gameSpecificPaintable <- NullPaintable.jm_getInstance_0()
    this$sensorGameUpdateProcessor <- SingleSensorGameUpdateProcessor.jnew_0()
    this$endGameInfo <- EndGameInfo.jnew_0()
    this$startIntermissionInterface <- Intermission.jnew_0()
    this$endLevelIntermissionInterface <- Intermission.jnew_0()
    this$gameLayerManager <- AllBinaryGameLayerManager.jm_getNullInstance_0()
    this$gameState <- JR.get(this$gameStateFactory, "NO_GAME_STATE")
    invisible(NULL)
    invisible(NULL)
    this$gameStateTimeHelper <- TimeDelayHelper.jnew_1(0)
    invisible(NULL)
    invisible(NULL)
    this$realHighScoresPaintable <- HighScoresPaintable.jnew_0()
    this$highScoresPaintable <- NullPaintable.jm_getInstance_0()
    this$localPlayerGameInputList <- BasicArrayListD.jnew_0()
    invisible(NULL)
    this$hashtable <- JR.get(this$stdUtil, "NULL_TABLE")
    invisible(NULL)
    this$gameInitializationInterfaceFactoryInterface <- BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY()
    this$touchButtonsPaintable <- NullPaintable.jm_getInstance_0()
    this$touchPaintable <- NullPaintable.jm_getInstance_0()
    this$cheatProcessor <- NoPlayerGameInput.jm_getInstance_0()
    this$gameInputProcessor <- Processor.jm_getInstance_0()
    this$endGameProcessor <- Processor.jm_getInstance_0()
    this$realEndGameProcessor <- Processor.jm_getInstance_0()
    this$startIntermissionProcessor <- Processor.jm_getInstance_0()
    this$realStartIntermissionProcessor <- Processor.jm_getInstance_0()
    this$endGamePaintable <- NullPaintable.jm_getInstance_0()
    this$endGameStatePaintable <- NullPaintable.jm_getInstance_0()
    this$nonBotPaintable <- NullPaintable.jm_getInstance_0()
    this$intermissionPaintable <- NullPaintable.jm_getInstance_0()
    this$startIntermissionPaintable <- NullInitUpdatePaintable.jm_getInstance_0()
    this$mainStateProcessor <- Processor.jm_getInstance_0()
    this$processGameProcessor <- Processor.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$mainMenuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$popupMenuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$menuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$menuForm <- ScrollSelectionForm.jm_getNullScrollSelectionForm_0()
    this$formPaintable <- NullPaintable.jm_getInstance_0()
    this$openMenuPaintable <- NullPaintable.jm_getInstance_0()
    this$menuPaintable <- NullPaintable.jm_getInstance_0()
    this$currentTouchInputFactory <- NoButtonsTouchInputFactory.jm_getInstance_0()
    this$colorFillPaintable <- JR.send(ColorFillPaintableFactory.jm_getInstance_0(), "jm_getInstance_2", JR.get(this$basicColorFactory, "BLACK"), TRUE)
    this$baseGameStatistics <- GameStatisticsFactory.jm_getInstance_0()
    this$primaryPlayerQueue <- PrimaryPlayerQueueFactory.jm_getInstance_0()
    this$secondaryPlayerQueue <- SecondaryPlayerQueueFactory.jm_getInstance_0()
    this$BUILD_GAME <- "buildGame"
    this$gameTypeFactory <- GameTypeFactory.jm_getInstance_0()
    this$screenCapture <- ScreenCaptureFactory.jm_getInstance_0()
    this$basicMotionGesturesHandler <- BasicMotionGesturesHandler.jm_getInstance_0()
    this$gameKeyEventHandler <- GameKeyEventHandler.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$progressPaintable <- ProgressCanvasFactory.jm_getLazyInstance_0()
    invisible(NULL)
    this$gameCanvasStartListener <- NullDemoPaintable.jstatic_NULL_DEMO_PAINTABLE()
    this$rawGameInputProcessor <- GameCanvasInputProcessor.jnew_1(this)
    this$rawInputProcessor <- FormInputProcessor.jnew_1(this)
    this$inputProcessor <- JR.send(this, "jm_getRawGameInputProcessor_0")
    this$YIELD_SLEEP <- 100
    invisible(NULL)
}

AllBinaryGameCanvas.jinit_5 <- function(this, commandListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) {
        RunnableCanvas.jinit_3(this, commandListener, JR.get(CanvasStrings.jm_getInstance_0(), "EMPTY_CHILD_NAME_LIST"), TRUE)
        AllBinaryGameCanvas.jfields(this)
        this$highScoresHelper <- JR.send(highScoresFactoryInterface, "jm_createHighScoresHelper_0")
        this$gameInitializationInterfaceFactoryInterface <- gameInitializationInterfaceFactoryInterface
        JR.send(this, "jm_init_2", gameLayerManager, buffered)
        this$highScoresFactoryInterface <- highScoresFactoryInterface
        if (JR.same(JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getGameType_0"), JR.get(this$gameTypeFactory, "BOT")) || JR.same(JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getGameType_0"), JR.get(this$gameTypeFactory, "NONE"))) {
            this$gameBehavior <- DemoGameBehavior.jm_getInstance_0()
            this$menuBehavior <- BaseMenuBehavior.jm_getInstance_0()
        } else {
            this$gameBehavior <- BaseGameBehavior.jm_getInstance_0()
            this$menuBehavior <- JR.send(this, "jm_getInGameMenuBehavior_0")
        }
        JR.send(this, "jm_initPopupMenu_0")
        JR.send(this, "jm_initMenu_0")
        JR.send(this, "jm_initSpecialPaint_0")
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
AllBinaryGameCanvas.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryGameCanvas.jclass); AllBinaryGameCanvas.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryGameCanvas.jvm_updateMeasurement_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            font <- JR.send(graphics, "jm_getFont_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.get(this$canvasStrings, "FD_WIDTH")), "jm_appendint_1", MyFontProcessor.jm_defaultCharWidth_1(font)), "jm_append_1", JR.get(this$canvasStrings, "FD_HEIGHT")), "jm_appendint_1", JR.send(font, "jm_getHeight_0"))), this, JR.get(this$canvasStrings, "UPDATE_MEASUREMENT"))
            this$fontHeightP <- JR.send(font, "jm_getHeight_0")
            JR.send(this$myFormUtil, "jm_updateMeasurement_1", graphics)
            popupMenuRectangle <- JR.send(this$myFormUtil, "jm_getPopupMenuRectangle_0")
            basicPopupMenuPaintable <- (JR.send(this, "jm_getOpenMenuPaintable_0"))
            JR.send(basicPopupMenuPaintable, "jm_init_1", popupMenuRectangle)
            if (!JR.same(JR.send(this, "jm_getPopupMenuInputProcessor_0"), NoMenuInputProcessor.jm_getInstance_0())) {
                popupMenuInputProcessor <- (JR.send(this, "jm_getPopupMenuInputProcessor_0"))
                JR.send(popupMenuInputProcessor, "jm_init_1", popupMenuRectangle)
            }
            this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateMeasurement_1", AllBinaryGameCanvas.jvm_updateMeasurement_1)

AllBinaryGameCanvas.jvm_getInGameMenuBehavior_0 <- function(this) {
        return(InGameMenuBehavior.jm_getInstance_0())
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getInGameMenuBehavior_0", AllBinaryGameCanvas.jvm_getInGameMenuBehavior_0)

AllBinaryGameCanvas.jvm_setCurrentThread_0 <- function(this) {
        if (J2MEUtil.jm_isHTML_0()) {
            JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_setCurrentThreadFake_0")
        } else {
            JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_setCurrentThread_0")
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setCurrentThread_0", AllBinaryGameCanvas.jvm_setCurrentThread_0)

AllBinaryGameCanvas.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_onEvent_1", AllBinaryGameCanvas.jvm_onEvent_1)

AllBinaryGameCanvas.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.toString(DisplayInfoSingleton.jm_getInstance_0()))), this, JR.get(this$canvasStrings, "UPDATE_MEASUREMENT"))
            this$myFontProcessor <- this$updateMyFontProcessor
            JR.send(this$menuBehavior, "jm_onDisplayChangeEvent_2", this, displayChangeEvent)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_onDisplayChangeEvent_1", AllBinaryGameCanvas.jvm_onDisplayChangeEvent_1)

AllBinaryGameCanvas.jvm_updateMenuFromEvent_1 <- function(this, displayChangeEvent) {
        formType <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
        rectangle <- JR.send(this$formUtil, "jm_createFormRectangle_0")
        JR.send(this$menuForm, "jm_init_2", rectangle, formType)
        if (!JR.same(this$currentTouchInputFactory, NoButtonsTouchInputFactory.jm_getInstance_0())) {
            JR.send(this$touchButtonFactory, "jm_toggle_2", JR.send(this, "jm_isPaused_0"), JR.send(this$currentTouchInputFactory, "jm_getList_0"))
        }
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateMenuFromEvent_1", AllBinaryGameCanvas.jvm_updateMenuFromEvent_1)

AllBinaryGameCanvas.jvm_processSleep_0 <- function(this) {
        JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_processSleep_0")
        if (AllBinaryMediaManager.jm_update_0()) {
            if (!JR.send(this$primaryPlayerQueue, "jm_process_0")) {
                JR.send(this$secondaryPlayerQueue, "jm_process_0")
            }
        }
        if (JR.send(this$menuInputProcessor, "jm_processInputList_0") != JR.i32(-1)) {
            JR.send(this$runnableCanvasRefreshHelper, "jm_process_0")
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processSleep_0", AllBinaryGameCanvas.jvm_processSleep_0)

AllBinaryGameCanvas.jvm_initPopupMenu_0 <- function(this) {
        if (JR.same(this$popupMenuInputProcessor, NoMenuInputProcessor.jm_getInstance_0())) {
            features <- Features.jm_getInstance_0()
            popupMenuRectangle <- JR.send(this$myFormUtil, "jm_getPopupMenuRectangle_0")
            if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "TOUCH_ENABLED"))) {
                JR.send(this, "jm_setOpenMenuPaintable_1", BasicPopupMenuPaintable.jnew_3(popupMenuRectangle, JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0")))
                JR.send(this, "jm_setPopupMenuInputProcessor_1", PopupMenuInputProcessor.jnew_4(BasicArrayListD.jnew_0(), JR.i32(-1), this, popupMenuRectangle))
            }
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initPopupMenu_0", AllBinaryGameCanvas.jvm_initPopupMenu_0)

AllBinaryGameCanvas.jvm_initMenu_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$menuBehavior, "jm_initMenu_1", this)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "initMenu", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initMenu_0", AllBinaryGameCanvas.jvm_initMenu_0)

AllBinaryGameCanvas.jvm_initMenu2_0 <- function(this) {
        JR.send(this, "jm_closeMenu_0")
        formType <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
        gameLimitedCommandTextItemArrayFactory <- GameLimitedCommandTextItemArrayFactory.jm_getInstance_0()
        commandTextItemArrayFactory <- JR.send(gameLimitedCommandTextItemArrayFactory, "jm_getCommandTextItemArrayFactory_0")
        items <- JR.send(commandTextItemArrayFactory, "jm_getInstance_3", JR.send(this, "jm_getCommandStack_0"), JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0"))
        rectangle <- JR.send(this$formUtil, "jm_createFormRectangle_0")
        JR.send(this, "jm_setMenuForm_1", CommandCurrentSelectionFormFactory.jm_getInstance_8(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), items, rectangle, formType, 25, FALSE, JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0")))
        scrollSelectionForm <- JR.send(this, "jm_getMenuForm_0")
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "TOUCH_ENABLED"))) {
            this$mainMenuInputProcessor <- PopupCommandFormInputProcessor.jnew_5(BasicArrayListD.jnew_0(), JR.i32(-1), this, scrollSelectionForm, JR.send(this, "jm_getPopupMenuInputProcessor_0"))
        } else {
            invisible(NULL)
        }
        JR.send(this, "jm_setMenuInputProcessor_1", JR.send(this, "jm_getPopupMenuInputProcessor_0"))
        if (!JR.same(scrollSelectionForm, ScrollSelectionFormNoneFactory.jm_getInstance_0())) {
            JR.send(this, "jm_setFormPaintable_1", FormPaintable.jnew_1(scrollSelectionForm))
        } else {
            invisible(NULL)
        }
        JR.send(this, "jm_closeMenu_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initMenu2_0", AllBinaryGameCanvas.jvm_initMenu2_0)

AllBinaryGameCanvas.jvm_updateMenu_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$menuBehavior, "jm_updateMenu_1", this)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "initMenu", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateMenu_0", AllBinaryGameCanvas.jvm_updateMenu_0)

AllBinaryGameCanvas.jvm_updateMenu2_0 <- function(this) {
        scrollSelectionForm <- JR.send(this, "jm_getMenuForm_0")
        JR.send(scrollSelectionForm, "jm_deleteAll_0")
        gameLimitedCommandTextItemArrayFactory <- GameLimitedCommandTextItemArrayFactory.jm_getInstance_0()
        commandTextItemArrayFactory <- JR.send(gameLimitedCommandTextItemArrayFactory, "jm_getCommandTextItemArrayFactory_0")
        items <- JR.send(commandTextItemArrayFactory, "jm_getInstance_3", JR.send(this, "jm_getCommandStack_0"), JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0"))
        size <- JR.alength(items)
        {
            index <- 0
            while (index < size) {
            JR.send(scrollSelectionForm, "jm_append_1", JR.aget(items, index))
                index <- JR.i32(index + 1)
            }
        }
        formType <- JR.send(FormTypeFactory.jm_getInstance_0(), "jm_getFormType_0")
        rectangle <- JR.send(this$formUtil, "jm_createFormRectangle_0")
        JR.send(scrollSelectionForm, "jm_init_2", rectangle, formType)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateMenu2_0", AllBinaryGameCanvas.jvm_updateMenu2_0)

AllBinaryGameCanvas.jvm_pause_0 <- function(this) {
        JR.send(this$gameBehavior, "jm_pause_1", this)
        JR.send(this, "jm_closeMenu_0")
        JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_pause_0")
        JR.send(this$touchButtonFactory, "jm_toggle_2", JR.send(this, "jm_isPaused_0"), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
        JR.send(this$tsUtil, "jm_gc_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_pause_0", AllBinaryGameCanvas.jvm_pause_0)

AllBinaryGameCanvas.jvm_unPause_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$gameStrings, "UNPAUSE"))
        JR.send(this, "jm_closeMenu_0")
        JR.send(this$tsUtil, "jm_gc_0")
        JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_unPause_0")
        JR.send(this$touchButtonFactory, "jm_toggle_2", JR.send(this, "jm_isPaused_0"), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
        JR.send(this$gameBehavior, "jm_unPause_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_unPause_0", AllBinaryGameCanvas.jvm_unPause_0)

AllBinaryGameCanvas.jvm_isPausable_0 <- function(this) {
        if (JR.same(JR.send(CurrentDisplayableFactory.jm_getInstance_0(), "jm_getUsedRunnable_0"), NullWaitGameRunnable.jm_getInstance_0())) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isPausable_0", AllBinaryGameCanvas.jvm_isPausable_0)

AllBinaryGameCanvas.jvm_popupMenu_0 <- function(this) {
        JR.send(this$menuBehavior, "jm_popupMenu_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_popupMenu_0", AllBinaryGameCanvas.jvm_popupMenu_0)

AllBinaryGameCanvas.jvm_popupMenu2_0 <- function(this) {
        JR.send(this$primaryPlayerQueue, "jm_add_1", SelectSound.jm_getInstance_0())
        JR.send(this, "jm_setMenuPaintable_1", JR.send(this, "jm_getFormPaintable_0"))
        JR.send(this, "jm_setMenuInputProcessor_1", this$mainMenuInputProcessor)
        JR.send(this$basicMotionGesturesHandler, "jm_addListenerInterface_1", this$mainMenuInputProcessor)
        JR.send(this$gameKeyEventHandler, "jm_addListener_1", this$mainMenuInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_popupMenu2_0", AllBinaryGameCanvas.jvm_popupMenu2_0)

AllBinaryGameCanvas.jvm_toggleMenu_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$gameStrings, "TOGGLE_MENU"))
        if (JR.same(JR.send(this, "jm_getMenuPaintable_0"), JR.send(this, "jm_getOpenMenuPaintable_0"))) {
            JR.send(this, "jm_pause_0")
            JR.send(this, "jm_updateMenu_0")
            JR.send(this, "jm_popupMenu_0")
        } else if (JR.same(JR.send(this, "jm_getMenuPaintable_0"), JR.send(this, "jm_getFormPaintable_0"))) {
            JR.send(this$primaryPlayerQueue, "jm_add_1", SelectSound.jm_getInstance_0())
            JR.send(this, "jm_unPause_0")
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_toggleMenu_0", AllBinaryGameCanvas.jvm_toggleMenu_0)

AllBinaryGameCanvas.jvm_closeMenu_0 <- function(this) {
        JR.send(this$menuBehavior, "jm_closeMenu_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_closeMenu_0", AllBinaryGameCanvas.jvm_closeMenu_0)

AllBinaryGameCanvas.jvm_closeMenu2_0 <- function(this) {
        JR.send(this, "jm_setMenuPaintable_1", JR.send(this, "jm_getOpenMenuPaintable_0"))
        JR.send(this$basicMotionGesturesHandler, "jm_removeListener_1", this$mainMenuInputProcessor)
        JR.send(this$gameKeyEventHandler, "jm_removeListener_1", this$mainMenuInputProcessor)
        JR.send(this, "jm_setMenuInputProcessor_1", JR.send(this, "jm_getPopupMenuInputProcessor_0"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_closeMenu2_0", AllBinaryGameCanvas.jvm_closeMenu2_0)

AllBinaryGameCanvas.jvm_open_0 <- function(this) {
        JR.send(this$basicMotionGesturesHandler, "jm_addListenerInterface_1", this$menuInputProcessor)
        JR.send(this$gameKeyEventHandler, "jm_addListener_1", this$menuInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_open_0", AllBinaryGameCanvas.jvm_open_0)

AllBinaryGameCanvas.jvm_close_0 <- function(this) {
        JR.send(this$basicMotionGesturesHandler, "jm_removeListener_1", this$menuInputProcessor)
        JR.send(this$gameKeyEventHandler, "jm_removeListener_1", this$menuInputProcessor)
        JR.send(this$primaryPlayerQueue, "jm_clear_0")
        JR.send(this$secondaryPlayerQueue, "jm_clear_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_close_0", AllBinaryGameCanvas.jvm_close_0)

AllBinaryGameCanvas.jvm_processorInit_0 <- function(this) {
        JR.send(this, "jm_setMainStateProcessor_1", Processor.jm_getInstance_0())
        JR.send(this, "jm_setProcessGameProcessorInit_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processorInit_0", AllBinaryGameCanvas.jvm_processorInit_0)

AllBinaryGameCanvas.jvm_setProcessGameProcessorInit_0 <- function(this) {
        JR.send(this, "jm_setProcessGameProcessor_1", GameProcessor.jnew_1(this))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setProcessGameProcessorInit_0", AllBinaryGameCanvas.jvm_setProcessGameProcessorInit_0)

AllBinaryGameCanvas.jvm_initSpecialPaint_0 <- function(this) {
        JR.send(this$menuBehavior, "jm_initSpecialPaint_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initSpecialPaint_0", AllBinaryGameCanvas.jvm_initSpecialPaint_0)

AllBinaryGameCanvas.jvm_init_2 <- function(this, gameLayerManager, buffered) {
        JR.send(this$gameStateTimeHelper, "jm_setStartTimeTNT_0")
        JR.send(this, "jm_setHighScoreSubmitted_1", FALSE)
        JR.send(this, "jm_setLayerManager_1", gameLayerManager)
        if (!buffered) {
            BUFF_MESSAGE <- "XXX Not Buffering Causes Concurrency Issues XXX"
            JR.send(this$logUtil, "jm_putF_3", BUFF_MESSAGE, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        } else {
            JR.throw(Exception.jnew_1("Buffering is disabled"))
        }
        JR.send(this, "jm_setGameInputProcessor_1", Processor.jm_getInstance_0())
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "CHEATING"))) {
            this$isCheating <- TRUE
            this$cheatProcessor <- CheatGameInputProcessor.jnew_1(this)
            JR.send(this$gameKeyEventHandler, "jm_addListener_1", this$cheatProcessor)
        } else {
            this$isCheating <- FALSE
            this$cheatProcessor <- NoPlayerGameInput.jm_getInstance_0()
        }
        this$realEndGameProcessor <- EndGameProcessor.jnew_1(this)
        JR.send(this, "jm_setEndGameProcessor_1", Processor.jm_getInstance_0())
        this$realStartIntermissionProcessor <- StartIntermissionProcessor.jnew_1(this)
        this$startIntermissionProcessor <- Processor.jm_getInstance_0()
        JR.send(this, "jm_setEndGameStatePaintable_1", EndGamePaintable.jnew_1(this))
        JR.send(this, "jm_setEndGamePaintable_1", NullPaintable.jm_getInstance_0())
        JR.send(this, "jm_setIntermissionPaintable_1", NullPaintable.jm_getInstance_0())
        JR.send(JR.send(this, "jm_getStartIntermissionInterface_0"), "jm_setListener_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_init_2", AllBinaryGameCanvas.jvm_init_2)

AllBinaryGameCanvas.jvm_notifyIntermission_1 <- function(this, enable) {
        if (enable) {
            this$startIntermissionProcessor <- this$realStartIntermissionProcessor
        } else {
            this$startIntermissionProcessor <- Processor.jm_getInstance_0()
        }
        if (enable) {
            JR.send(this, "jm_setIntermissionPaintable_1", JR.send(this, "jm_getStartIntermissionPaintable_0"))
        } else {
            JR.send(this, "jm_setIntermissionPaintable_1", NullPaintable.jm_getInstance_0())
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_notifyIntermission_1", AllBinaryGameCanvas.jvm_notifyIntermission_1)

AllBinaryGameCanvas.jvm_mediaInit_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_mediaInit_0", AllBinaryGameCanvas.jvm_mediaInit_0)

AllBinaryGameCanvas.jvm_initConfigurable_1 <- function(this, abeClientInformation) {
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Setting Configurables")
        JR.send(GameInitializationUtil.jm_getInstance_0(), "jm_initGame_3", abeClientInformation, this, this$gameInitializationInterfaceFactoryInterface)
        gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
        changedGameFeatureListener <- ChangedGameFeatureListener.jm_getInstance_0()
        if (JR.send(changedGameFeatureListener, "jm_isChangedFeature_1", JR.get(gameFeatureFactory, "SOUND"))) {
            features <- Features.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Sound Changing To: "), "jm_appendboolean_1", JR.send(features, "jm_isFeature_1", JR.get(gameFeatureFactory, "SOUND")))), this, "initConfigurable")
            JR.send(this, "jm_mediaInit_0")
            JR.send(changedGameFeatureListener, "jm_remove_1", JR.get(gameFeatureFactory, "SOUND"))
        }
        sensorFeatureFactory <- SensorFeatureFactory.jm_getInstance_0()
        if (JR.send(changedGameFeatureListener, "jm_isChangedFeature_1", JR.get(sensorFeatureFactory, "ORIENTATION_SENSORS")) || JR.send(changedGameFeatureListener, "jm_isChangedFeature_1", JR.get(sensorFeatureFactory, "NO_ORIENTATION")) || JR.send(changedGameFeatureListener, "jm_isChangedFeature_1", JR.get(sensorFeatureFactory, "SIMULATED_ORIENTATION_SENSORS"))) {
            JR.send(changedGameFeatureListener, "jm_remove_1", JR.get(sensorFeatureFactory, "NO_ORIENTATION"))
            JR.send(changedGameFeatureListener, "jm_remove_1", JR.get(sensorFeatureFactory, "ORIENTATION_SENSORS"))
            JR.send(changedGameFeatureListener, "jm_remove_1", JR.get(sensorFeatureFactory, "SIMULATED_ORIENTATION_SENSORS"))
        }
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        JR.send(this, "jm_loadResourceLoadingLevel_1", JR.get(resourceLoadingLevelFactory, "LOAD_GAME"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initConfigurable_1", AllBinaryGameCanvas.jvm_initConfigurable_1)

AllBinaryGameCanvas.jvm_initApp_1 <- function(this, abeClientInformation) {
        JR.send(this, "jm_initConfigurable_1", abeClientInformation)
        JR.send(this, "jm_processorInit_0")
        JR.send(this$sensorGameUpdateProcessor, "jm_process_1", this$gameLayerManager)
        JR.send(this$sensorGameUpdateProcessor, "jm_sendNotifications_1", this$gameLayerManager)
        JR.send(this, "jm_initTouch_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initApp_1", AllBinaryGameCanvas.jvm_initApp_1)

AllBinaryGameCanvas.jvm_initTouch_0 <- function(this) {
        gameInitializedEvent <- JR.get(GameInitializationUtil.jm_getInstance_0(), "EVENT")
        resourceLoadingLevelFactory <- ResourceLoadingLevelFactory.jm_getInstance_0()
        JR.send(gameInitializedEvent, "jm_setResourceLoadingLevel_1", JR.get(resourceLoadingLevelFactory, "LOAD_TOUCH"))
        JR.send(GameInitializedEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameInitializedEvent)
        JR.send(this$touchButtonFactory, "jm_defaultList_0")
        JR.send(this, "jm_updateTouch_0")
        JR.send(this, "jm_postInitTouch_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initTouch_0", AllBinaryGameCanvas.jvm_initTouch_0)

AllBinaryGameCanvas.jvm_updateCurrentTouchInputFactory_1 <- function(this, nextTouchInput) {
        if (!JR.same(nextTouchInput, this$currentTouchInputFactory)) {
            this$currentTouchInputFactory <- nextTouchInput
            PreLogUtil.jm_put_3(JR.toString(this$currentTouchInputFactory), this, JR.get(this$gameInputStrings, "UDPATE_CURRENT_TOUCH_INPUT_FACTORY"))
            JR.send(this$touchButtonFactory, "jm_toggle_2", JR.send(this, "jm_isPaused_0"), JR.send(this$currentTouchInputFactory, "jm_getList_0"))
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateCurrentTouchInputFactory_1", AllBinaryGameCanvas.jvm_updateCurrentTouchInputFactory_1)

AllBinaryGameCanvas.jvm_updateTouch_0 <- function(this) {
        JR.send(this$gameBehavior, "jm_updateTouch_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateTouch_0", AllBinaryGameCanvas.jvm_updateTouch_0)

AllBinaryGameCanvas.jvm_updateTouch2_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "AUTO_HIDE_SHOW_SCREEN_BUTTONS"))) {
            if (JR.i32(JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getCurrentLevel_0") - JR.send(this, "jm_getStartLevel_0")) == 1) {
                JR.send(this, "jm_setTouchPaintableP_1", NullPaintable.jm_getInstance_0())
            }
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateTouch2_0", AllBinaryGameCanvas.jvm_updateTouch2_0)

AllBinaryGameCanvas.jvm_postInitTouch_0 <- function(this) {
        JR.send(this, "jm_setTouchButtonsPaintable_1", TouchButtonsPaintableFactory.jm_getInstance_1(JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0")))
        JR.send(this, "jm_updateScreenButtonPaintable_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_postInitTouch_0", AllBinaryGameCanvas.jvm_postInitTouch_0)

AllBinaryGameCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommands_0")
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_initCommands_1", AllBinaryGameCanvas.jvm_initCommands_1)

AllBinaryGameCanvas.jvm_addCommands_0 <- function(this) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        myCommandsFactory <- MyCommandsFactory.jm_getInstance_0()
        if (!JR.same(DebugFactory.jm_getInstance_0(), NoDebug.jm_getInstance_0())) {
            JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "START_TRACE"))
        }
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "RESTART_COMMAND"))
        JR.send(this, "jm_addCommand_1", JR.get(myCommandsFactory, "PAUSE_COMMAND"))
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "QUIT_COMMAND"))
        isOverScan <- JR.send(JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0"), "jm_isOverScan_0")
        if (J2MEUtil.jm_isHTML_0()) {
            invisible(NULL)
        } else if (SWTUtil.jstatic_isSWT()) {
            invisible(NULL)
        } else if (!isOverScan) {
            if (JR.send(TouchScreenFactory.jm_getInstance_0(), "jm_isTouch_0") && JR.send(InGameFeatures.jnew_0(), "jm_isAny_0")) {
                JR.send(this, "jm_addCommand_1", InGameOptionsForm.jstatic_DISPLAY())
            }
            JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "SAVE"))
            JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "DISPLAY_LOAD_FORM"))
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_addCommands_0", AllBinaryGameCanvas.jvm_addCommands_0)

AllBinaryGameCanvas.jvm_itemStateChanged_1 <- function(this, item) {
        jcaught1 <- tryCatch({
            itemLabel <- JR.send(item, "jm_getLabel_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonLabels, "ITEM_LABEL")), "jm_append_1", itemLabel)), this, "itemStateChanged")
            if (JR.instanceOf(item, ChoiceGroup.jclass)) {
                gameFeatureUtil <- GameFeatureUtil.jm_getInstance_0()
                if (JR.send(gameFeatureUtil, "jm_isExclusive_1", itemLabel)) {
                    JR.send(gameFeatureUtil, "jm_updateExclusiveForChoiceGroup_1", item)
                } else {
                    JR.send(gameFeatureUtil, "jm_updateMultiple_1", item)
                }
            }
            JR.send(this$sensorGameUpdateProcessor, "jm_process_1", this$gameLayerManager)
            JR.send(this, "jm_updateTouch_0")
            JR.send(this, "jm_updateScreenButtonPaintable_0")
            JR.send(this$sensorGameUpdateProcessor, "jm_sendNotifications_1", this$gameLayerManager)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "itemStateChanged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_itemStateChanged_1", AllBinaryGameCanvas.jvm_itemStateChanged_1)

AllBinaryGameCanvas.jvm_updateScreenButtonPaintable_0 <- function(this) {
        JR.send(this$gameBehavior, "jm_updateScreenButtonPaintable_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateScreenButtonPaintable_0", AllBinaryGameCanvas.jvm_updateScreenButtonPaintable_0)

AllBinaryGameCanvas.jvm_updateScreenButtonPaintable2_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "AUTO_HIDE_SHOW_SCREEN_BUTTONS"))) {
            JR.send(this, "jm_setTouchPaintableP_1", JR.send(this, "jm_getTouchButtonsPaintable_0"))
            JR.send(this, "jm_setStartLevel_1", JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getCurrentLevel_0"))
        } else if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "SHOW_SCREEN_BUTTONS"))) {
            JR.send(this, "jm_setTouchPaintableP_1", JR.send(this, "jm_getTouchButtonsPaintable_0"))
        } else if (JR.send(features, "jm_isFeature_1", JR.get(this$touchFeatureFactory, "HIDE_SCREEN_BUTTONS"))) {
            JR.send(this, "jm_setTouchPaintableP_1", NullPaintable.jm_getInstance_0())
        } else {
            JR.send(this, "jm_setTouchPaintableP_1", NullPaintable.jm_getInstance_0())
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateScreenButtonPaintable2_0", AllBinaryGameCanvas.jvm_updateScreenButtonPaintable2_0)

AllBinaryGameCanvas.jvm_getLayerManager_0 <- function(this) {
        return(this$gameLayerManager)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getLayerManager_0", AllBinaryGameCanvas.jvm_getLayerManager_0)

AllBinaryGameCanvas.jvm_setLayerManager_1 <- function(this, layerManager) {
        this$gameLayerManager <- layerManager
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setLayerManager_1", AllBinaryGameCanvas.jvm_setLayerManager_1)

AllBinaryGameCanvas.jvm_isGameOver_0 <- function(this) {
        return(this$gameOver)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isGameOver_0", AllBinaryGameCanvas.jvm_isGameOver_0)

AllBinaryGameCanvas.jvm_setGameOver_1 <- function(this, gameOver) {
        this$gameOver <- gameOver
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setGameOver_1", AllBinaryGameCanvas.jvm_setGameOver_1)

AllBinaryGameCanvas.jvm_processGameOver_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.get(this$commonStrings, "START"), this, JR.get(this$gameStrings, "SET_GAME_OVER"))
        JR.send(this, "jm_setGameOver_1", TRUE)
        JR.send(this, "jm_removePauseCommand_0")
        JR.send(this, "jm_setGameState_1", JR.get(this$gameStateFactory, "SHOW_END_RESULT_GAME_STATE"))
        JR.send(this, "jm_setEndGamePaintable_1", JR.send(this, "jm_getEndGameStatePaintable_0"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processGameOver_0", AllBinaryGameCanvas.jvm_processGameOver_0)

AllBinaryGameCanvas.jvm_isHighScoreSubmitted_0 <- function(this) {
        return(this$highScoreSubmitted)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isHighScoreSubmitted_0", AllBinaryGameCanvas.jvm_isHighScoreSubmitted_0)

AllBinaryGameCanvas.jvm_setHighScoreSubmitted_1 <- function(this, highScoreSubmitted) {
        this$highScoreSubmitted <- highScoreSubmitted
        if (highScoreSubmitted) {
            JR.send(this$highScoresHelper, "jm_setSelectedHighScores_1", NullHighScoresSingletonFactory.jm_getInstance_0())
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "isHighScoreSubmitted: "), "jm_appendboolean_1", highScoreSubmitted)), this, "setHighScoreSubmitted")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setHighScoreSubmitted_1", AllBinaryGameCanvas.jvm_setHighScoreSubmitted_1)

AllBinaryGameCanvas.jvm_getGameState_0 <- function(this) {
        return(this$gameState)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getGameState_0", AllBinaryGameCanvas.jvm_getGameState_0)

AllBinaryGameCanvas.jvm_setGameState_1 <- function(this, gameState) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameStrings, "GAME_STATE")), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", gameState))), this, JR.get(this$gameStrings, "SET_GAME_STATE"))
        this$gameState <- gameState
        JR.send(this$gameStateTimeHelper, "jm_setStartTimeTNT_0")
        JR.send(this, "jm_updateEndGameProcessor_0")
        JR.send(this, "jm_updateGameKeyEventProcessor_0")
        JR.send(this$gameBehavior, "jm_setGameState_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setGameState_1", AllBinaryGameCanvas.jvm_setGameState_1)

AllBinaryGameCanvas.jvm_updateGameState_0 <- function(this) {
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(gameAdState, "jm_processAdState_2", this$gameState, JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getGameType_0"))
        if (!JR.same(this$gameState, JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))) {
            JR.send(gameAdState, "jm_processPageAdState_0")
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateGameState_0", AllBinaryGameCanvas.jvm_updateGameState_0)

AllBinaryGameCanvas.jvm_updateGameKeyEventProcessor_0 <- function(this) {
        if (!JR.same(JR.send(this, "jm_getGameState_0"), JR.get(this$gameStateFactory, "PLAYING_GAME_STATE")) || this$isCheating) {
            invisible(NULL)
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateGameKeyEventProcessor_0", AllBinaryGameCanvas.jvm_updateGameKeyEventProcessor_0)

AllBinaryGameCanvas.jvm_removeAllGameKeyInputListenersOnBuild_0 <- function(this) {
        JR.send(this, "jm_removeAllGameKeyInputListeners_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_removeAllGameKeyInputListenersOnBuild_0", AllBinaryGameCanvas.jvm_removeAllGameKeyInputListenersOnBuild_0)

AllBinaryGameCanvas.jvm_removeAllGameKeyInputListeners_0 <- function(this) {
        JR.send(this$gameBehavior, "jm_removeAllGameKeyInputListeners_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_removeAllGameKeyInputListeners_0", AllBinaryGameCanvas.jvm_removeAllGameKeyInputListeners_0)

AllBinaryGameCanvas.jvm_removeAllGameKeyInputListeners2_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", "Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners")
        {
            index <- JR.i32(JR.send(this$localPlayerGameInputList, "jm_size_0") - 1)
            while (index >= 0) {
            playerGameInput <- JR.send(this$localPlayerGameInputList, "jm_get_1", index)
            JR.send(this, "jm_removeKeyInputListener_1", playerGameInput)
            JR.send(playerGameInput, "jm_removeNonAIInputGameKeyEvents_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_removeAllGameKeyInputListeners2_0", AllBinaryGameCanvas.jvm_removeAllGameKeyInputListeners2_0)

AllBinaryGameCanvas.jvm_removeKeyInputListener_1 <- function(this, playerGameInput) {
        JR.send(this$gameKeyEventHandler, "jm_removeListener_1", playerGameInput)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_removeKeyInputListener_1", AllBinaryGameCanvas.jvm_removeKeyInputListener_1)

AllBinaryGameCanvas.jvm_updateEndGameProcessor_0 <- function(this) {
        JR.send(this$gameBehavior, "jm_updateEndGameProcessor_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateEndGameProcessor_0", AllBinaryGameCanvas.jvm_updateEndGameProcessor_0)

AllBinaryGameCanvas.jvm_updateEndGameProcessor2_0 <- function(this) {
        if (JR.same(JR.send(this, "jm_getGameState_0"), JR.get(this$gameStateFactory, "SHOW_END_RESULT_GAME_STATE")) || JR.same(JR.send(this, "jm_getGameState_0"), JR.get(this$gameStateFactory, "SHOW_HIGH_SCORE_GAME_STATE"))) {
            JR.send(this, "jm_setEndGameProcessor_1", this$realEndGameProcessor)
        } else {
            JR.send(this, "jm_setEndGameProcessor_1", Processor.jm_getInstance_0())
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateEndGameProcessor2_0", AllBinaryGameCanvas.jvm_updateEndGameProcessor2_0)

AllBinaryGameCanvas.jvm_buildGameInit_1 <- function(this, isPortion) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_buildGameInit_1", AllBinaryGameCanvas.jvm_buildGameInit_1)

AllBinaryGameCanvas.jvm_cleanupGame_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CLEANUP"))
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_addNormalPortion_2", 10, "Cleaning Up")
        JR.send(this$primaryPlayerQueue, "jm_clear_0")
        JR.send(this$secondaryPlayerQueue, "jm_clear_0")
        JR.send(GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0(), "jm_clear_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_cleanupGame_0", AllBinaryGameCanvas.jvm_cleanupGame_0)

AllBinaryGameCanvas.jvm_loadResourceLoadingLevel_1 <- function(this, resourceLoadingLevel) {
        gameInitializedEvent <- JR.get(GameInitializationUtil.jm_getInstance_0(), "EVENT")
        JR.send(gameInitializedEvent, "jm_setResourceLoadingLevel_1", resourceLoadingLevel)
        JR.send(GameInitializedEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameInitializedEvent)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_loadResourceLoadingLevel_1", AllBinaryGameCanvas.jvm_loadResourceLoadingLevel_1)

AllBinaryGameCanvas.jvm_loadResources_1 <- function(this, level) {
        gameInitializedEvent <- JR.get(GameInitializationUtil.jm_getInstance_0(), "EVENT")
        JR.send(gameInitializedEvent, "jm_setLevel_1", level)
        JR.send(GameInitializedEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameInitializedEvent)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_loadResources_1", AllBinaryGameCanvas.jvm_loadResources_1)

AllBinaryGameCanvas.jvm_updateColor_0 <- function(this) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_updateColor_0", AllBinaryGameCanvas.jvm_updateColor_0)

AllBinaryGameCanvas.jvm_buildGame_1 <- function(this, portion) {
        JR.send(this$screenCapture, "jm_endRecording_0")
        JR.send(this$screenCapture, "jm_startRecording_0")
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        features <- Features.jm_getInstance_0()
        JR.send(progressCanvas, "jm_addNormalPortion_2", portion, "Generic Build")
        JR.send(this, "jm_removeAllGameKeyInputListenersOnBuild_0")
        JR.send(this, "jm_updateTouch_0")
        JR.send(progressCanvas, "jm_addNormalPortion_2", portion, "High Scores")
        JR.send(this$highScoresFactoryInterface, "jm_fetchHighScores_2", JR.send(this$gameLayerManager, "jm_getGameInfo_0"), this$highScoresHelper)
        JR.send(this, "jm_setHighScoresPaintable_1", NullPaintable.jm_getInstance_0())
        JR.send(progressCanvas, "jm_addNormalPortion_2", portion, "Finishing.")
        JR.send(JR.send(this, "jm_getEndGameInfoP_0"), "jm_update_2", JR.send(JR.send(this, "jm_getLayerManager_0"), "jm_getGameInfo_0"), this)
        this$isSingleKeyRepeatableProcessing <- JR.send(features, "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS"))
        JR.send(this, "jm_setGameOver_1", FALSE)
        JR.send(progressCanvas, "jm_addNormalPortion_2", portion, "Finishing..")
        JR.send(this, "jm_updateColor_0")
        JR.send(JR.send(this, "jm_getStartIntermissionPaintable_0"), "jm_update_0")
        if (!JR.send(this, "jm_isRunningInAnotherThread_0")) {
            return(invisible(NULL))
        }
        JR.send(progressCanvas, "jm_addNormalPortion_2", portion, "Finishing...")
        if (JR.send(this, "jm_isMainCanvas_0") || !JR.send(this, "jm_isInitialized_0")) {
            if (JR.send(features, "jm_isFeature_1", JR.get(MainFeatureFactory.jm_getInstance_0(), "LOAD_ONDEMAND"))) {
                if (!is.null(JR.send(this, "jm_getCustomCommandListener_0"))) {
                    JR.send(progressCanvas, "jm_end_0")
                }
            } else {
                JR.send(progressCanvas, "jm_end_0")
            }
            JR.send(this, "jm_setInitialized_1", TRUE)
        }
        if (JR.same(JR.send(this, "jm_getCustomCommandListener_0"), NullCommandListener.jstatic_NULL_COMMAND_LISTENER())) {
            JR.send(this$logUtil, "jm_putF_3", "Show Game Paintable in DemoCanvas Thread", this, this$BUILD_GAME)
            JR.send(this$gameCanvasStartListener, "jm_showGamePaintable_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "No GameCanvasStartListener", this, this$BUILD_GAME)
        }
        JR.send(this$colorFillPaintable, "jm_setBasicColorP_1", JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"))
        JR.send(this$gameBehavior, "jm_buildGame_1", this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_buildGame_1", AllBinaryGameCanvas.jvm_buildGame_1)

AllBinaryGameCanvas.jvm_buildGame2_0 <- function(this) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "ENABLE_PLAYER_GAME_INPUTS")), "jm_appendint_1", JR.send(this$localPlayerGameInputList, "jm_size_0"))), this, this$BUILD_GAME)
        playerGameInput <- NULL
        {
            index <- JR.i32(JR.send(this$localPlayerGameInputList, "jm_size_0") - 1)
            while (index >= 0) {
            playerGameInput <- JR.send(this$localPlayerGameInputList, "jm_get_1", index)
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$gameInputStrings, "ENABLE_PLAYER_GAME_INPUT")), "jm_append_1", JR.toString(playerGameInput))), this, this$BUILD_GAME)
            JR.send(playerGameInput, "jm_removeNonAIInputGameKeyEvents_0")
            JR.send(this, "jm_addKeyInputListener_1", playerGameInput)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_buildGame2_0", AllBinaryGameCanvas.jvm_buildGame2_0)

AllBinaryGameCanvas.jvm_addKeyInputListener_1 <- function(this, playerGameInput) {
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_addListenerForPlayer_2", playerGameInput, JR.send(playerGameInput, "jm_getPlayerInputId_0"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_addKeyInputListener_1", AllBinaryGameCanvas.jvm_addKeyInputListener_1)

AllBinaryGameCanvas.jvm_setGameCanvasStartListener_1 <- function(this, gameCanvasStartListener) {
        this$gameCanvasStartListener <- gameCanvasStartListener
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setGameCanvasStartListener_1", AllBinaryGameCanvas.jvm_setGameCanvasStartListener_1)

AllBinaryGameCanvas.jvm_loadState_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "LOAD"))
        hashtable <- JR.send(this, "jm_getLoadStateHashtable_0")
        if (!is.null(hashtable) && JR.send(hashtable, "jm_size_0") > 0) {
            levelAsString <- JR.send(hashtable, "jm_get_1", GameInfo.jstatic_LEVEL_NAME())
            level <- JR.send(Integer.jm_valueOf_1(levelAsString), "jm_intValue_0")
            gameInfo <- JR.send(this$gameLayerManager, "jm_getGameInfo_0")
            JR.send(gameInfo, "jm_setCurrentLevel_1", level)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_loadState_0", AllBinaryGameCanvas.jvm_loadState_0)

AllBinaryGameCanvas.jvm_getLoadStateHashtable_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonLabels, "START_LABEL")), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$hashtable))), this, "getLoadStateHashtable")
        return(this$hashtable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getLoadStateHashtable_0", AllBinaryGameCanvas.jvm_getLoadStateHashtable_0)

AllBinaryGameCanvas.jvm_setLoadStateHashtable_1 <- function(this, hashtable) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonLabels, "START_LABEL")), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", hashtable))), this, "setLoadStateHashtable")
        this$hashtable <- hashtable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setLoadStateHashtable_1", AllBinaryGameCanvas.jvm_setLoadStateHashtable_1)

AllBinaryGameCanvas.jvm_getCurrentStateHashtable_0 <- function(this) {
        hashtable <- JR.send(this$stdUtil, "jm_createHashtable_0")
        level <- JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getCurrentLevel_0")
        JR.send(hashtable, "jm_put_2", JR.toString(GameInfo.jstatic_LEVEL_NAME()), JR.str(level))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "End: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", hashtable))), this, "getCurrentStateHashtable")
        return(hashtable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getCurrentStateHashtable_0", AllBinaryGameCanvas.jvm_getCurrentStateHashtable_0)

AllBinaryGameCanvas.jvm_paintGameOver_1 <- function(this, graphics) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_paintGameOver_1", AllBinaryGameCanvas.jvm_paintGameOver_1)

AllBinaryGameCanvas.jvm_draw_1 <- function(this, graphics) {
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0"))
        JR.send(this$gameSpecificPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_draw_1", AllBinaryGameCanvas.jvm_draw_1)

AllBinaryGameCanvas.jvm_clear_1 <- function(this, graphics) {
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_clear_1", AllBinaryGameCanvas.jvm_clear_1)

AllBinaryGameCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$baseGameStatistics, "jm_nextRefresh_0")
        JR.send(this, "jm_draw_1", graphics)
        JR.send(this$menuPaintable, "jm_paint_1", graphics)
        JR.send(this$progressPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_paint_1", AllBinaryGameCanvas.jvm_paint_1)

AllBinaryGameCanvas.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_paintThreed_1", AllBinaryGameCanvas.jvm_paintThreed_1)

AllBinaryGameCanvas.jvm_processEndLevelIntermissionGameState_0 <- function(this) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processEndLevelIntermissionGameState_0", AllBinaryGameCanvas.jvm_processEndLevelIntermissionGameState_0)

AllBinaryGameCanvas.jvm_nonBotPaint_1 <- function(this, graphics) {
        JR.send(this$endGamePaintable, "jm_paint_1", graphics)
        JR.send(this$intermissionPaintable, "jm_paint_1", graphics)
        JR.send(this, "jm_paintIntermission_1", graphics)
        JR.send(this$touchPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_nonBotPaint_1", AllBinaryGameCanvas.jvm_nonBotPaint_1)

AllBinaryGameCanvas.jvm_paintIntermission_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_paintIntermission_1", AllBinaryGameCanvas.jvm_paintIntermission_1)

AllBinaryGameCanvas.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyPressed_1", AllBinaryGameCanvas.jvm_keyPressed_1)

AllBinaryGameCanvas.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyReleased_1", AllBinaryGameCanvas.jvm_keyReleased_1)

AllBinaryGameCanvas.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyRepeated_1", AllBinaryGameCanvas.jvm_keyRepeated_1)

AllBinaryGameCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this$inputProcessor, "jm_keyPressedByDevice_2", keyCode, deviceId)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyPressedByDevice_2", AllBinaryGameCanvas.jvm_keyPressedByDevice_2)

AllBinaryGameCanvas.jvm_keyRepeatedByDevice_2 <- function(this, keyCode, deviceId) {
        if (this$isSingleKeyRepeatableProcessing) {
            JR.send(this$inputProcessor, "jm_keyPressedByDevice_2", keyCode, deviceId)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyRepeatedByDevice_2", AllBinaryGameCanvas.jvm_keyRepeatedByDevice_2)

AllBinaryGameCanvas.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this$inputProcessor, "jm_keyReleasedByDevice_3", this, keyCode, deviceId)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_keyReleasedByDevice_2", AllBinaryGameCanvas.jvm_keyReleasedByDevice_2)

AllBinaryGameCanvas.jvm_handleRawKey_3 <- function(this, keyCode, deviceId, repeated) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_handleRawKey_3", AllBinaryGameCanvas.jvm_handleRawKey_3)

AllBinaryGameCanvas.jvm_endProgress_1 <- function(this, isProgress) {
        portion <- 30
        if (isProgress && JR.send(this, "jm_isMainCanvas_0")) {
            myCommandsFactory <- MyCommandsFactory.jm_getInstance_0()
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_start_0")
            JR.send(JR.send(this, "jm_getCustomCommandListener_0"), "jm_commandAction_2", JR.get(myCommandsFactory, "SET_DISPLAYABLE"), progressCanvas)
            portion <- 4
        }
        return(portion)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_endProgress_1", AllBinaryGameCanvas.jvm_endProgress_1)

AllBinaryGameCanvas.jvm_processPlayingGame_0 <- function(this) {
        JR.send(this$cheatProcessor, "jm_update_0")
        JR.send(JR.send(this$sensorGameUpdateProcessor, "jm_getInputSensor_0"), "jm_update_0")
        JR.send(this$gameInputProcessor, "jm_process_0")
        JR.send(this$gameLayerManager, "jm_process_0")
        JR.send(this$startIntermissionProcessor, "jm_process_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processPlayingGame_0", AllBinaryGameCanvas.jvm_processPlayingGame_0)

AllBinaryGameCanvas.jvm_threadInit_0 <- function(this) {
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_threadInit_0", AllBinaryGameCanvas.jvm_threadInit_0)

AllBinaryGameCanvas.jvm_processGame_0 <- function(this) {
        JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_process_0")
        if (AllBinaryMediaManager.jm_update_0()) {
            if (!JR.send(this$primaryPlayerQueue, "jm_process_0")) {
                JR.send(this$secondaryPlayerQueue, "jm_process_0")
            }
        }
        JR.send(this$mainStateProcessor, "jm_process_0")
        JR.send(this$menuInputProcessor, "jm_processInputList_0")
        JR.send(this$endGameProcessor, "jm_process_0")
        JR.send(this$baseGameStatistics, "jm_nextFrame_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_processGame_0", AllBinaryGameCanvas.jvm_processGame_0)

AllBinaryGameCanvas.jvm_notifyDonePainting_0 <- function(this) {
        {
            JR.send(this$threadObjectUtil, "jm_notifyObject_1", this)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_notifyDonePainting_0", AllBinaryGameCanvas.jvm_notifyDonePainting_0)

AllBinaryGameCanvas.jvm_shouldWait_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (AndroidUtil.jm_isAndroid_0()) {
            invisible(NULL)
        } else if (JR.send(features, "jm_isFeature_1", JR.get(this$openGLFeatureFactory, "OPENGL_2D"))) {
            invisible(NULL)
        } else {
            if (JR.send(features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL"))) {
                openGLImageSpecificFactory <- OpenGLImageSpecificFactory.jm_getInstance_0()
                while (JR.get(openGLImageSpecificFactory, "updating")) {
                    Thread.jm_sleep_1(this$YIELD_SLEEP)
                }
            }
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_shouldWait_0", AllBinaryGameCanvas.jvm_shouldWait_0)

AllBinaryGameCanvas.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
            JR.send(progressCanvas, "jm_addNormalPortion_2", 50, "Game Thread")
            JR.send(this, "jm_setCurrentThread_0")
            JR.send(this, "jm_setRunning_1", TRUE)
            if (JR.same(JR.send(this, "jm_getCustomCommandListener_0"), NullCommandListener.jstatic_NULL_COMMAND_LISTENER())) {
                Thread.jm_sleep_1(this$YIELD_SLEEP)
            }
            JR.send(this, "jm_shouldWait_0")
            JR.send(this, "jm_threadInit_0")
            if (JR.same(JR.send(this, "jm_getCustomCommandListener_0"), NullCommandListener.jstatic_NULL_COMMAND_LISTENER())) {
                Thread.jm_sleep_1(this$YIELD_SLEEP)
            }
            JR.send(this, "jm_open_0")
            gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
            JR.send(gameAdState, "jm_init_0")
            JR.send(gameAdState, "jm_setGameIsReady_1", TRUE)
            JR.send(this$gameBehavior, "jm_run_1", this)
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END_RUNNABLE"), this, JR.get(this$commonStrings, "RUN"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "RUN"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_run_0", AllBinaryGameCanvas.jvm_run_0)

AllBinaryGameCanvas.jvm_run2_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL_AS_GAME_THREAD")) || J2MEUtil.jm_isHTML_0()) {
            if (JR.send(features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.send(JR.get(this$openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"), "jm_getName_0"), this, JR.get(this$commonStrings, "RUN"))
            }
            if (J2MEUtil.jm_isHTML_0()) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(GraphicsStrings.jm_getInstance_0(), "HTML"), this, JR.get(this$commonStrings, "RUN"))
            }
            currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
            JR.send(currentDisplayableFactory, "jm_setRunnable_1", this$gameRunnable)
            JR.send(currentDisplayableFactory, "jm_setDisplayable_1", this)
            JR.send(OpenGLThreadUtil.jm_getInstance_0(), "jm_onResume_0")
        } else if (JR.send(features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.send(JR.get(this$openGLFeatureFactory, "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS"), "jm_getName_0"), this, JR.get(this$commonStrings, "RUN"))
            JR.send(OpenGLThreadUtil.jm_getInstance_0(), "jm_onResume_0")
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(this, "jm_run3_0")
            }
            JR.send(this, "jm_end_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "this thread", this, JR.get(this$commonStrings, "RUN"))
            while (JR.send(this, "jm_isRunning_0")) {
                JR.send(this, "jm_run3_0")
            }
            JR.send(this, "jm_end_0")
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_run2_0", AllBinaryGameCanvas.jvm_run2_0)

AllBinaryGameCanvas.jvm_run3_0 <- function(this) {
        JR.send(this$loopTimeHelper, "jm_setStartTime_1", JR.send(this$gameTickTimeDelayHelper, "jm_setStartTime_0"))
        JR.send(this$gameTickDisplayInfoSingleton, "jm_update_0")
        JR.send(this, "jm_processGame_0")
        JR.send(this, "jm_processLoopSleep_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_run3_0", AllBinaryGameCanvas.jvm_run3_0)

AllBinaryGameCanvas.jvm_setRunning_1 <- function(this, running) {
        JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_setRunning_1", running)
        jcaught1 <- tryCatch({
            features <- Features.jm_getInstance_0()
            if (running) {
                invisible(NULL)
            } else {
                if (JR.send(features, "jm_isDefault_1", JR.get(this$openGLFeatureFactory, "OPENGL")) || SWTUtil.jstatic_isSWT()) {
                    if (!JR.same(JR.send(JR.send(this$gameLayerManager, "jm_getGameInfo_0"), "jm_getGameType_0"), JR.get(this$gameTypeFactory, "BOT"))) {
                        currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
                        JR.send(currentDisplayableFactory, "jm_clearRunnable_0")
                    }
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
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setRunning_1", AllBinaryGameCanvas.jvm_setRunning_1)

AllBinaryGameCanvas.jvm_end_0 <- function(this) {
        JR.send(this$screenCapture, "jm_endRecording_0")
        JR.send(this$baseGameStatistics, "jm_add_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.toString(this$baseGameStatistics)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))))
        JR.send(this$baseGameStatistics, "jm_init_0")
        JR.send(this$gameKeyEventHandler, "jm_removeListener_1", this$cheatProcessor)
        JR.send(this, "jm_close_0")
        JR.send(this, "jm_removeAllGameKeyInputListeners_0")
        JR.send(this, "jm_endGameThread_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_end_0", AllBinaryGameCanvas.jvm_end_0)

AllBinaryGameCanvas.jvm_endGameThread_0 <- function(this) {
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
        JR.send(GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0(), "jm_clear_0")
        gameAdState <- JR.send(this$gameAdStateFactory, "jm_getCurrentInstance_0")
        JR.send(gameAdState, "jm_notPlayingAdState_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_endGameThread_0", AllBinaryGameCanvas.jvm_endGameThread_0)

AllBinaryGameCanvas.jvm_createHighScore_1 <- function(this, score) {
        gameInfo <- JR.send(this$gameLayerManager, "jm_getGameInfo_0")
        return(HighScore.jnew_4(0, "NONE", GameInfo.jnew_5(JR.send(gameInfo, "jm_getGameType_0"), JR.send(gameInfo, "jm_getGameMode_0"), JR.get(PlayerTypesFactory.jm_getInstance_0(), "PLAYER_TYPE_ONE"), 0, 0), score))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_createHighScore_1", AllBinaryGameCanvas.jvm_createHighScore_1)

AllBinaryGameCanvas.jvm_setHighScore_5 <- function(this, abeClientInformation, name, score, autoSubmit, isLast) {
        JR.send(this$gameBehavior, "jm_setHighScore_6", abeClientInformation, this, name, score, autoSubmit, isLast)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setHighScore_5", AllBinaryGameCanvas.jvm_setHighScore_5)

AllBinaryGameCanvas.jvm_setHighScore2_5 <- function(this, abeClientInformation, name, score, autoSubmit, isLast) {
        highScore <- JR.send(this, "jm_createHighScore_1", score)
        textBox <- HighScoreTextBox.jnew_9(this$highScoresFactoryInterface, this$highScoresHelper, abeClientInformation, JR.send(this$gameLayerManager, "jm_getGameInfo_0"), JR.send(this, "jm_getCustomCommandListener_0"), name, highScore, JR.send(this$gameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(this$gameLayerManager, "jm_getForegroundBasicColor_0"))
        if (isLast) {
            JR.send(JR.send(this, "jm_getCustomCommandListener_0"), "jm_commandAction_2", JR.get(GameCommandsFactory.jm_getInstance_0(), "SET_MENU_DISPLAYABLE"), textBox)
        }
        if (autoSubmit) {
            JR.send(SecondaryThreadPool.jm_getInstance_0(), "jm_runTask_1", SaveHighScoreRunnable.jnew_2(isLast, textBox))
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setHighScore2_5", AllBinaryGameCanvas.jvm_setHighScore2_5)

AllBinaryGameCanvas.jvm_getGameStateTimeHelper_0 <- function(this) {
        return(this$gameStateTimeHelper)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getGameStateTimeHelper_0", AllBinaryGameCanvas.jvm_getGameStateTimeHelper_0)

AllBinaryGameCanvas.jvm_setInitialized_1 <- function(this, initialized) {
        this$initialized <- initialized
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setInitialized_1", AllBinaryGameCanvas.jvm_setInitialized_1)

AllBinaryGameCanvas.jvm_isInitialized_0 <- function(this) {
        return(this$initialized)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isInitialized_0", AllBinaryGameCanvas.jvm_isInitialized_0)

AllBinaryGameCanvas.jvm_getSourceId_0 <- function(this) {
        return(AllBinaryGameCanvas.jstatic_id())
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getSourceId_0", AllBinaryGameCanvas.jvm_getSourceId_0)

AllBinaryGameCanvas.jvm_setProgressPaintable_1 <- function(this, paintable) {
        this$progressPaintable <- paintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setProgressPaintable_1", AllBinaryGameCanvas.jvm_setProgressPaintable_1)

AllBinaryGameCanvas.jvm_getStartIntermissionInterface_0 <- function(this) {
        return(this$startIntermissionInterface)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getStartIntermissionInterface_0", AllBinaryGameCanvas.jvm_getStartIntermissionInterface_0)

AllBinaryGameCanvas.jvm_getEndLevelIntermissionInterface_0 <- function(this) {
        return(this$endLevelIntermissionInterface)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getEndLevelIntermissionInterface_0", AllBinaryGameCanvas.jvm_getEndLevelIntermissionInterface_0)

AllBinaryGameCanvas.jvm_setTouchPaintableP_1 <- function(this, paintable) {
        this$touchPaintable <- paintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setTouchPaintableP_1", AllBinaryGameCanvas.jvm_setTouchPaintableP_1)

AllBinaryGameCanvas.jvm_getTouchPaintableP_0 <- function(this) {
        return(this$touchPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getTouchPaintableP_0", AllBinaryGameCanvas.jvm_getTouchPaintableP_0)

AllBinaryGameCanvas.jvm_setEndGamePaintable_1 <- function(this, endGamePaintable) {
        this$endGamePaintable <- endGamePaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setEndGamePaintable_1", AllBinaryGameCanvas.jvm_setEndGamePaintable_1)

AllBinaryGameCanvas.jvm_getEndGamePaintable_0 <- function(this) {
        return(this$endGamePaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getEndGamePaintable_0", AllBinaryGameCanvas.jvm_getEndGamePaintable_0)

AllBinaryGameCanvas.jvm_setIntermissionPaintable_1 <- function(this, intermissionPaintable) {
        this$intermissionPaintable <- intermissionPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setIntermissionPaintable_1", AllBinaryGameCanvas.jvm_setIntermissionPaintable_1)

AllBinaryGameCanvas.jvm_getIntermissionPaintable_0 <- function(this) {
        return(this$intermissionPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getIntermissionPaintable_0", AllBinaryGameCanvas.jvm_getIntermissionPaintable_0)

AllBinaryGameCanvas.jvm_getEndGameInfoP_0 <- function(this) {
        return(this$endGameInfo)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getEndGameInfoP_0", AllBinaryGameCanvas.jvm_getEndGameInfoP_0)

AllBinaryGameCanvas.jvm_setHighScoresPaintable_1 <- function(this, highScoresPaintable) {
        this$highScoresPaintable <- highScoresPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setHighScoresPaintable_1", AllBinaryGameCanvas.jvm_setHighScoresPaintable_1)

AllBinaryGameCanvas.jvm_getHighScoresPaintable_0 <- function(this) {
        return(this$highScoresPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getHighScoresPaintable_0", AllBinaryGameCanvas.jvm_getHighScoresPaintable_0)

AllBinaryGameCanvas.jvm_getRealHighScoresPaintable_0 <- function(this) {
        return(this$realHighScoresPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getRealHighScoresPaintable_0", AllBinaryGameCanvas.jvm_getRealHighScoresPaintable_0)

AllBinaryGameCanvas.jvm_clearPlayerGameInputList_0 <- function(this) {
        playerGameInput <- NULL
        {
            index <- JR.i32(JR.send(this$localPlayerGameInputList, "jm_size_0") - 1)
            while (index >= 0) {
            playerGameInput <- JR.send(this$localPlayerGameInputList, "jm_get_1", index)
            JR.send(this$gameKeyEventHandler, "jm_removeListener_1", playerGameInput)
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this$localPlayerGameInputList, "jm_clear_0")
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_clearPlayerGameInputList_0", AllBinaryGameCanvas.jvm_clearPlayerGameInputList_0)

AllBinaryGameCanvas.jvm_addPlayerGameInput_1 <- function(this, playerGameInput) {
        JR.send(this$localPlayerGameInputList, "jm_add_1", playerGameInput)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_addPlayerGameInput_1", AllBinaryGameCanvas.jvm_addPlayerGameInput_1)

AllBinaryGameCanvas.jvm_setMenuInputProcessor_1 <- function(this, menuInputProcessor) {
        this$menuInputProcessor <- menuInputProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setMenuInputProcessor_1", AllBinaryGameCanvas.jvm_setMenuInputProcessor_1)

AllBinaryGameCanvas.jvm_getMenuInputProcessor_0 <- function(this) {
        return(this$menuInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getMenuInputProcessor_0", AllBinaryGameCanvas.jvm_getMenuInputProcessor_0)

AllBinaryGameCanvas.jvm_getMenuForm_0 <- function(this) {
        return(this$menuForm)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getMenuForm_0", AllBinaryGameCanvas.jvm_getMenuForm_0)

AllBinaryGameCanvas.jvm_setMenuForm_1 <- function(this, menuForm) {
        this$menuForm <- menuForm
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setMenuForm_1", AllBinaryGameCanvas.jvm_setMenuForm_1)

AllBinaryGameCanvas.jvm_getStartLevel_0 <- function(this) {
        return(this$startLevel)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getStartLevel_0", AllBinaryGameCanvas.jvm_getStartLevel_0)

AllBinaryGameCanvas.jvm_setStartLevel_1 <- function(this, startLevel) {
        this$startLevel <- startLevel
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setStartLevel_1", AllBinaryGameCanvas.jvm_setStartLevel_1)

AllBinaryGameCanvas.jvm_setTouchButtonsPaintable_1 <- function(this, touchButtonsPaintable) {
        this$touchButtonsPaintable <- touchButtonsPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setTouchButtonsPaintable_1", AllBinaryGameCanvas.jvm_setTouchButtonsPaintable_1)

AllBinaryGameCanvas.jvm_getTouchButtonsPaintable_0 <- function(this) {
        return(this$touchButtonsPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getTouchButtonsPaintable_0", AllBinaryGameCanvas.jvm_getTouchButtonsPaintable_0)

AllBinaryGameCanvas.jvm_setGameInputProcessor_1 <- function(this, gameInputProcessor) {
        this$gameInputProcessor <- gameInputProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setGameInputProcessor_1", AllBinaryGameCanvas.jvm_setGameInputProcessor_1)

AllBinaryGameCanvas.jvm_getGameInputProcessor_0 <- function(this) {
        return(this$gameInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getGameInputProcessor_0", AllBinaryGameCanvas.jvm_getGameInputProcessor_0)

AllBinaryGameCanvas.jvm_setEndGameProcessor_1 <- function(this, endGameProcessor) {
        this$endGameProcessor <- endGameProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setEndGameProcessor_1", AllBinaryGameCanvas.jvm_setEndGameProcessor_1)

AllBinaryGameCanvas.jvm_getEndGameProcessor_0 <- function(this) {
        return(this$endGameProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getEndGameProcessor_0", AllBinaryGameCanvas.jvm_getEndGameProcessor_0)

AllBinaryGameCanvas.jvm_setEndGameStatePaintable_1 <- function(this, endGameStatePaintable) {
        this$endGameStatePaintable <- endGameStatePaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setEndGameStatePaintable_1", AllBinaryGameCanvas.jvm_setEndGameStatePaintable_1)

AllBinaryGameCanvas.jvm_getEndGameStatePaintable_0 <- function(this) {
        return(this$endGameStatePaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getEndGameStatePaintable_0", AllBinaryGameCanvas.jvm_getEndGameStatePaintable_0)

AllBinaryGameCanvas.jvm_setNonBotPaintableP_1 <- function(this, nonBotPaintable) {
        this$nonBotPaintable <- nonBotPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setNonBotPaintableP_1", AllBinaryGameCanvas.jvm_setNonBotPaintableP_1)

AllBinaryGameCanvas.jvm_getNonBotPaintableP_0 <- function(this) {
        return(this$nonBotPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getNonBotPaintableP_0", AllBinaryGameCanvas.jvm_getNonBotPaintableP_0)

AllBinaryGameCanvas.jvm_setStartIntermissionPaintable_1 <- function(this, startIntermissionPaintable) {
        this$startIntermissionPaintable <- startIntermissionPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setStartIntermissionPaintable_1", AllBinaryGameCanvas.jvm_setStartIntermissionPaintable_1)

AllBinaryGameCanvas.jvm_getStartIntermissionPaintable_0 <- function(this) {
        return(this$startIntermissionPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getStartIntermissionPaintable_0", AllBinaryGameCanvas.jvm_getStartIntermissionPaintable_0)

AllBinaryGameCanvas.jvm_setMainStateProcessor_1 <- function(this, mainStateProcessor) {
        this$mainStateProcessor <- mainStateProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setMainStateProcessor_1", AllBinaryGameCanvas.jvm_setMainStateProcessor_1)

AllBinaryGameCanvas.jvm_getMainStateProcessor_0 <- function(this) {
        return(this$mainStateProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getMainStateProcessor_0", AllBinaryGameCanvas.jvm_getMainStateProcessor_0)

AllBinaryGameCanvas.jvm_setProcessGameProcessor_1 <- function(this, processGameProcessor) {
        this$processGameProcessor <- processGameProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setProcessGameProcessor_1", AllBinaryGameCanvas.jvm_setProcessGameProcessor_1)

AllBinaryGameCanvas.jvm_getProcessGameProcessor_0 <- function(this) {
        return(this$processGameProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getProcessGameProcessor_0", AllBinaryGameCanvas.jvm_getProcessGameProcessor_0)

AllBinaryGameCanvas.jvm_setOpenMenuPaintable_1 <- function(this, openMenuPaintable) {
        this$openMenuPaintable <- openMenuPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setOpenMenuPaintable_1", AllBinaryGameCanvas.jvm_setOpenMenuPaintable_1)

AllBinaryGameCanvas.jvm_getOpenMenuPaintable_0 <- function(this) {
        return(this$openMenuPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getOpenMenuPaintable_0", AllBinaryGameCanvas.jvm_getOpenMenuPaintable_0)

AllBinaryGameCanvas.jvm_setPopupMenuInputProcessor_1 <- function(this, popupMenuInputProcessor) {
        this$popupMenuInputProcessor <- popupMenuInputProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setPopupMenuInputProcessor_1", AllBinaryGameCanvas.jvm_setPopupMenuInputProcessor_1)

AllBinaryGameCanvas.jvm_getPopupMenuInputProcessor_0 <- function(this) {
        return(this$popupMenuInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getPopupMenuInputProcessor_0", AllBinaryGameCanvas.jvm_getPopupMenuInputProcessor_0)

AllBinaryGameCanvas.jvm_getSensorGameUpdateProcessor_0 <- function(this) {
        return(this$sensorGameUpdateProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getSensorGameUpdateProcessor_0", AllBinaryGameCanvas.jvm_getSensorGameUpdateProcessor_0)

AllBinaryGameCanvas.jvm_getRawGameInputProcessor_0 <- function(this) {
        return(this$rawGameInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getRawGameInputProcessor_0", AllBinaryGameCanvas.jvm_getRawGameInputProcessor_0)

AllBinaryGameCanvas.jvm_getRawInputProcessor_0 <- function(this) {
        return(this$rawInputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getRawInputProcessor_0", AllBinaryGameCanvas.jvm_getRawInputProcessor_0)

AllBinaryGameCanvas.jvm_setInputProcessor_1 <- function(this, inputProcessor) {
        this$inputProcessor <- inputProcessor
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setInputProcessor_1", AllBinaryGameCanvas.jvm_setInputProcessor_1)

AllBinaryGameCanvas.jvm_getInputProcessor_0 <- function(this) {
        return(this$inputProcessor)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getInputProcessor_0", AllBinaryGameCanvas.jvm_getInputProcessor_0)

AllBinaryGameCanvas.jvm_setMenuPaintable_1 <- function(this, menuPaintable) {
        this$menuPaintable <- menuPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setMenuPaintable_1", AllBinaryGameCanvas.jvm_setMenuPaintable_1)

AllBinaryGameCanvas.jvm_getMenuPaintable_0 <- function(this) {
        return(this$menuPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getMenuPaintable_0", AllBinaryGameCanvas.jvm_getMenuPaintable_0)

AllBinaryGameCanvas.jvm_setFormPaintable_1 <- function(this, formPaintable) {
        this$formPaintable <- formPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setFormPaintable_1", AllBinaryGameCanvas.jvm_setFormPaintable_1)

AllBinaryGameCanvas.jvm_getFormPaintable_0 <- function(this) {
        return(this$formPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getFormPaintable_0", AllBinaryGameCanvas.jvm_getFormPaintable_0)

AllBinaryGameCanvas.jvm_setGameSpecificPaintableP_1 <- function(this, gameSpecificPaintable) {
        this$gameSpecificPaintable <- gameSpecificPaintable
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_setGameSpecificPaintableP_1", AllBinaryGameCanvas.jvm_setGameSpecificPaintableP_1)

AllBinaryGameCanvas.jvm_getGameSpecificPaintableP_0 <- function(this) {
        return(this$gameSpecificPaintable)
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getGameSpecificPaintableP_0", AllBinaryGameCanvas.jvm_getGameSpecificPaintableP_0)

AllBinaryGameCanvas.jvm_isSingleThread_0 <- function(this) {
        return(JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0") || SWTUtil.jstatic_isSWT())
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isSingleThread_0", AllBinaryGameCanvas.jvm_isSingleThread_0)

AllBinaryGameCanvas.jvm_isRunningInAnotherThread_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        openGLFeatureFactory <- OpenGLFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isDefault_1", JR.get(openGLFeatureFactory, "OPENGL_AS_GAME_THREAD"))) {
            return(TRUE)
        } else {
            return(JR.send(this, "jm_isRunning_0"))
        }
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isRunningInAnotherThread_0", AllBinaryGameCanvas.jvm_isRunningInAnotherThread_0)

AllBinaryGameCanvas.jvm_getType_0 <- function(this) {
        return(AllBinaryGameCanvas.jstatic_TYPE())
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getType_0", AllBinaryGameCanvas.jvm_getType_0)

AllBinaryGameCanvas.jvm_getTitle_0 <- function(this) {
        return(JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_getTitle_0"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_getTitle_0", AllBinaryGameCanvas.jvm_getTitle_0)

AllBinaryGameCanvas.jvm_isPaused_0 <- function(this) {
        return(JR.sendSuper(AllBinaryGameCanvas.jclass, this, "jm_isPaused_0"))
}
JR.defineMethod(AllBinaryGameCanvas.jclass, "jm_isPaused_0", AllBinaryGameCanvas.jvm_isPaused_0)



