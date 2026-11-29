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

J2MEKeyFactory.jclass <- JR.newClass("J2MEKeyFactory", function() JObject.jclass, function() list(),
    list(gameKeyFactory = NULL), FALSE)
J2MEKeyFactory.jcell_instance <- NULL
J2MEKeyFactory.jclinitDone <- FALSE
J2MEKeyFactory.jclinit <- function() {
    if (!J2MEKeyFactory.jclinitDone) {
        J2MEKeyFactory.jclinitDone <<- TRUE
        J2MEKeyFactory.jcell_instance <<- J2MEKeyFactory.jnew_0()
    }
    invisible(NULL)
}
J2MEKeyFactory.jstatic_instance <- function() { J2MEKeyFactory.jclinit(); J2MEKeyFactory.jcell_instance }
J2MEKeyFactory.jsetstatic_instance <- function(jvalue) { J2MEKeyFactory.jclinit(); J2MEKeyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

J2MEKeyFactory.jfields <- function(this) {
    this$gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
    invisible(NULL)
}

J2MEKeyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    J2MEKeyFactory.jfields(this)
    invisible(this)
}
J2MEKeyFactory.jnew_0 <- function() { this <- JR.newObject(J2MEKeyFactory.jclass); J2MEKeyFactory.jinit_0(this); this }

J2MEKeyFactory.jm_getInstance_0 <- function() {
        return(J2MEKeyFactory.jstatic_instance())
}

J2MEKeyFactory.jvm_init_0 <- function(this) {
        gameKeyArray <- JR.arrayOf(list(), JR.get(this$gameKeyFactory, "DOWN"), JR.get(this$gameKeyFactory, "FIRE"), JR.get(this$gameKeyFactory, "GAME_A"), JR.get(this$gameKeyFactory, "GAME_B"), JR.get(this$gameKeyFactory, "GAME_C"), JR.get(this$gameKeyFactory, "GAME_D"), JR.get(this$gameKeyFactory, "KEY_NUM0"), JR.get(this$gameKeyFactory, "KEY_NUM1"), JR.get(this$gameKeyFactory, "KEY_NUM2"), JR.get(this$gameKeyFactory, "KEY_NUM3"), JR.get(this$gameKeyFactory, "KEY_NUM4"), JR.get(this$gameKeyFactory, "KEY_NUM5"), JR.get(this$gameKeyFactory, "KEY_NUM6"), JR.get(this$gameKeyFactory, "KEY_NUM7"), JR.get(this$gameKeyFactory, "KEY_NUM8"), JR.get(this$gameKeyFactory, "KEY_NUM9"), JR.get(this$gameKeyFactory, "KEY_POUND"), JR.get(this$gameKeyFactory, "KEY_STAR"), JR.get(this$gameKeyFactory, "LEFT"), JR.get(this$gameKeyFactory, "LEVEL_DOWN"), JR.get(this$gameKeyFactory, "LEVEL_UP"), JR.get(this$gameKeyFactory, "NONE"), JR.get(this$gameKeyFactory, "RIGHT"), JR.get(this$gameKeyFactory, "UP"))
        inputFactory <- InputFactory.jm_getInstance_0()
        {
            index <- JR.alength(gameKeyArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(inputFactory, "jm_add_2", JR.send(JR.aget(gameKeyArray, index), "jm_getId_0"), JR.aget(gameKeyArray, index))
            }
        }
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_init_0", J2MEKeyFactory.jvm_init_0)

J2MEKeyFactory.jvm_isSubmission_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "FIRE"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isSubmission_1", J2MEKeyFactory.jvm_isSubmission_1)

J2MEKeyFactory.jvm_isDelete_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "GAME_D"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isDelete_1", J2MEKeyFactory.jvm_isDelete_1)

J2MEKeyFactory.jvm_isBackSpace_1 <- function(this, input) {
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isBackSpace_1", J2MEKeyFactory.jvm_isBackSpace_1)

J2MEKeyFactory.jvm_isUp_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "UP"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isUp_1", J2MEKeyFactory.jvm_isUp_1)

J2MEKeyFactory.jvm_isDown_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "DOWN"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isDown_1", J2MEKeyFactory.jvm_isDown_1)

J2MEKeyFactory.jvm_isLeft_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "LEFT"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isLeft_1", J2MEKeyFactory.jvm_isLeft_1)

J2MEKeyFactory.jvm_isRight_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "RIGHT"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isRight_1", J2MEKeyFactory.jvm_isRight_1)

J2MEKeyFactory.jvm_isEnter_1 <- function(this, input) {
        if (JR.same(input, JR.get(this$gameKeyFactory, "FIRE"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(J2MEKeyFactory.jclass, "jm_isEnter_1", J2MEKeyFactory.jvm_isEnter_1)



