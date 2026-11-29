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

GameDifficultyOptions.jclass <- JR.newClass("GameDifficultyOptions", function() CommandForm.jclass, function() list(),
    list(meUtil = NULL, list = NULL), FALSE)
GameDifficultyOptions.jclinitDone <- FALSE
GameDifficultyOptions.jclinit <- function() {
    if (!GameDifficultyOptions.jclinitDone) {
        GameDifficultyOptions.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameDifficultyOptions.jfields <- function(this) {
    this$meUtil <- MIDPUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

GameDifficultyOptions.jinit_5 <- function(this, commandListener, title, list, backgrounBasicColor, foregroundBasicColor) {
        CommandForm.jinit_4(this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        GameDifficultyOptions.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$list <- list
        JR.send(this, "jm_update_0")
        JR.send(this, "jm_initCommands_1", commandListener)
        gameDifficultyFactory <- GameDifficultyFactory.jm_getInstance_0()
        JR.send(this, "jm_setSelectedId_1", JR.send(gameDifficultyFactory, "jm_getLevel_0"))
    invisible(this)
}
GameDifficultyOptions.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(GameDifficultyOptions.jclass); GameDifficultyOptions.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

GameDifficultyOptions.jvm_open_0 <- function(this) {
        JR.sendSuper(GameDifficultyOptions.jclass, this, "jm_open_0")
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_open_0", GameDifficultyOptions.jvm_open_0)

GameDifficultyOptions.jvm_close_0 <- function(this) {
        JR.sendSuper(GameDifficultyOptions.jclass, this, "jm_close_0")
        JR.send(this, "jm_save_0")
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_close_0", GameDifficultyOptions.jvm_close_0)

GameDifficultyOptions.jvm_save_0 <- function(this) {
        gameDifficultyFactory <- GameDifficultyFactory.jm_getInstance_0()
        JR.send(gameDifficultyFactory, "jm_setLevel_1", JR.send(this, "jm_getSelectedId_0"))
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_save_0", GameDifficultyOptions.jvm_save_0)

GameDifficultyOptions.jvm_initCommands_1 <- function(this, cmdListener) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_initCommands_1", GameDifficultyOptions.jvm_initCommands_1)

GameDifficultyOptions.jvm_update_0 <- function(this) {
        JR.send(this, "jm_deleteAll_0")
        JR.send(this, "jm_add_3", this$list, "Difficulty", Choice.jstatic_EXCLUSIVE())
        JR.sendSuper(GameDifficultyOptions.jclass, this, "jm_update_0")
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_update_0", GameDifficultyOptions.jvm_update_0)

GameDifficultyOptions.jvm_add_3 <- function(this, list, name, option) {
        choiceGroup <- JR.send(this, "jm_getChoiceGroup_3", list, name, option)
        if (JR.send(list, "jm_size_0") > 0) {
            JR.send(choiceGroup, "jm_setSelectedIndex_2", 0, TRUE)
        }
        JR.send(this$meUtil, "jm_appendItem_2", this, choiceGroup)
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_add_3", GameDifficultyOptions.jvm_add_3)

GameDifficultyOptions.jvm_getChoiceGroup_3 <- function(this, list, name, option) {
        METHOD_NAME <- "addChoiceGroup"
        NAME <- "Adding Choice: "
        choiceGroup <- ChoiceGroup.jnew_4(name, option, JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), NullImage.jstatic_NULL_IMAGE_ARRAY())
        size <- JR.send(list, "jm_size_0")
        anyType <- NULL
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", NAME), "jm_append_1", JR.toString(anyType))), this, METHOD_NAME)
            JR.send(choiceGroup, "jm_append_2", JR.toString(anyType), NullImage.jstatic_NULL_IMAGE())
                index <- JR.i32(index + 1)
            }
        }
        return(choiceGroup)
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_getChoiceGroup_3", GameDifficultyOptions.jvm_getChoiceGroup_3)

GameDifficultyOptions.jvm_setSelectedId_1 <- function(this, id) {
        choiceGroup <- JR.send(this, "jm_get_1", 0)
        JR.send(choiceGroup, "jm_setSelectedIndex_2", id, TRUE)
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_setSelectedId_1", GameDifficultyOptions.jvm_setSelectedId_1)

GameDifficultyOptions.jvm_getSelectedId_0 <- function(this) {
        choiceGroup <- JR.send(this, "jm_get_1", 0)
        return(JR.send(choiceGroup, "jm_getSelectedIndex_0"))
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_getSelectedId_0", GameDifficultyOptions.jvm_getSelectedId_0)

GameDifficultyOptions.jvm_getSelectedText_0 <- function(this) {
        choiceGroup <- JR.send(this, "jm_get_1", 0)
        value <- JR.send(Integer.jm_valueOf_1(JR.send(choiceGroup, "jm_getString_1", JR.send(choiceGroup, "jm_getSelectedIndex_0"))), "jm_intValue_0")
        return(value)
}
JR.defineMethod(GameDifficultyOptions.jclass, "jm_getSelectedText_0", GameDifficultyOptions.jvm_getSelectedText_0)



