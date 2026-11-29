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

GameFeatureUtil.jclass <- JR.newClass("GameFeatureUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, tsUtil = NULL, enumerationUtil = NULL, ON_GAME_FEATURE_CHANGE = NULL, GAME_FEATURE_CHANGED = NULL), FALSE)
GameFeatureUtil.jcell_instance <- NULL
GameFeatureUtil.jclinitDone <- FALSE
GameFeatureUtil.jclinit <- function() {
    if (!GameFeatureUtil.jclinitDone) {
        GameFeatureUtil.jclinitDone <<- TRUE
        GameFeatureUtil.jcell_instance <<- GameFeatureUtil.jnew_0()
    }
    invisible(NULL)
}
GameFeatureUtil.jstatic_instance <- function() { GameFeatureUtil.jclinit(); GameFeatureUtil.jcell_instance }
GameFeatureUtil.jsetstatic_instance <- function(jvalue) { GameFeatureUtil.jclinit(); GameFeatureUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameFeatureUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    this$ON_GAME_FEATURE_CHANGE <- "onGameFeatureChange"
    this$GAME_FEATURE_CHANGED <- "Game Feature Changed: "
    invisible(NULL)
}
GameFeatureUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameFeatureUtil.jfields(this)
    invisible(this)
}
GameFeatureUtil.jnew_0 <- function() { this <- JR.newObject(GameFeatureUtil.jclass); GameFeatureUtil.jinit_0(this); this }

GameFeatureUtil.jm_getInstance_0 <- function() {
        return(GameFeatureUtil.jstatic_instance())
}

GameFeatureUtil.jvm_setDefault_1 <- function(this, choiceGroup) {
        stringBuffer <- StringMaker.jnew_0()
        METHOD_NAME <- "setDefault"
        SELECTED_ARRAY_RETURN <- "selectedArray_return["
        SELECTED_SEP <- "] = "
        selectedArray_return <- JR.newArray(FALSE, JR.send(choiceGroup, "jm_size_0"))
        total <- JR.send(choiceGroup, "jm_getSelectedFlags_1", selectedArray_return)
        JR.send(stringBuffer, "jm_append_1", "Multiple Total Choices: ")
        JR.send(stringBuffer, "jm_appendint_1", total)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
        features <- Features.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(selectedArray_return)) {
            isSelected <- JR.aget(selectedArray_return, index)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", SELECTED_ARRAY_RETURN)
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", SELECTED_SEP)
            JR.send(stringBuffer, "jm_appendboolean_1", isSelected)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
            selectedChoiceLabel <- JR.send(choiceGroup, "jm_getString_1", index)
            gameFeature <- Feature.jm_getInstance_1(selectedChoiceLabel)
            if (JR.send(features, "jm_isDefault_1", gameFeature)) {
                JR.send(features, "jm_add_1", gameFeature)
                JR.send(choiceGroup, "jm_setSelectedIndex_2", index, TRUE)
            } else {
                JR.send(features, "jm_remove_1", gameFeature)
                JR.send(choiceGroup, "jm_setSelectedIndex_2", index, FALSE)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_setDefault_1", GameFeatureUtil.jvm_setDefault_1)

GameFeatureUtil.jvm_updateMultiple_1 <- function(this, choiceGroup) {
        stringBuffer <- StringMaker.jnew_0()
        METHOD_NAME <- "updateMultiple"
        SELECTED_ARRAY_RETURN <- "selectedArray_return["
        SELECTED_SEP <- "] = "
        selectedArray_return <- JR.newArray(FALSE, JR.send(choiceGroup, "jm_size_0"))
        total <- JR.send(choiceGroup, "jm_getSelectedFlags_1", selectedArray_return)
        JR.send(stringBuffer, "jm_append_1", "Multiple Total Choices: ")
        JR.send(stringBuffer, "jm_appendint_1", total)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
        features <- Features.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(selectedArray_return)) {
            isSelected <- JR.aget(selectedArray_return, index)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", SELECTED_ARRAY_RETURN)
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", SELECTED_SEP)
            JR.send(stringBuffer, "jm_appendboolean_1", isSelected)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
            selectedChoiceLabel <- JR.send(choiceGroup, "jm_getString_1", index)
            gameFeature <- Feature.jm_getInstance_1(selectedChoiceLabel)
            if (!isSelected && JR.send(features, "jm_isFeature_1", gameFeature)) {
                JR.send(features, "jm_remove_1", gameFeature)
            } else if (isSelected && !JR.send(features, "jm_isFeature_1", gameFeature)) {
                JR.send(features, "jm_add_1", gameFeature)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_updateMultiple_1", GameFeatureUtil.jvm_updateMultiple_1)

GameFeatureUtil.jvm_updateExclusiveForChoiceGroup_1 <- function(this, choiceGroup) {
        stringBuffer <- StringMaker.jnew_0()
        METHOD_NAME <- "updateExclusive"
        SELECTED_ARRAY_RETURN <- "selectedArray_return["
        SELECTED_SEP <- "] = "
        selectedArray_return <- JR.newArray(FALSE, JR.send(choiceGroup, "jm_size_0"))
        total <- JR.send(choiceGroup, "jm_getSelectedFlags_1", selectedArray_return)
        JR.send(stringBuffer, "jm_append_1", "Exclusive Total Choices: 1==")
        JR.send(stringBuffer, "jm_appendint_1", total)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
        {
            index <- 0
            while (index < JR.alength(selectedArray_return)) {
            isSelected <- JR.aget(selectedArray_return, index)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", SELECTED_ARRAY_RETURN)
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", SELECTED_SEP)
            JR.send(stringBuffer, "jm_appendboolean_1", isSelected)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, METHOD_NAME)
            if (isSelected) {
                selectedChoiceLabel <- JR.send(choiceGroup, "jm_getString_1", index)
                JR.send(this, "jm_updateExclusive_1", selectedChoiceLabel)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_updateExclusiveForChoiceGroup_1", GameFeatureUtil.jvm_updateExclusiveForChoiceGroup_1)

GameFeatureUtil.jvm_isExclusive_1 <- function(this, itemLabel) {
        enumeration <- JR.send(JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0"), "jm_keys_0")
        name <- NULL
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            name <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
            if (JR.send(this$tsUtil, "jm_compareTo_2", itemLabel, name) == 0) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_isExclusive_1", GameFeatureUtil.jvm_isExclusive_1)

GameFeatureUtil.jvm_updateExclusive_1 <- function(this, selectedChoiceLabel) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "ITEM_LABEL")), "jm_append_1", selectedChoiceLabel)), this, "updateExclusive")
        gameFeature <- Feature.jm_getInstance_1(selectedChoiceLabel)
        hashtable <- JR.send(GameFeatureChoiceGroups.jm_getExclusiveInstance_0(), "jm_get_0")
        objectArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", hashtable)
        basicArrayList <- NULL
        anyType <- NULL
        size <- JR.alength(objectArray)
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(objectArray, index)
            basicArrayList <- JR.send(hashtable, "jm_get_1", anyType)
            JR.send(this, "jm_updateExclusiveList_2", gameFeature, basicArrayList)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_updateExclusive_1", GameFeatureUtil.jvm_updateExclusive_1)

GameFeatureUtil.jvm_updateExclusiveList_2 <- function(this, gameFeature, list) {
        if (JR.send(list, "jm_contains_1", gameFeature)) {
            features <- Features.jm_getInstance_0()
            addIndex <- JR.send(list, "jm_indexOf_1", gameFeature)
            size <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                if (addIndex != index) {
                    JR.send(features, "jm_remove_1", JR.aget(JR.get(list, "objectArray"), index))
                } else {
                    JR.send(features, "jm_add_1", JR.aget(JR.get(list, "objectArray"), index))
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(GameFeatureUtil.jclass, "jm_updateExclusiveList_2", GameFeatureUtil.jvm_updateExclusiveList_2)



