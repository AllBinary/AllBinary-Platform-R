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
# package org.allbinary.game.input

GameInput.jclass <- JR.newClass("GameInput", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, gameKeyEventList = NULL, removalGameKeyEventList = NULL, isRemoveDuplicateKeyPresses = FALSE), FALSE)
GameInput.jclinitDone <- FALSE
GameInput.jclinit <- function() {
    if (!GameInput.jclinitDone) {
        GameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameInput.jinit_2 <- function(this, gameKeyEventList, removalGameKeyEventList) {
    JObject.jinit_0(this)
    GameInput.jfields(this)
        this$gameKeyEventList <- gameKeyEventList
        this$removalGameKeyEventList <- removalGameKeyEventList
        this$isRemoveDuplicateKeyPresses <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "REMOVE_DUPLICATE_KEY_PRESSES"))
    invisible(this)
}
GameInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameInput.jclass); GameInput.jinit_2(this, jp1, jp2); this }

GameInput.jvm_add_1 <- function(this, gameKeyEvent) {
        if (this$isRemoveDuplicateKeyPresses && JR.send(this$gameKeyEventList, "jm_contains_1", gameKeyEvent)) {
            return(invisible(NULL))
        }
        if (!is.null(gameKeyEvent)) {
            JR.send(this$gameKeyEventList, "jm_add_1", gameKeyEvent)
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Danger Passed Null GameKeyEvent", this, JR.get(this$commonStrings, "ADD"))
        }
}
JR.defineMethod(GameInput.jclass, "jm_add_1", GameInput.jvm_add_1)

GameInput.jvm_addForRemoval_1 <- function(this, gameKeyEvent) {
        JR.send(this$removalGameKeyEventList, "jm_add_1", gameKeyEvent)
}
JR.defineMethod(GameInput.jclass, "jm_addForRemoval_1", GameInput.jvm_addForRemoval_1)

GameInput.jvm_isForRemoval_1 <- function(this, gameKeyEvent) {
        return(JR.send(this$removalGameKeyEventList, "jm_contains_1", gameKeyEvent))
}
JR.defineMethod(GameInput.jclass, "jm_isForRemoval_1", GameInput.jvm_isForRemoval_1)

GameInput.jvm_clear_0 <- function(this) {
        JR.send(this$gameKeyEventList, "jm_clear_0")
}
JR.defineMethod(GameInput.jclass, "jm_clear_0", GameInput.jvm_clear_0)

GameInput.jvm_removeNonAIInputGameKeyEvents_0 <- function(this) {
        list <- this$gameKeyEventList
        gameKeyEvent <- NULL
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            gameKeyEvent <- JR.aget(JR.get(list, "objectArray"), index)
            if (JR.send(gameKeyEvent, "jm_getSourceId_0") != 1) {
                JR.send(list, "jm_removeAt_1", index)
            }
            }
        }
}
JR.defineMethod(GameInput.jclass, "jm_removeNonAIInputGameKeyEvents_0", GameInput.jvm_removeNonAIInputGameKeyEvents_0)

GameInput.jvm_update_0 <- function(this) {
        removeList <- this$removalGameKeyEventList
        list <- this$gameKeyEventList
        size <- JR.send(removeList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(JR.get(removeList, "objectArray"), index)
            {
                index2 <- JR.send(list, "jm_size_0")
                while ({ jvalue <- JR.i32(index2 - 1); index2 <- jvalue; jvalue } >= 0) {
                if (JR.same(JR.aget(JR.get(list, "objectArray"), index2), anyType)) {
                    JR.send(list, "jm_removeAt_1", index2)
                }
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(removeList, "jm_clear_0")
}
JR.defineMethod(GameInput.jclass, "jm_update_0", GameInput.jvm_update_0)

GameInput.jvm_getRemovalGameKeyEventList_0 <- function(this) {
        return(this$removalGameKeyEventList)
}
JR.defineMethod(GameInput.jclass, "jm_getRemovalGameKeyEventList_0", GameInput.jvm_getRemovalGameKeyEventList_0)

GameInput.jvm_getGameKeyEventList_0 <- function(this) {
        return(this$gameKeyEventList)
}
JR.defineMethod(GameInput.jclass, "jm_getGameKeyEventList_0", GameInput.jvm_getGameKeyEventList_0)



