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
# package org.allbinary.game.displayable.screen

LicenseRegistrationTextBox.jclass <- JR.newClass("LicenseRegistrationTextBox", function() CustomTextBox.jclass, function() list(),
    list(logUtil = NULL, pleaseWaitPaintable = NULL, paintable = NULL), FALSE)
LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND <- NULL
LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND <- NULL
LicenseRegistrationTextBox.jclinitDone <- FALSE
LicenseRegistrationTextBox.jclinit <- function() {
    if (!LicenseRegistrationTextBox.jclinitDone) {
        LicenseRegistrationTextBox.jclinitDone <<- TRUE
        LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND <<- Command.jnew_4("Register", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
        LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND <<- Command.jnew_4("Submit", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
    }
    invisible(NULL)
}
LicenseRegistrationTextBox.jstatic_DISPLAY_COMMAND <- function() { LicenseRegistrationTextBox.jclinit(); LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND }
LicenseRegistrationTextBox.jsetstatic_DISPLAY_COMMAND <- function(jvalue) { LicenseRegistrationTextBox.jclinit(); LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND <<- jvalue; invisible(jvalue) }
LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND <- function() { LicenseRegistrationTextBox.jclinit(); LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND }
LicenseRegistrationTextBox.jsetstatic_SUBMIT_COMMAND <- function(jvalue) { LicenseRegistrationTextBox.jclinit(); LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND <<- jvalue; invisible(jvalue) }

LicenseRegistrationTextBox.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$pleaseWaitPaintable <- SimpleTextPaintable.jnew_2(JR.get(this$commonStrings, "PLEASE_WAIT"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
    this$paintable <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
}

LicenseRegistrationTextBox.jinit_3 <- function(this, cmdListener, backgrounBasicColor, foregroundBasicColor) {
        CustomTextBox.jinit_8(this, cmdListener, "Enter Registration Code:", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), 60, TextField.jstatic_ANY(), Font.jm_getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor)
        LicenseRegistrationTextBox.jfields(this)
    invisible(this)
}
LicenseRegistrationTextBox.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LicenseRegistrationTextBox.jclass); LicenseRegistrationTextBox.jinit_3(this, jp1, jp2, jp3); this }

LicenseRegistrationTextBox.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "TOGGLE_KEYBOARD"))
        JR.send(this, "jm_addCommand_1", LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND())
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(LicenseRegistrationTextBox.jclass, "jm_initCommands_1", LicenseRegistrationTextBox.jvm_initCommands_1)

LicenseRegistrationTextBox.jvm_open_0 <- function(this) {
        jcaught1 <- tryCatch({
            virtualKeyboardEventHandler <- VirtualKeyboardEventHandler.jm_getInstance_0()
            JR.send(virtualKeyboardEventHandler, "jm_fireEvent_1", JR.get(virtualKeyboardEventHandler, "SHOW_EVENT"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "open", e)
            } else JR.throw(jcaught1)
        }
        JR.sendSuper(LicenseRegistrationTextBox.jclass, this, "jm_open_0")
        this$paintable <- NullPaintable.jm_getInstance_0()
        JR.send(this, "jm_repaint_0")
}
JR.defineMethod(LicenseRegistrationTextBox.jclass, "jm_open_0", LicenseRegistrationTextBox.jvm_open_0)

LicenseRegistrationTextBox.jvm_close_0 <- function(this) {
        jcaught1 <- tryCatch({
            virtualKeyboardEventHandler <- VirtualKeyboardEventHandler.jm_getInstance_0()
            JR.send(virtualKeyboardEventHandler, "jm_fireEvent_1", JR.get(virtualKeyboardEventHandler, "HIDE_EVENT"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "open", e)
            } else JR.throw(jcaught1)
        }
        this$paintable <- this$pleaseWaitPaintable
        JR.send(this, "jm_repaint_0")
        JR.sendSuper(LicenseRegistrationTextBox.jclass, this, "jm_close_0")
}
JR.defineMethod(LicenseRegistrationTextBox.jclass, "jm_close_0", LicenseRegistrationTextBox.jvm_close_0)

LicenseRegistrationTextBox.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(LicenseRegistrationTextBox.jclass, this, "jm_paint_1", graphics)
        JR.send(this$paintable, "jm_paint_1", graphics)
}
JR.defineMethod(LicenseRegistrationTextBox.jclass, "jm_paint_1", LicenseRegistrationTextBox.jvm_paint_1)

LicenseRegistrationTextBox.jvm_submit_0 <- function(this) {
        commandListener <- JR.send(this, "jm_getCustomCommandListener_0")
        JR.send(commandListener, "jm_commandAction_2", LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND(), this)
}
JR.defineMethod(LicenseRegistrationTextBox.jclass, "jm_submit_0", LicenseRegistrationTextBox.jvm_submit_0)



