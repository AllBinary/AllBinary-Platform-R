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
# package org.allbinary.game.layer

AllBinaryGameLayerManager.jclass <- JR.newClass("AllBinaryGameLayerManager", function() AllBinaryLayerManager.jclass, function() list(),
    list(backgroundBasicColor = NULL, foregroundBasicColor = NULL, gameInfo = NULL, playerGameInputCompositeInterface = NULL), FALSE)
AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER <- NULL
AllBinaryGameLayerManager.jcell_ID <- NULL
AllBinaryGameLayerManager.jclinitDone <- FALSE
AllBinaryGameLayerManager.jclinit <- function() {
    if (!AllBinaryGameLayerManager.jclinitDone) {
        AllBinaryGameLayerManager.jclinitDone <<- TRUE
        AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        AllBinaryGameLayerManager.jcell_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 22)
    }
    invisible(NULL)
}
AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER <- function() { AllBinaryGameLayerManager.jclinit(); AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER }
AllBinaryGameLayerManager.jsetstatic_NULL_ALLBINARY_LAYER_MANAGER <- function(jvalue) { AllBinaryGameLayerManager.jclinit(); AllBinaryGameLayerManager.jcell_NULL_ALLBINARY_LAYER_MANAGER <<- jvalue; invisible(jvalue) }
AllBinaryGameLayerManager.jstatic_ID <- function() { AllBinaryGameLayerManager.jclinit(); AllBinaryGameLayerManager.jcell_ID }
AllBinaryGameLayerManager.jsetstatic_ID <- function(jvalue) { AllBinaryGameLayerManager.jclinit(); AllBinaryGameLayerManager.jcell_ID <<- jvalue; invisible(jvalue) }

AllBinaryGameLayerManager.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$playerGameInputCompositeInterface <- NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE()
    invisible(NULL)
}

AllBinaryGameLayerManager.jinit_3 <- function(this, backgroundBasicColor, foregroundBasicColor, gameInfo) {
    AllBinaryLayerManager.jinit_0(this)
    AllBinaryGameLayerManager.jfields(this)
        this$backgroundBasicColor <- backgroundBasicColor
        this$foregroundBasicColor <- foregroundBasicColor
        itemColorFactory <- ItemColorFactory.jm_getInstance_0()
        JR.set(itemColorFactory, "INVERT_PAINT", JR.send(this$backgroundBasicColor, "jm_intValue_0"))
        JR.set(itemColorFactory, "PAINT", JR.send(this$foregroundBasicColor, "jm_intValue_0"))
        this$gameInfo <- gameInfo
    invisible(this)
}
AllBinaryGameLayerManager.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AllBinaryGameLayerManager.jclass); AllBinaryGameLayerManager.jinit_3(this, jp1, jp2, jp3); this }

AllBinaryGameLayerManager.jm_getNullInstance_0 <- function() {
        if (JR.same(AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AllBinaryGameLayerManager.jsetstatic_NULL_ALLBINARY_LAYER_MANAGER(AllBinaryGameLayerManager.jnew_3(JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), GameInfo.jstatic_NONE()))
        }
        return(AllBinaryGameLayerManager.jstatic_NULL_ALLBINARY_LAYER_MANAGER())
}

AllBinaryGameLayerManager.jvm_getLayerManager_0 <- function(this) {
        return(this)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_getLayerManager_0", AllBinaryGameLayerManager.jvm_getLayerManager_0)

AllBinaryGameLayerManager.jvm_init_0 <- function(this) {
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_init_0", AllBinaryGameLayerManager.jvm_init_0)

AllBinaryGameLayerManager.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(this$backgroundBasicColor)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_getBackgroundBasicColor_0", AllBinaryGameLayerManager.jvm_getBackgroundBasicColor_0)

AllBinaryGameLayerManager.jvm_setBackgroundBasicColor_1 <- function(this, backgroundBasicColor) {
        this$backgroundBasicColor <- backgroundBasicColor
        JR.set(ItemColorFactory.jm_getInstance_0(), "INVERT_PAINT", JR.send(this$backgroundBasicColor, "jm_intValue_0"))
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_setBackgroundBasicColor_1", AllBinaryGameLayerManager.jvm_setBackgroundBasicColor_1)

AllBinaryGameLayerManager.jvm_getForegroundBasicColor_0 <- function(this) {
        return(this$foregroundBasicColor)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_getForegroundBasicColor_0", AllBinaryGameLayerManager.jvm_getForegroundBasicColor_0)

AllBinaryGameLayerManager.jvm_setForegroundBasicColor_1 <- function(this, foregroundBasicColor) {
        this$foregroundBasicColor <- foregroundBasicColor
        JR.set(ItemColorFactory.jm_getInstance_0(), "PAINT", JR.send(this$foregroundBasicColor, "jm_intValue_0"))
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_setForegroundBasicColor_1", AllBinaryGameLayerManager.jvm_setForegroundBasicColor_1)

AllBinaryGameLayerManager.jvm_getGameInfo_0 <- function(this) {
        return(this$gameInfo)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_getGameInfo_0", AllBinaryGameLayerManager.jvm_getGameInfo_0)

AllBinaryGameLayerManager.jvm_setGameInfo_1 <- function(this, gameInfo) {
        this$gameInfo <- gameInfo
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_setGameInfo_1", AllBinaryGameLayerManager.jvm_setGameInfo_1)

AllBinaryGameLayerManager.jvm_setLayerProcessorList_1 <- function(this, list) {
        layerProcessorInterfaceArray <- JR.newArray(NULL, JR.send(list, "jm_size_0"))
        size <- JR.alength(layerProcessorInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(layerProcessorInterfaceArray, index, JR.aget(JR.get(list, "objectArray"), index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_setLayerProcessorArray_1", layerProcessorInterfaceArray)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_setLayerProcessorList_1", AllBinaryGameLayerManager.jvm_setLayerProcessorList_1)

AllBinaryGameLayerManager.jvm_setPlayerGameInputCompositeInterface_1 <- function(this, playerGameInputCompositeInterface) {
        this$playerGameInputCompositeInterface <- playerGameInputCompositeInterface
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_setPlayerGameInputCompositeInterface_1", AllBinaryGameLayerManager.jvm_setPlayerGameInputCompositeInterface_1)

AllBinaryGameLayerManager.jvm_getPlayerGameInputCompositeInterface_0 <- function(this) {
        return(this$playerGameInputCompositeInterface)
}
JR.defineMethod(AllBinaryGameLayerManager.jclass, "jm_getPlayerGameInputCompositeInterface_0", AllBinaryGameLayerManager.jvm_getPlayerGameInputCompositeInterface_0)



