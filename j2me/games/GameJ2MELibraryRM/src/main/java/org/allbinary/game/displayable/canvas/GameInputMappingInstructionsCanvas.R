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

GameInputMappingInstructionsCanvas.jclass <- JR.newClass("GameInputMappingInstructionsCanvas", function() GameCommandCanvas.jclass, function() list(),
    list(drawStringUtil = NULL, TITLE = NULL, instructions = NULL, colorFillPaintable = NULL, anchor = 0), FALSE)
GameInputMappingInstructionsCanvas.jcell_DISPLAY <- NULL
GameInputMappingInstructionsCanvas.jcell_CLOSE <- NULL
GameInputMappingInstructionsCanvas.jcell_NAME <- NULL
GameInputMappingInstructionsCanvas.jclinitDone <- FALSE
GameInputMappingInstructionsCanvas.jclinit <- function() {
    if (!GameInputMappingInstructionsCanvas.jclinitDone) {
        GameInputMappingInstructionsCanvas.jclinitDone <<- TRUE
        GameInputMappingInstructionsCanvas.jcell_DISPLAY <<- Command.jnew_4("Help", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
        GameInputMappingInstructionsCanvas.jcell_CLOSE <<- Command.jnew_4("Close", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
        GameInputMappingInstructionsCanvas.jcell_NAME <<- "GameInputMappingInstructionsCanvas"
    }
    invisible(NULL)
}
GameInputMappingInstructionsCanvas.jstatic_DISPLAY <- function() { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_DISPLAY }
GameInputMappingInstructionsCanvas.jsetstatic_DISPLAY <- function(jvalue) { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_DISPLAY <<- jvalue; invisible(jvalue) }
GameInputMappingInstructionsCanvas.jstatic_CLOSE <- function() { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_CLOSE }
GameInputMappingInstructionsCanvas.jsetstatic_CLOSE <- function(jvalue) { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_CLOSE <<- jvalue; invisible(jvalue) }
GameInputMappingInstructionsCanvas.jstatic_NAME <- function() { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_NAME }
GameInputMappingInstructionsCanvas.jsetstatic_NAME <- function(jvalue) { GameInputMappingInstructionsCanvas.jclinit(); GameInputMappingInstructionsCanvas.jcell_NAME <<- jvalue; invisible(jvalue) }

GameInputMappingInstructionsCanvas.jfields <- function(this) {
    this$drawStringUtil <- DrawStringUtil.jm_getInstance_0()
    this$TITLE <- "Input Instructions"
    this$instructions <- JR.arrayOf(list(), "Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key.")
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

GameInputMappingInstructionsCanvas.jinit_2 <- function(this, commandListener, allBinaryGameLayerManager) {
        GameCommandCanvas.jinit_4(this, commandListener, GameInputMappingInstructionsCanvas.jstatic_NAME(), JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        GameInputMappingInstructionsCanvas.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$colorFillPaintable <- JR.send(ColorFillPaintableFactory.jm_getInstance_0(), "jm_getInstance_2", JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), FALSE)
    invisible(this)
}
GameInputMappingInstructionsCanvas.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameInputMappingInstructionsCanvas.jclass); GameInputMappingInstructionsCanvas.jinit_2(this, jp1, jp2); this }

GameInputMappingInstructionsCanvas.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", GameInputMappingInstructionsCanvas.jstatic_CLOSE())
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(GameInputMappingInstructionsCanvas.jclass, "jm_initCommands_1", GameInputMappingInstructionsCanvas.jvm_initCommands_1)

GameInputMappingInstructionsCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
        halfWidth <- JR.send(this$displayInfo, "jm_getLastHalfWidth_0")
        beginWidth <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$TITLE), 1))
        JR.send(graphics, "jm_setColor_1", this$foregroundColor)
        JR.send(graphics, "jm_drawString_4", this$TITLE, JR.i32(halfWidth - beginWidth), this$fontHeight, this$anchor)
        JR.send(this$drawStringUtil, "jm_drawCenterStrings_6", graphics, this$instructions, JR.send(this$displayInfo, "jm_getLastWidth_0"), this$fontHeight, halfWidth, JR.imul(3, this$fontHeight))
        JR.sendSuper(GameInputMappingInstructionsCanvas.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(GameInputMappingInstructionsCanvas.jclass, "jm_paint_1", GameInputMappingInstructionsCanvas.jvm_paint_1)



