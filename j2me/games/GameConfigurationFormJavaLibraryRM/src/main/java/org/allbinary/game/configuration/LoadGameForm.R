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

LoadGameForm.jclass <- JR.newClass("LoadGameForm", function() CommandForm.jclass, function() list(),
    list(meUtil = NULL, areChoices = FALSE), FALSE)
LoadGameForm.jclinitDone <- FALSE
LoadGameForm.jclinit <- function() {
    if (!LoadGameForm.jclinitDone) {
        LoadGameForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LoadGameForm.jfields <- function(this) {
    this$meUtil <- MIDPUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

LoadGameForm.jinit_4 <- function(this, commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        CommandForm.jinit_4(this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        LoadGameForm.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_update_0")
        JR.send(this, "jm_initCommands_1", commandListener)
    invisible(this)
}
LoadGameForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(LoadGameForm.jclass); LoadGameForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

LoadGameForm.jvm_initCommands_1 <- function(this, cmdListener) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "LOAD_FILE"))
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "DELETE_FILE"))
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "CLOSE_AND_SHOW_GAME_CANVAS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(LoadGameForm.jclass, "jm_initCommands_1", LoadGameForm.jvm_initCommands_1)

LoadGameForm.jvm_update_0 <- function(this) {
        list <- JR.send(GamePersistanceSingleton.jm_getInstance_0(), "jm_getIds_0")
        JR.send(this, "jm_deleteAll_0")
        if (JR.send(list, "jm_size_0") > 0) {
            JR.send(this, "jm_add_3", list, "Select A Saved Game", Choice.jstatic_EXCLUSIVE())
            this$areChoices <- TRUE
        } else {
            JR.send(this$meUtil, "jm_appendItem_2", this, StringItem.jnew_3("No Saved Games", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), LcduiItem.jstatic_PLAIN()))
            this$areChoices <- FALSE
        }
        JR.sendSuper(LoadGameForm.jclass, this, "jm_update_0")
}
JR.defineMethod(LoadGameForm.jclass, "jm_update_0", LoadGameForm.jvm_update_0)

LoadGameForm.jvm_add_3 <- function(this, list, name, option) {
        choiceGroup <- JR.send(this, "jm_getChoiceGroup_3", list, name, option)
        if (JR.send(list, "jm_size_0") > 0) {
            JR.send(choiceGroup, "jm_setSelectedIndex_2", 0, TRUE)
        }
        JR.send(this$meUtil, "jm_appendItem_2", this, choiceGroup)
}
JR.defineMethod(LoadGameForm.jclass, "jm_add_3", LoadGameForm.jvm_add_3)

LoadGameForm.jvm_getChoiceGroup_3 <- function(this, list, name, option) {
        METHOD_NAME <- "getChoiceGroup"
        ADDING_CHOICE <- "Adding Choice: "
        choiceGroup <- ChoiceGroup.jnew_4(name, option, JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), NullImage.jstatic_NULL_IMAGE_ARRAY())
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", ADDING_CHOICE), "jm_append_1", JR.toString(anyType))), this, METHOD_NAME)
            JR.send(choiceGroup, "jm_append_2", JR.toString(anyType), NullImage.jstatic_NULL_IMAGE())
                index <- JR.i32(index + 1)
            }
        }
        return(choiceGroup)
}
JR.defineMethod(LoadGameForm.jclass, "jm_getChoiceGroup_3", LoadGameForm.jvm_getChoiceGroup_3)

LoadGameForm.jvm_getSelectedId_0 <- function(this) {
        if (this$areChoices) {
            choiceGroup <- JR.send(this, "jm_get_1", 0)
            return(JR.send(choiceGroup, "jm_getSelectedIndex_0"))
        } else {
            return(JR.i32(-1))
        }
}
JR.defineMethod(LoadGameForm.jclass, "jm_getSelectedId_0", LoadGameForm.jvm_getSelectedId_0)

LoadGameForm.jvm_getSelectedText_0 <- function(this) {
        if (this$areChoices) {
            choiceGroup <- JR.send(this, "jm_get_1", 0)
            value <- JR.send(Integer.jm_valueOf_1(JR.send(choiceGroup, "jm_getString_1", JR.send(choiceGroup, "jm_getSelectedIndex_0"))), "jm_intValue_0")
            return(value)
        } else {
            return(JR.i32(-1))
        }
}
JR.defineMethod(LoadGameForm.jclass, "jm_getSelectedText_0", LoadGameForm.jvm_getSelectedText_0)



