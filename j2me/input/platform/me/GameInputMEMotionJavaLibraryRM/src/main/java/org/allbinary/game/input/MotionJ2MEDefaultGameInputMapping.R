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

MotionJ2MEDefaultGameInputMapping.jclass <- JR.newClass("MotionJ2MEDefaultGameInputMapping", function() PersistentInputMapping.jclass, function() list(),
    list(), FALSE)
MotionJ2MEDefaultGameInputMapping.jclinitDone <- FALSE
MotionJ2MEDefaultGameInputMapping.jclinit <- function() {
    if (!MotionJ2MEDefaultGameInputMapping.jclinitDone) {
        MotionJ2MEDefaultGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionJ2MEDefaultGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}

MotionJ2MEDefaultGameInputMapping.jinit_0 <- function(this) {
        PersistentInputMapping.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "DEFAULT_INPUT_MAPPING_RECORD_ID"))
        MotionJ2MEDefaultGameInputMapping.jfields(this)
        inputToGameKeyMapping <- JR.send(this, "jm_getInputMapping_0")
        gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(gameKeyFactory, "KEY_NUM2"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(gameKeyFactory, "KEY_NUM4"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(gameKeyFactory, "KEY_NUM6"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(gameKeyFactory, "KEY_NUM8"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(gameKeyFactory, "GAME_A"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM3"), JR.get(gameKeyFactory, "GAME_B"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(gameKeyFactory, "GAME_C"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(gameKeyFactory, "GAME_D"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEVEL_DOWN"), JR.get(gameKeyFactory, "LEVEL_DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEVEL_UP"), JR.get(gameKeyFactory, "LEVEL_UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(gameKeyFactory, "UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(gameKeyFactory, "DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(gameKeyFactory, "LEFT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(gameKeyFactory, "RIGHT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_POUND"), JR.get(gameKeyFactory, "KEY_POUND"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_STAR"), JR.get(gameKeyFactory, "KEY_STAR"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(gameKeyFactory, "KEY_NUM1"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM3"), JR.get(gameKeyFactory, "KEY_NUM3"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM5"), JR.get(gameKeyFactory, "KEY_NUM5"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(gameKeyFactory, "KEY_NUM7"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(gameKeyFactory, "KEY_NUM9"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM0"), JR.get(gameKeyFactory, "KEY_NUM0"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(gameKeyFactory, "FIRE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "LEFT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RIGHT"))
        basicTouchInputFactory <- BasicTouchInputFactory.jm_getInstance_0()
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(basicTouchInputFactory, "UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(basicTouchInputFactory, "LEFT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(basicTouchInputFactory, "RIGHT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(basicTouchInputFactory, "DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM0"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_FIVE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_FOUR"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_THREE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_TWO"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM3"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_ONE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM2"), JR.get(basicTouchInputFactory, "SPECIAL_BUTTON_SIX"))
    invisible(this)
}
MotionJ2MEDefaultGameInputMapping.jnew_0 <- function() { this <- JR.newObject(MotionJ2MEDefaultGameInputMapping.jclass); MotionJ2MEDefaultGameInputMapping.jinit_0(this); this }



