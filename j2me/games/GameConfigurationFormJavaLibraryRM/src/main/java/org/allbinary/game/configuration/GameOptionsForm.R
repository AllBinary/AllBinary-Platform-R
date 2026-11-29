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

GameOptionsForm.jclass <- JR.newClass("GameOptionsForm", function() CommandForm.jclass, function() list(),
    list(meUtil = NULL), FALSE)
GameOptionsForm.jclinitDone <- FALSE
GameOptionsForm.jclinit <- function() {
    if (!GameOptionsForm.jclinitDone) {
        GameOptionsForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameOptionsForm.jfields <- function(this) {
    this$meUtil <- MIDPUtil.jm_getInstance_0()
    invisible(NULL)
}

GameOptionsForm.jinit_4 <- function(this, commandListener, title, backgrounBasicColor, foregroundBasicColor) {
        CommandForm.jinit_4(this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        GameOptionsForm.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_addConfiguration_0")
        gameFeatureFormUtil <- GameFeatureFormUtil.jm_getInstance_0()
        JR.send(gameFeatureFormUtil, "jm_addChoiceGroup_3", this, JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0"), Choice.jstatic_EXCLUSIVE())
        JR.send(gameFeatureFormUtil, "jm_addChoiceGroup_3", this, JR.send(GameFeatureChoiceGroups.jm_getMultipleInstance_0(), "jm_get_0"), Choice.jstatic_MULTIPLE())
        JR.send(this, "jm_initCommands_1", commandListener)
        JR.send(this, "jm_setItemStateListener_1", GameFeatureItemStateListener.jnew_1(this))
        JR.send(this, "jm_addTextFieldsIfSimulated_0")
    invisible(this)
}
GameOptionsForm.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameOptionsForm.jclass); GameOptionsForm.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameOptionsForm.jvm_closeClientInformation_1 <- function(this, abeClientInformation) {
        JR.sendSuper(GameOptionsForm.jclass, this, "jm_close_0")
        JR.send(this, "jm_save_1", abeClientInformation)
}
JR.defineMethod(GameOptionsForm.jclass, "jm_closeClientInformation_1", GameOptionsForm.jvm_closeClientInformation_1)

GameOptionsForm.jvm_addTextFieldsIfSimulated_0 <- function(this) {
        key <- JR.get(OrientationData.jm_getInstance_0(), "ORIENTATION_SENSOR_INPUT")
        hashtable <- JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0")
        if (!is.null(hashtable)) {
            listCanBeNull <- JR.send(hashtable, "jm_get_1", key)
            if (!is.null(listCanBeNull)) {
                list <- listCanBeNull
                if (JR.send(list, "jm_contains_1", JR.get(SensorFeatureFactory.jm_getInstance_0(), "SIMULATED_ORIENTATION_SENSORS"))) {
                    JR.send(this, "jm_addTextFields_0")
                }
            }
        }
}
JR.defineMethod(GameOptionsForm.jclass, "jm_addTextFieldsIfSimulated_0", GameOptionsForm.jvm_addTextFieldsIfSimulated_0)

GameOptionsForm.jvm_addTextFields_0 <- function(this) {
        hashtable <- GameConfigurationTextInput.jm_getHashtable_0()
        size <- JR.send(hashtable, "jm_size_0")
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        gameConfigurationTextInput <- NULL
        textField <- NULL
        {
            index <- 0
            while (index < size) {
            gameConfigurationTextInput <- JR.send(hashtable, "jm_get_1", JR.aget(objectArray, index))
            textField <- TextField.jnew_4(JR.send(gameConfigurationTextInput, "jm_getLabel_0"), JR.send(gameConfigurationTextInput, "jm_getText_0"), 30, TextField.jstatic_ANY())
            JR.send(this$meUtil, "jm_appendItem_2", this, textField)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameOptionsForm.jclass, "jm_addTextFields_0", GameOptionsForm.jvm_addTextFields_0)

GameOptionsForm.jvm_addConfiguration_0 <- function(this) {
        METHOD_NAME <- "addConfiguration"
        NAME <- "Name: "
        list <- JR.send(GameConfigurationSingleton.jm_getInstance_0(), "jm_getOptionsBasicArrayList_0")
        GAUGE_CHANGE <- JR.get(MyCommandsFactory.jm_getInstance_0(), "GAUGE_CHANGE")
        stringMaker <- StringMaker.jnew_0()
        size <- JR.send(list, "jm_size_0")
        gameConfiguration <- NULL
        gauge <- NULL
        {
            index <- 0
            while (index < size) {
            gameConfiguration <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", NAME), "jm_append_1", JR.toString(gameConfiguration))), this, METHOD_NAME)
            gauge <- GameConfigurationGauge.jnew_1(gameConfiguration)
            JR.send(gauge, "jm_setDefaultCommand_1", GAUGE_CHANGE)
            JR.send(gauge, "jm_setItemCommandListener_1", GameFeatureItemCommandListener.jnew_1(this))
            JR.send(this$meUtil, "jm_appendItem_2", this, gauge)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameOptionsForm.jclass, "jm_addConfiguration_0", GameOptionsForm.jvm_addConfiguration_0)

GameOptionsForm.jvm_initCommands_1 <- function(this, cmdListener) {
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        JR.send(this, "jm_removeAllCommands_0")
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "CLOSE_OPTIONS"))
        JR.send(this, "jm_addCommand_1", JR.get(gameCommandsFactory, "DEFAULT_OPTIONS"))
        JR.send(this, "jm_setCommandListener_1", cmdListener)
}
JR.defineMethod(GameOptionsForm.jclass, "jm_initCommands_1", GameOptionsForm.jvm_initCommands_1)

GameOptionsForm.jvm_save_1 <- function(this, abeClientInformation) {
        size <- JR.send(this, "jm_size_0")
        item <- NULL
        {
            index <- 0
            while (index < size) {
            item <- JR.send(this, "jm_get_1", index)
            if (JR.instanceOf(item, GameConfigurationGauge.jclass)) {
                JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_update_1", item)
            } else if (JR.instanceOf(item, TextField.jclass)) {
                GameConfigurationTextInput.jm_update_1(item)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_updateCompetitionValue_0")
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        SCALE <- JR.get(GameConfigurationCentral.jm_getInstance_0(), "SCALE")
        JR.send(hashtable, "jm_put_2", JR.send(SCALE, "jm_getName_0"), JR.str(JR.send(JR.send(SCALE, "jm_getValue_0"), "jm_intValue_0")))
        keyValuePersistance <- GameConfigurationPersistanceSingleton.jm_getInstance_0()
        JR.send(keyValuePersistance, "jm_clear_0")
        JR.send(keyValuePersistance, "jm_loadAll_1", abeClientInformation)
        list <- JR.send(keyValuePersistance, "jm_getIds_0")
        JR.send(keyValuePersistance, "jm_save_2", abeClientInformation, hashtable)
        size2 <- JR.send(list, "jm_size_0")
        integer <- NULL
        {
            index <- 0
            while (index < size2) {
            integer <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(keyValuePersistance, "jm_delete_2", abeClientInformation, JR.send(integer, "jm_intValue_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameOptionsForm.jclass, "jm_save_1", GameOptionsForm.jvm_save_1)



