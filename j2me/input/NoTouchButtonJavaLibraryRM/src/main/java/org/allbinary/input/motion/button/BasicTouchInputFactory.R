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
# package org.allbinary.input.motion.button

BasicTouchInputFactory.jclass <- JR.newClass("BasicTouchInputFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, SPECIAL_BUTTON_SIX = NULL, SPECIAL_BUTTON_FIVE = NULL, SPECIAL_BUTTON_FOUR = NULL, SPECIAL_BUTTON_THREE = NULL, SPECIAL_BUTTON_TWO = NULL, SPECIAL_BUTTON_ONE = NULL, UP = NULL, LEFT = NULL, RIGHT = NULL, DOWN = NULL, NONE = NULL, initialized = FALSE, list = NULL), FALSE)
BasicTouchInputFactory.jcell_instance <- NULL
BasicTouchInputFactory.jclinitDone <- FALSE
BasicTouchInputFactory.jclinit <- function() {
    if (!BasicTouchInputFactory.jclinitDone) {
        BasicTouchInputFactory.jclinitDone <<- TRUE
        BasicTouchInputFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
BasicTouchInputFactory.jstatic_instance <- function() { BasicTouchInputFactory.jclinit(); BasicTouchInputFactory.jcell_instance }
BasicTouchInputFactory.jsetstatic_instance <- function(jvalue) { BasicTouchInputFactory.jclinit(); BasicTouchInputFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicTouchInputFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$SPECIAL_BUTTON_SIX <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 30), "Button 6")
    this$SPECIAL_BUTTON_FIVE <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 31), "Button 5")
    this$SPECIAL_BUTTON_FOUR <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 32), "Button 4")
    this$SPECIAL_BUTTON_THREE <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 33), "Button 3")
    this$SPECIAL_BUTTON_TWO <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 34), "Button 2")
    this$SPECIAL_BUTTON_ONE <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 35), "Button 1")
    this$UP <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 36), "Up Button")
    this$LEFT <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 37), "Left Button")
    this$RIGHT <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 38), "Right Button")
    this$DOWN <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 39), "Down Button")
    this$NONE <- TouchButtonInput.jnew_2(JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 40), "No Button")
    this$initialized <- FALSE
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
BasicTouchInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicTouchInputFactory.jfields(this)
    invisible(this)
}
BasicTouchInputFactory.jnew_0 <- function() { this <- JR.newObject(BasicTouchInputFactory.jclass); BasicTouchInputFactory.jinit_0(this); this }

BasicTouchInputFactory.jm_getInstance_0 <- function() {
        if (JR.same(BasicTouchInputFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            BasicTouchInputFactory.jsetstatic_instance(BasicTouchInputFactory.jnew_0())
        }
        return(BasicTouchInputFactory.jstatic_instance())
}

BasicTouchInputFactory.jvm_init_1 <- function(this, inputToGameKeyMapping) {
        if (!this$initialized) {
            this$initialized <- TRUE
            JR.send(this$list, "jm_add_1", this$UP)
            JR.send(this$list, "jm_add_1", this$LEFT)
            JR.send(this$list, "jm_add_1", this$RIGHT)
            JR.send(this$list, "jm_add_1", this$DOWN)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_TWO)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_FOUR)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_THREE)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_ONE)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_FIVE)
            JR.send(this$list, "jm_add_1", this$SPECIAL_BUTTON_SIX)
            JR.send(this, "jm_updateAllList_2", this$list, inputToGameKeyMapping)
        }
}
JR.defineMethod(BasicTouchInputFactory.jclass, "jm_init_1", BasicTouchInputFactory.jvm_init_1)

BasicTouchInputFactory.jvm_updateAll_1 <- function(this, inputToGameKeyMapping) {
        JR.send(this, "jm_updateAllList_2", JR.send(this, "jm_getList_0"), inputToGameKeyMapping)
}
JR.defineMethod(BasicTouchInputFactory.jclass, "jm_updateAll_1", BasicTouchInputFactory.jvm_updateAll_1)

BasicTouchInputFactory.jvm_updateAllList_2 <- function(this, list, inputToGameKeyMapping) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START")), "jm_appendint_1", JR.send(list, "jm_size_0"))), this, "updateAll")
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            touchButtonInput <- JR.send(list, "jm_get_1", index)
            JR.send(touchButtonInput, "jm_update_1", inputToGameKeyMapping)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(BasicTouchInputFactory.jclass, "jm_updateAllList_2", BasicTouchInputFactory.jvm_updateAllList_2)

BasicTouchInputFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(BasicTouchInputFactory.jclass, "jm_getList_0", BasicTouchInputFactory.jvm_getList_0)



