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
# package org.allbinary.game.configuration.feature

GameFeatureFormUtil.jclass <- JR.newClass("GameFeatureFormUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, meUtil = NULL), FALSE)
GameFeatureFormUtil.jcell_instance <- NULL
GameFeatureFormUtil.jclinitDone <- FALSE
GameFeatureFormUtil.jclinit <- function() {
    if (!GameFeatureFormUtil.jclinitDone) {
        GameFeatureFormUtil.jclinitDone <<- TRUE
        GameFeatureFormUtil.jcell_instance <<- GameFeatureFormUtil.jnew_0()
    }
    invisible(NULL)
}
GameFeatureFormUtil.jstatic_instance <- function() { GameFeatureFormUtil.jclinit(); GameFeatureFormUtil.jcell_instance }
GameFeatureFormUtil.jsetstatic_instance <- function(jvalue) { GameFeatureFormUtil.jclinit(); GameFeatureFormUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameFeatureFormUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$meUtil <- MIDPUtil.jm_getInstance_0()
    invisible(NULL)
}
GameFeatureFormUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameFeatureFormUtil.jfields(this)
    invisible(this)
}
GameFeatureFormUtil.jnew_0 <- function() { this <- JR.newObject(GameFeatureFormUtil.jclass); GameFeatureFormUtil.jinit_0(this); this }

GameFeatureFormUtil.jm_getInstance_0 <- function() {
        return(GameFeatureFormUtil.jstatic_instance())
}

GameFeatureFormUtil.jvm_getChoiceGroup_3 <- function(this, hashtable, name, option) {
        stringMaker <- StringMaker.jnew_0()
        choiceGroup <- ChoiceGroup.jnew_4(name, option, JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"), NullImage.jstatic_NULL_IMAGE_ARRAY())
        list <- JR.send(hashtable, "jm_get_1", name)
        features <- Features.jm_getInstance_0()
        ADD_CHOICE <- ": Adding Choice: "
        GET_CHOICE_GROUP <- "getChoiceGroup"
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            gameFeature <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", ADD_CHOICE), "jm_append_1", JR.toString(gameFeature))), this, GET_CHOICE_GROUP)
            JR.send(choiceGroup, "jm_append_2", JR.toString(gameFeature), NullImage.jstatic_NULL_IMAGE())
            if (JR.send(features, "jm_isFeature_1", gameFeature)) {
                JR.send(choiceGroup, "jm_setSelectedIndex_2", index, TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(choiceGroup)
}
JR.defineMethod(GameFeatureFormUtil.jclass, "jm_getChoiceGroup_3", GameFeatureFormUtil.jvm_getChoiceGroup_3)

GameFeatureFormUtil.jvm_addChoiceGroup_3 <- function(this, form, hashtable, option) {
        stringMaker <- StringMaker.jnew_0()
        ADDING_CHOICE_GROUP <- "Adding Choice Group: "
        ADD_CHOICE_GROUP <- "addChoiceGroup"
        size <- JR.send(hashtable, "jm_size_0")
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        name <- NULL
        {
            index <- 0
            while (index < size) {
            name <- JR.aget(objectArray, index)
            JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", ADDING_CHOICE_GROUP), "jm_append_1", name)), this, ADD_CHOICE_GROUP)
            JR.send(this$meUtil, "jm_appendItem_2", form, JR.send(this, "jm_getChoiceGroup_3", hashtable, name, option))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureFormUtil.jclass, "jm_addChoiceGroup_3", GameFeatureFormUtil.jvm_addChoiceGroup_3)

GameFeatureFormUtil.jvm_setDefault_1 <- function(this, form) {
        size <- JR.send(form, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            item <- JR.send(form, "jm_get_1", index)
            if (JR.instanceOf(item, GameConfigurationGauge.jclass)) {
                JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_setDefault_1", item)
            } else if (JR.instanceOf(item, ChoiceGroup.jclass)) {
                JR.send(GameFeatureUtil.jm_getInstance_0(), "jm_setDefault_1", item)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureFormUtil.jclass, "jm_setDefault_1", GameFeatureFormUtil.jvm_setDefault_1)



