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

InGameOptionsForm.jclass <- JR.newClass("InGameOptionsForm", function() CommandForm.jclass, function() list(),
    list(), FALSE)
InGameOptionsForm.jcell_DISPLAY <- NULL
InGameOptionsForm.jcell_SAVE <- NULL
InGameOptionsForm.jcell_DEFAULT <- NULL
InGameOptionsForm.jclinitDone <- FALSE
InGameOptionsForm.jclinit <- function() {
    if (!InGameOptionsForm.jclinitDone) {
        InGameOptionsForm.jclinitDone <<- TRUE
        InGameOptionsForm.jcell_DISPLAY <<- Command.jnew_4("Options In Game", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
        InGameOptionsForm.jcell_SAVE <<- Command.jnew_4("Save", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
        InGameOptionsForm.jcell_DEFAULT <<- Command.jnew_4("Default", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    }
    invisible(NULL)
}
InGameOptionsForm.jstatic_DISPLAY <- function() { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_DISPLAY }
InGameOptionsForm.jsetstatic_DISPLAY <- function(jvalue) { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_DISPLAY <<- jvalue; invisible(jvalue) }
InGameOptionsForm.jstatic_SAVE <- function() { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_SAVE }
InGameOptionsForm.jsetstatic_SAVE <- function(jvalue) { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_SAVE <<- jvalue; invisible(jvalue) }
InGameOptionsForm.jstatic_DEFAULT <- function() { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_DEFAULT }
InGameOptionsForm.jsetstatic_DEFAULT <- function(jvalue) { InGameOptionsForm.jclinit(); InGameOptionsForm.jcell_DEFAULT <<- jvalue; invisible(jvalue) }

InGameOptionsForm.jfields <- function(this) {
    invisible(NULL)
}

InGameOptionsForm.jinit_4 <- function(this, commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        CommandForm.jinit_4(this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        InGameOptionsForm.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        gameFeatureFormUtil <- GameFeatureFormUtil.jm_getInstance_0()
        JR.send(gameFeatureFormUtil, "jm_addChoiceGroup_3", this, JR.send(InGameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0"), Choice.jstatic_EXCLUSIVE())
        JR.send(gameFeatureFormUtil, "jm_addChoiceGroup_3", this, JR.send(InGameFeatureChoiceGroups.jm_getMultipleInstance_0(), "jm_get_0"), Choice.jstatic_MULTIPLE())
        JR.send(this, "jm_initCommands_1", commandListener)
    invisible(this)
}
InGameOptionsForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(InGameOptionsForm.jclass); InGameOptionsForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

InGameOptionsForm.jvm_initCommands_1 <- function(this, cmdListener) {
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(GameCommandsFactory.jm_getInstance_0(), "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_addCommand_1", InGameOptionsForm.jstatic_DEFAULT())
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(InGameOptionsForm.jclass, "jm_initCommands_1", InGameOptionsForm.jvm_initCommands_1)



