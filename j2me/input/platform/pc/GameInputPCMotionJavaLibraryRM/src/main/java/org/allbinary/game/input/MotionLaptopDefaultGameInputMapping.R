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

MotionLaptopDefaultGameInputMapping.jclass <- JR.newClass("MotionLaptopDefaultGameInputMapping", function() PersistentInputMapping.jclass, function() list(),
    list(), FALSE)
MotionLaptopDefaultGameInputMapping.jclinitDone <- FALSE
MotionLaptopDefaultGameInputMapping.jclinit <- function() {
    if (!MotionLaptopDefaultGameInputMapping.jclinitDone) {
        MotionLaptopDefaultGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionLaptopDefaultGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}

MotionLaptopDefaultGameInputMapping.jinit_0 <- function(this) {
        PersistentInputMapping.jinit_1(this, JR.get(GamePersistanceStrings.jm_getInstance_0(), "DEFAULT_INPUT_MAPPING_RECORD_ID"))
        MotionLaptopDefaultGameInputMapping.jfields(this)
        pcKeyFactory <- PCKeyFactory.jm_getInstance_0()
        inputToGameKeyMapping <- JR.send(this, "jm_getInputMapping_0")
        gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
        touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
        basicTouchInputFactory <- BasicTouchInputFactory.jm_getInstance_0()
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "FIRE"), JR.get(pcKeyFactory, "ENTER"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(pcKeyFactory, "FOUR"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(pcKeyFactory, "j_P"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM1"), JR.get(pcKeyFactory, "p"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "DPAD_UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "DPAD_DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "DPAD_LEFT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "DPAD_RIGHT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(pcKeyFactory, "j_Y"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(pcKeyFactory, "j_I"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "j_U"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "j_H"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "j_J"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "j_N"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM5"), JR.get(pcKeyFactory, "j_M"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(pcKeyFactory, "y"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(pcKeyFactory, "i"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "u"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "h"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "j"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "n"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM5"), JR.get(pcKeyFactory, "m"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(pcKeyFactory, "j_Q"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(pcKeyFactory, "j_E"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "j_W"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "j_A"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "j_D"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "j_S"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM5"), JR.get(pcKeyFactory, "j_X"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM7"), JR.get(pcKeyFactory, "q"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM9"), JR.get(pcKeyFactory, "e"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(pcKeyFactory, "w"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(pcKeyFactory, "a"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(pcKeyFactory, "d"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(pcKeyFactory, "s"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM5"), JR.get(pcKeyFactory, "x"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "UP"), JR.get(touchMotionGestureFactory, "UP"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "DOWN"), JR.get(touchMotionGestureFactory, "DOWN"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEFT"), JR.get(touchMotionGestureFactory, "LEFT"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "RIGHT"), JR.get(touchMotionGestureFactory, "RIGHT"))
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
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM3"), JR.get(pcKeyFactory, "THREE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM0"), JR.get(pcKeyFactory, "ZERO"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM0"), JR.get(pcKeyFactory, "ONE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_NUM0"), JR.get(pcKeyFactory, "SPACE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_POUND"), JR.get(pcKeyFactory, "DEL"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_POUND"), JR.get(pcKeyFactory, "TWO"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_STAR"), JR.get(pcKeyFactory, "ESCAPE"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "KEY_STAR"), JR.get(pcKeyFactory, "STAR"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEVEL_DOWN"), JR.get(pcKeyFactory, "COMMA"))
        JR.send(inputToGameKeyMapping, "jm_add_2", JR.get(gameKeyFactory, "LEVEL_UP"), JR.get(pcKeyFactory, "PERIOD"))
    invisible(this)
}
MotionLaptopDefaultGameInputMapping.jnew_0 <- function() { this <- JR.newObject(MotionLaptopDefaultGameInputMapping.jclass); MotionLaptopDefaultGameInputMapping.jinit_0(this); this }



