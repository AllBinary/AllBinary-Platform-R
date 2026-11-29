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

GameCommandCanvas.jclass <- JR.newClass("GameCommandCanvas", function() MyCanvas.jclass, function() list(MenuListener.jclass, DisplayChangeEventListener.jclass, UpdateMyFontInterface.jclass),
    list(repaintProcessor = NULL, gameInputStrings = NULL, foregroundBasicColor = NULL, backgroundBasicColor = NULL, inputToGameKeyMapping = NULL, gameKeyFactory = NULL, gameKeyEventFactory = NULL, downGameKeyEventHandler = NULL, upGameKeyEventHandler = NULL, repaintBehavior = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, foregroundColor = 0, backgroundColor = 0, menuInputProcessor = NULL, menuPaintable = NULL, menuForm = NULL, isSingleKeyRepeatableProcessing = FALSE, fontHeight = 0), FALSE)
GameCommandCanvas.jcell_id <- 0
GameCommandCanvas.jclinitDone <- FALSE
GameCommandCanvas.jclinit <- function() {
    if (!GameCommandCanvas.jclinitDone) {
        GameCommandCanvas.jclinitDone <<- TRUE
        GameCommandCanvas.jcell_id <<- 0
    }
    invisible(NULL)
}
GameCommandCanvas.jstatic_id <- function() { GameCommandCanvas.jclinit(); GameCommandCanvas.jcell_id }
GameCommandCanvas.jsetstatic_id <- function(jvalue) { GameCommandCanvas.jclinit(); GameCommandCanvas.jcell_id <<- jvalue; invisible(jvalue) }

GameCommandCanvas.jfields <- function(this) {
    this$repaintProcessor <- JR.send(ScreenRepaintProcessorFactory.jm_getInstance_0(), "jm_create_1", this)
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$inputToGameKeyMapping <- JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0")
    this$gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    this$downGameKeyEventHandler <- DownGameKeyEventHandler.jm_getInstance_0()
    this$upGameKeyEventHandler <- UpGameKeyEventHandler.jm_getInstance_0()
    invisible(NULL)
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    invisible(NULL)
    invisible(NULL)
    this$menuInputProcessor <- NoMenuInputProcessor.jm_getInstance_0()
    this$menuPaintable <- NullPaintable.jm_getInstance_0()
    this$menuForm <- PaintableForm.jm_getNullPaintableForm_0()
    this$isSingleKeyRepeatableProcessing <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS"))
    this$fontHeight <- 0
    invisible(NULL)
}

GameCommandCanvas.jinit_4 <- function(this, cmdListener, name, backgroundBasicColor, foregroundBasicColor) {
        MyCanvas.jinit_2(this, name, JR.get(CanvasStrings.jm_getInstance_0(), "EMPTY_CHILD_NAME_LIST"))
        GameCommandCanvas.jfields(this)
        this$repaintBehavior <- RepaintBehavior.jm_getInstance_0()
        this$foregroundBasicColor <- foregroundBasicColor
        this$backgroundBasicColor <- backgroundBasicColor
        this$foregroundColor <- JR.send(this$foregroundBasicColor, "jm_intValue_0")
        this$backgroundColor <- JR.send(this$backgroundBasicColor, "jm_intValue_0")
        JR.send(this, "jm_initCommands_1", cmdListener)
        if (!JR.same(cmdListener, NullCommandListener.jstatic_NULL_COMMAND_LISTENER())) {
            jcaught1 <- tryCatch({
                JR.send(this, "jm_initMenu_0")
                JR.send(this$repaintProcessor, "jm_process_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.throw(RuntimeException.jnew_0())
                } else JR.throw(jcaught1)
            }
        }
    invisible(this)
}
GameCommandCanvas.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameCommandCanvas.jclass); GameCommandCanvas.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameCommandCanvas.jvm_updateMeasurement_1 <- function(this, graphics) {
        jcaught1 <- tryCatch({
            font <- JR.send(graphics, "jm_getFont_0")
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.get(this$canvasStrings, "FD_WIDTH")), "jm_appendint_1", MyFontProcessor.jm_defaultCharWidth_1(font)), "jm_append_1", JR.get(this$canvasStrings, "FD_HEIGHT")), "jm_appendint_1", JR.send(font, "jm_getHeight_0"))), this, JR.get(this$canvasStrings, "UPDATE_MEASUREMENT"))
            this$fontHeight <- JR.send(font, "jm_getHeight_0")
            rectangle <- JR.send(this, "jm_createRectangle_1", JR.send(this$menuForm, "jm_size_0"))
            JR.send(this$menuForm, "jm_init_2", rectangle, JR.get(FormTypeFactory.jm_getInstance_0(), "VERTICAL_CENTER_FORM"))
            JR.send(this, "jm_update_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"), e)
            } else JR.throw(jcaught1)
        }
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_updateMeasurement_1", GameCommandCanvas.jvm_updateMeasurement_1)

GameCommandCanvas.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_onEvent_1", GameCommandCanvas.jvm_onEvent_1)

GameCommandCanvas.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "START")), "jm_append_1", JR.toString(DisplayInfoSingleton.jm_getInstance_0()))), this, JR.get(this$canvasStrings, "ON_DISPLAY_CHANGE_EVENT"))
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_onDisplayChangeEvent_1", GameCommandCanvas.jvm_onDisplayChangeEvent_1)

GameCommandCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_initCommands_1", GameCommandCanvas.jvm_initCommands_1)

GameCommandCanvas.jvm_initMenu_0 <- function(this) {
        form <- JR.send(this, "jm_createForm_0")
        this$menuForm <- form
        if (!JR.same(form, ScrollSelectionFormNoneFactory.jm_getInstance_0())) {
            JR.send(this, "jm_setMenuInputProcessor_1", ImmediateCommandFormInputProcessor.jnew_4(BasicArrayListD.jnew_0(), JR.i32(-1), this, form))
            this$menuPaintable <- FormPaintable.jnew_1(form)
        }
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_initMenu_0", GameCommandCanvas.jvm_initMenu_0)

GameCommandCanvas.jvm_createForm_0 <- function(this) {
        items <- JR.send(CommandTextItemArrayFactory.jnew_1(AllCommandsVisitor.jnew_0()), "jm_getInstance_3", JR.send(this, "jm_getCommandStack_0"), this$backgroundBasicColor, this$foregroundBasicColor)
        rectangle <- JR.send(this, "jm_createRectangle_1", JR.alength(items))
        return(CommandCurrentSelectionFormFactory.jm_getInstance_8(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), items, rectangle, JR.get(FormTypeFactory.jm_getInstance_0(), "VERTICAL_CENTER_FORM"), 15, FALSE, this$backgroundBasicColor, this$foregroundBasicColor))
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_createForm_0", GameCommandCanvas.jvm_createForm_0)

GameCommandCanvas.jvm_createRectangle_1 <- function(this, size) {
        height <- JR.imul(size, this$fontHeight)
        startY <- JR.i32((JR.idiv(JR.imul(JR.send(this$displayInfo, "jm_getLastHeight_0"), 2), 3)) - height)
        pointFactory <- PointFactory.jm_getInstance_0()
        rectangle <- Rectangle.jnew_3(JR.send(pointFactory, "jm_createXY_2", 30, startY), JR.i32(JR.send(this$displayInfo, "jm_getLastWidth_0") - 30), startY)
        return(rectangle)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_createRectangle_1", GameCommandCanvas.jvm_createRectangle_1)

GameCommandCanvas.jvm_open_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "open")
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_addListenerInterface_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_addListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_open_0", GameCommandCanvas.jvm_open_0)

GameCommandCanvas.jvm_close_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CLOSE"))
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(this, "jm_getMenuInputProcessor_0"))
        JR.send(DisplayChangeEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_close_0", GameCommandCanvas.jvm_close_0)

GameCommandCanvas.jvm_update_0 <- function(this) {
        JR.send(this$repaintProcessor, "jm_process_0")
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_update_0", GameCommandCanvas.jvm_update_0)

GameCommandCanvas.jvm_getSourceId_0 <- function(this) {
        return(GameCommandCanvas.jstatic_id())
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_getSourceId_0", GameCommandCanvas.jvm_getSourceId_0)

GameCommandCanvas.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyPressed_1", GameCommandCanvas.jvm_keyPressed_1)

GameCommandCanvas.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyReleased_1", GameCommandCanvas.jvm_keyReleased_1)

GameCommandCanvas.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyRepeated_1", GameCommandCanvas.jvm_keyRepeated_1)

GameCommandCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_appendint_1", keyCode)), this, JR.get(this$gameInputStrings, "KEY_PRESSED"))
        JR.send(this, "jm_addGameKeyEvent_3", keyCode, 0, FALSE)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyPressedByDevice_2", GameCommandCanvas.jvm_keyPressedByDevice_2)

GameCommandCanvas.jvm_keyReleasedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_removeGameKeyEvent_3", keyCode, deviceId, FALSE)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyReleasedByDevice_2", GameCommandCanvas.jvm_keyReleasedByDevice_2)

GameCommandCanvas.jvm_keyRepeatedByDevice_2 <- function(this, keyCode, deviceId) {
        if (this$isSingleKeyRepeatableProcessing) {
            JR.send(this, "jm_addGameKeyEvent_3", keyCode, deviceId, TRUE)
        }
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_keyRepeatedByDevice_2", GameCommandCanvas.jvm_keyRepeatedByDevice_2)

GameCommandCanvas.jvm_addGameKeyEvent_3 <- function(this, keyCode, deviceId, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            if (!JR.same(gameKey, JR.get(this$gameKeyFactory, "NONE"))) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
                JR.send(this$downGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(this$downGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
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
JR.defineMethod(GameCommandCanvas.jclass, "jm_addGameKeyEvent_3", GameCommandCanvas.jvm_addGameKeyEvent_3)

GameCommandCanvas.jvm_removeGameKeyEvent_3 <- function(this, keyCode, deviceId, repeated) {
        jcaught1 <- tryCatch({
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            if (!JR.same(gameKey, JR.get(this$gameKeyFactory, "NONE"))) {
                gameKeyEvent <- JR.send(this$gameKeyEventFactory, "jm_getInstanceForInput_2", this, gameKey)
                JR.send(this$upGameKeyEventHandler, "jm_fireEvent_1", gameKeyEvent)
                JR.send(JR.send(this$upGameKeyEventHandler, "jm_getInstanceForDevice_1", deviceId), "jm_fireEvent_1", gameKeyEvent)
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
JR.defineMethod(GameCommandCanvas.jclass, "jm_removeGameKeyEvent_3", GameCommandCanvas.jvm_removeGameKeyEvent_3)

GameCommandCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$menuPaintable, "jm_paint_1", graphics)
        JR.send(this$repaintBehavior, "jm_repaint_1", this)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_paint_1", GameCommandCanvas.jvm_paint_1)

GameCommandCanvas.jvm_setMenuInputProcessor_1 <- function(this, menuInputProcessor) {
        this$menuInputProcessor <- menuInputProcessor
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_setMenuInputProcessor_1", GameCommandCanvas.jvm_setMenuInputProcessor_1)

GameCommandCanvas.jvm_getMenuInputProcessor_0 <- function(this) {
        return(this$menuInputProcessor)
}
JR.defineMethod(GameCommandCanvas.jclass, "jm_getMenuInputProcessor_0", GameCommandCanvas.jvm_getMenuInputProcessor_0)



