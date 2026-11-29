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
# package org.allbinary.game.configuration

SaveGameForm.jclass <- JR.newClass("SaveGameForm", function() CommandForm.jclass, function() list(),
    list(meUtil = NULL), FALSE)
SaveGameForm.jcell_FORM <- NULL
SaveGameForm.jclinitDone <- FALSE
SaveGameForm.jclinit <- function() {
    if (!SaveGameForm.jclinitDone) {
        SaveGameForm.jclinitDone <<- TRUE
        SaveGameForm.jcell_FORM <<- CommandForm.jm_getNullCommandForm_0()
    }
    invisible(NULL)
}
SaveGameForm.jstatic_FORM <- function() { SaveGameForm.jclinit(); SaveGameForm.jcell_FORM }
SaveGameForm.jsetstatic_FORM <- function(jvalue) { SaveGameForm.jclinit(); SaveGameForm.jcell_FORM <<- jvalue; invisible(jvalue) }

SaveGameForm.jfields <- function(this) {
    this$meUtil <- MIDPUtil.jm_getInstance_0()
    invisible(NULL)
}

SaveGameForm.jinit_4 <- function(this, commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        CommandForm.jinit_4(this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        SaveGameForm.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        timeString <- JR.str(JR.send(ABSystemWrapper.jm_getInstance_0(), "jm_currentTimeMillis_0"))
        JR.send(this$meUtil, "jm_appendItem_2", this, TextField.jnew_4("Name: ", timeString, 30, TextField.jstatic_ANY()))
        JR.send(this, "jm_initCommands_1", commandListener)
    invisible(this)
}
SaveGameForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(SaveGameForm.jclass); SaveGameForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

SaveGameForm.jm_createForm_4 <- function(commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        SaveGameForm.jsetstatic_FORM(SaveGameForm.jnew_4(commandListener, title, backgrounBasicColor, foregroundBasicColor))
        return(SaveGameForm.jstatic_FORM())
}

SaveGameForm.jm_getInstance_0 <- function() {
        return(SaveGameForm.jstatic_FORM())
}

SaveGameForm.jvm_initCommands_1 <- function(this, cmdListener) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "SAVE"))
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(SaveGameForm.jclass, "jm_initCommands_1", SaveGameForm.jvm_initCommands_1)



