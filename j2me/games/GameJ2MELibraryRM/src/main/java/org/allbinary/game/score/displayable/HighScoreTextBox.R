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
# package org.allbinary.game.score.displayable

HighScoreTextBox.jclass <- JR.newClass("HighScoreTextBox", function() CustomTextBox.jclass, function() list(),
    list(virtualKeyboardEventHandler = NULL, highScoreUtil = NULL, pleaseWait = NULL, paintable = NULL, submitted = FALSE), FALSE)
HighScoreTextBox.jclinitDone <- FALSE
HighScoreTextBox.jclinit <- function() {
    if (!HighScoreTextBox.jclinitDone) {
        HighScoreTextBox.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoreTextBox.jfields <- function(this) {
    this$virtualKeyboardEventHandler <- VirtualKeyboardEventHandler.jm_getInstance_0()
    invisible(NULL)
    this$pleaseWait <- SimpleTextPaintable.jnew_2(JR.get(this$commonStrings, "PLEASE_WAIT"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
    this$paintable <- NullPaintable.jm_getInstance_0()
    this$submitted <- FALSE
    invisible(NULL)
}

HighScoreTextBox.jinit_9 <- function(this, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore, backgrounBasicColor, foregroundBasicColor) {
        CustomTextBox.jinit_8(this, cmdListener, "New High Score Enter Name:", name, 12, TextField.jstatic_ANY(), Font.jm_getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor)
        HighScoreTextBox.jfields(this)
        this$highScoreUtil <- HighScoreUtil.jnew_7(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore)
        operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
        if (JR.send(operatingSystemInterface, "jm_isOverScan_0")) {
            username <- JR.send(InApplicationPurchaseFactory.jm_getInstance_0(), "jm_getUserName_0")
            JR.send(JR.send(this, "jm_getTextFieldItem_0"), "jm_setString_1", username)
        }
    invisible(this)
}
HighScoreTextBox.jnew_9 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9) { this <- JR.newObject(HighScoreTextBox.jclass); HighScoreTextBox.jinit_9(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9); this }

HighScoreTextBox.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(PostGameCommandFactory.jm_getInstance_0(), "jm_addCommands_1", this)
        JR.send(this, "jm_addCommand_1", HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND())
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_initCommands_1", HighScoreTextBox.jvm_initCommands_1)

HighScoreTextBox.jvm_open_0 <- function(this) {
        JR.send(this$virtualKeyboardEventHandler, "jm_open_0")
        this$paintable <- NullPaintable.jm_getInstance_0()
        JR.sendSuper(HighScoreTextBox.jclass, this, "jm_open_0")
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_open_0", HighScoreTextBox.jvm_open_0)

HighScoreTextBox.jvm_close_0 <- function(this) {
        JR.send(this$virtualKeyboardEventHandler, "jm_close_0")
        this$paintable <- this$pleaseWait
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
        JR.sendSuper(HighScoreTextBox.jclass, this, "jm_close_0")
        JR.send(this, "jm_removeCommand_1", HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND())
        JR.send(this, "jm_update_0")
        if (this$submitted) {
            JR.send(this$highScoreUtil, "jm_saveHighScore_0")
        } else {
            invisible(NULL)
        }
        this$paintable <- NullPaintable.jm_getInstance_0()
        JR.send(this$repaintBehavior, "jm_onChangeRepaint_1", this)
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_close_0", HighScoreTextBox.jvm_close_0)

HighScoreTextBox.jvm_update_0 <- function(this) {
        name <- JR.send(JR.send(this, "jm_getTextFieldItem_0"), "jm_getString_0")
        JR.send(this$highScoreUtil, "jm_update_1", name)
        JR.sendSuper(HighScoreTextBox.jclass, this, "jm_update_0")
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_update_0", HighScoreTextBox.jvm_update_0)

HighScoreTextBox.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(HighScoreTextBox.jclass, this, "jm_paint_1", graphics)
        JR.send(this$paintable, "jm_paint_1", graphics)
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_paint_1", HighScoreTextBox.jvm_paint_1)

HighScoreTextBox.jvm_saveHighScore_0 <- function(this) {
        JR.send(this$highScoreUtil, "jm_saveHighScore_0")
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_saveHighScore_0", HighScoreTextBox.jvm_saveHighScore_0)

HighScoreTextBox.jvm_submit_0 <- function(this) {
        JR.send(this$highScoreUtil, "jm_submit_1", this)
}
JR.defineMethod(HighScoreTextBox.jclass, "jm_submit_0", HighScoreTextBox.jvm_submit_0)



