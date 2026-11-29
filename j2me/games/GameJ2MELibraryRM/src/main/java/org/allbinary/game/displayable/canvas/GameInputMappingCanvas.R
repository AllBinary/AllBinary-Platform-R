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

GameInputMappingCanvas.jclass <- JR.newClass("GameInputMappingCanvas", function() GameCommandCanvas.jclass, function() list(InputMappingInterface.jclass),
    list(paintable = NULL, helpPaintable = NULL, colorFillPaintable = NULL, inputMapping = NULL, NONE = NULL, abeClientInformation = NULL, selectedGameKey = NULL, selectedInput = NULL, inputFactory = NULL), FALSE)
GameInputMappingCanvas.jcell_NAME <- NULL
GameInputMappingCanvas.jcell_DISPLAY <- NULL
GameInputMappingCanvas.jcell_DEFAULT <- NULL
GameInputMappingCanvas.jclinitDone <- FALSE
GameInputMappingCanvas.jclinit <- function() {
    if (!GameInputMappingCanvas.jclinitDone) {
        GameInputMappingCanvas.jclinitDone <<- TRUE
        GameInputMappingCanvas.jcell_NAME <<- "GameInputMappingCanvas"
        GameInputMappingCanvas.jcell_DISPLAY <<- Command.jnew_4("Controls", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
        GameInputMappingCanvas.jcell_DEFAULT <<- Command.jnew_4("Default", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
    }
    invisible(NULL)
}
GameInputMappingCanvas.jstatic_NAME <- function() { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_NAME }
GameInputMappingCanvas.jsetstatic_NAME <- function(jvalue) { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_NAME <<- jvalue; invisible(jvalue) }
GameInputMappingCanvas.jstatic_DISPLAY <- function() { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_DISPLAY }
GameInputMappingCanvas.jsetstatic_DISPLAY <- function(jvalue) { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_DISPLAY <<- jvalue; invisible(jvalue) }
GameInputMappingCanvas.jstatic_DEFAULT <- function() { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_DEFAULT }
GameInputMappingCanvas.jsetstatic_DEFAULT <- function(jvalue) { GameInputMappingCanvas.jclinit(); GameInputMappingCanvas.jcell_DEFAULT <<- jvalue; invisible(jvalue) }

GameInputMappingCanvas.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    invisible(NULL)
    this$selectedGameKey <- this$NONE
    this$selectedInput <- this$NONE
    this$inputFactory <- InputFactory.jm_getInstance_0()
    invisible(NULL)
}

GameInputMappingCanvas.jinit_4 <- function(this, abeClientInformation, commandListener, allBinaryGameLayerManager, helpPaintable) {
        GameCommandCanvas.jinit_4(this, commandListener, GameInputMappingCanvas.jstatic_NAME(), JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        GameInputMappingCanvas.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        if (is.null(helpPaintable)) {
            JR.throw(Exception.jnew_1("Help Paintable Exception"))
        }
        this$abeClientInformation <- abeClientInformation
        this$helpPaintable <- helpPaintable
        this$inputMapping <- JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0")
        this$paintable <- ProcessPaintable.jnew_0()
        this$colorFillPaintable <- JR.send(ColorFillPaintableFactory.jm_getInstance_0(), "jm_getInstance_2", JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), FALSE)
    invisible(this)
}
GameInputMappingCanvas.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameInputMappingCanvas.jclass); GameInputMappingCanvas.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameInputMappingCanvas.jvm_close_0 <- function(this) {
        JR.sendSuper(GameInputMappingCanvas.jclass, this, "jm_close_0")
        JR.send(this$paintable, "jm_process_0")
        this$selectedGameKey <- this$NONE
        this$selectedInput <- this$NONE
        JR.send(this, "jm_update_0")
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_close_0", GameInputMappingCanvas.jvm_close_0)

GameInputMappingCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_addCommand_1", GameInputMappingCanvas.jstatic_DEFAULT())
        JR.send(this, "jm_addCommand_1", GameInputMappingInstructionsCanvas.jstatic_DISPLAY())
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_initCommands_1", GameInputMappingCanvas.jvm_initCommands_1)

GameInputMappingCanvas.jvm_keyPressed_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_keyPressed_1", GameInputMappingCanvas.jvm_keyPressed_1)

GameInputMappingCanvas.jvm_keyReleased_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyReleasedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_keyReleased_1", GameInputMappingCanvas.jvm_keyReleased_1)

GameInputMappingCanvas.jvm_keyRepeated_1 <- function(this, keyCode) {
        JR.send(this, "jm_keyRepeatedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_keyRepeated_1", GameInputMappingCanvas.jvm_keyRepeated_1)

GameInputMappingCanvas.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
        JR.send(this, "jm_addGameKey_2", keyCode, FALSE)
        JR.sendSuper(GameInputMappingCanvas.jclass, this, "jm_keyPressedByDevice_2", keyCode, 0)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_keyPressedByDevice_2", GameInputMappingCanvas.jvm_keyPressedByDevice_2)

GameInputMappingCanvas.jvm_addGameKey_2 <- function(this, keyCode, repeated) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Raw Device Key Code: "), "jm_append_1", Integer.jm_toHexString_1(keyCode))), this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"))
            gameKey <- JR.send(this$inputToGameKeyMapping, "jm_getInstanceForCanvas_2", this, keyCode)
            input <- JR.send(this$inputFactory, "jm_getInstanceById_1", keyCode)
            JR.send(this, "jm_processInputMapping_2", gameKey, input)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", "Key Event Error", this, JR.get(this$gameInputStrings, "ADD_KEY_EVENT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_addGameKey_2", GameInputMappingCanvas.jvm_addGameKey_2)

GameInputMappingCanvas.jvm_processInputMapping_2 <- function(this, gameKey, input) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Start Passed GameKey: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", gameKey))
        JR.send(stringBuffer, "jm_append_1", " Input: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", input))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "PROCESS"))
        if (!JR.same(this$selectedGameKey, this$NONE)) {
            JR.send(this, "jm_gameActionCrud_2", gameKey, input)
        } else {
            JR.send(this, "jm_setSelectedAction_1", gameKey)
        }
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_processInputMapping_2", GameInputMappingCanvas.jvm_processInputMapping_2)

GameInputMappingCanvas.jvm_setSelectedAction_1 <- function(this, gameKey) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Selected GameKey: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", gameKey))), this, "setSelectedAction")
        this$selectedGameKey <- gameKey
        this$selectedInput <- this$NONE
        JR.send(this$helpPaintable, "jm_update_2", this$selectedGameKey, this$selectedInput)
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_setSelectedAction_1", GameInputMappingCanvas.jvm_setSelectedAction_1)

GameInputMappingCanvas.jvm_gameActionCrud_2 <- function(this, gameKey, input) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Start GameKey: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedGameKey))
        JR.send(stringBuffer, "jm_append_1", " Input: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedInput))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "gameActionCrud")
        if (JR.same(this$selectedInput, this$NONE)) {
            list <- JR.send(JR.send(this$inputMapping, "jm_getInputMapping_0"), "jm_getMappedInput_1", this$selectedGameKey)
            isInputAlreadyMappedToSelectedAction <- JR.send(list, "jm_contains_1", input)
            if (isInputAlreadyMappedToSelectedAction) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Already Mapped Input: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", input))), this, "gameActionCrud")
                this$selectedInput <- input
                JR.send(this$helpPaintable, "jm_update_2", this$selectedGameKey, this$selectedInput)
                JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
            } else {
                JR.send(this, "jm_addNewMapping_2", gameKey, input)
            }
        } else if (JR.send(this$inputMapping, "jm_isDelete_1", input)) {
            JR.send(this, "jm_deleteCurrentMapping_0")
        } else {
            JR.send(this, "jm_setSelectedAction_1", gameKey)
        }
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_gameActionCrud_2", GameInputMappingCanvas.jvm_gameActionCrud_2)

GameInputMappingCanvas.jvm_addNewMapping_2 <- function(this, gameKey, input) {
        METHOD_NAME <- "addNewMapping"
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, METHOD_NAME)
        isInputAlreadyMapped <- JR.send(JR.send(this$inputMapping, "jm_getInputMapping_0"), "jm_isMapped_1", input)
        if (!isInputAlreadyMapped && !JR.send(this$inputMapping, "jm_isSystemInput_1", input)) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Add Key Mapping : GameKey: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedGameKey))
            JR.send(stringBuffer, "jm_append_1", " Input: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedInput))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
            JR.send(JR.send(this$inputMapping, "jm_getInputMapping_0"), "jm_add_2", this$selectedGameKey, input)
            this$selectedInput <- input
            JR.send(this, "jm_update_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, METHOD_NAME)
            JR.send(this, "jm_setSelectedAction_1", gameKey)
        }
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_addNewMapping_2", GameInputMappingCanvas.jvm_addNewMapping_2)

GameInputMappingCanvas.jvm_deleteCurrentMapping_0 <- function(this) {
        METHOD_NAME <- "deleteCurrentMapping"
        list <- JR.send(JR.send(this$inputMapping, "jm_getInputMapping_0"), "jm_getMappedInput_1", this$selectedGameKey)
        if (JR.send(list, "jm_size_0") > 1) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Start GameKey: ")
            JR.send(stringBuffer, "jm_append_1", "Remove Key Mapping: GameKey: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedGameKey))
            JR.send(stringBuffer, "jm_append_1", " Input: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", this$selectedInput))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
            JR.send(JR.send(this$inputMapping, "jm_getInputMapping_0"), "jm_remove_2", this$selectedGameKey, this$selectedInput)
            this$selectedInput <- this$NONE
            JR.send(this, "jm_update_0")
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Can't Remove Last Key Mapping", this, METHOD_NAME)
        }
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_deleteCurrentMapping_0", GameInputMappingCanvas.jvm_deleteCurrentMapping_0)

GameInputMappingCanvas.jvm_setDefault_0 <- function(this) {
        JR.send(this$inputMapping, "jm_setDefault_1", this$abeClientInformation)
        JR.send(this$helpPaintable, "jm_update_2", this$NONE, this$NONE)
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_setDefault_0", GameInputMappingCanvas.jvm_setDefault_0)

GameInputMappingCanvas.jvm_update_0 <- function(this) {
        JR.send(this$inputMapping, "jm_update_1", this$abeClientInformation)
        JR.send(this$helpPaintable, "jm_update_2", this$selectedGameKey, this$selectedInput)
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_update_0", GameInputMappingCanvas.jvm_update_0)

GameInputMappingCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
        JR.send(this$helpPaintable, "jm_paint_1", graphics)
        JR.send(this$paintable, "jm_paint_1", graphics)
        JR.sendSuper(GameInputMappingCanvas.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(GameInputMappingCanvas.jclass, "jm_paint_1", GameInputMappingCanvas.jvm_paint_1)



