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

CurrentlyPressedTouchButtonSingletonDebug.jclass <- JR.newClass("CurrentlyPressedTouchButtonSingletonDebug", function() CurrentlyPressedTouchButtonSingleton.jclass, function() list(),
    list(string = NULL, listString = NULL, appendText = NULL, PRESSED_AND_FIRED = NULL, PRESSED_AND_NOT_FIRED = NULL, ASSOCIATED_RELEASED_AND_FIRED = NULL, RELEASED_AND_FIRED = NULL, RELEASED_AND_FIRED_2 = NULL, RELEASED_AND_NOT_FIRED = NULL), FALSE)
CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC <- NULL
CurrentlyPressedTouchButtonSingletonDebug.jclinitDone <- FALSE
CurrentlyPressedTouchButtonSingletonDebug.jclinit <- function() {
    if (!CurrentlyPressedTouchButtonSingletonDebug.jclinitDone) {
        CurrentlyPressedTouchButtonSingletonDebug.jclinitDone <<- TRUE
        CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC <<- CurrentlyPressedTouchButtonSingletonDebug.jnew_0()
    }
    invisible(NULL)
}
CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC <- function() { CurrentlyPressedTouchButtonSingletonDebug.jclinit(); CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC }
CurrentlyPressedTouchButtonSingletonDebug.jsetstatic_instanceC <- function(jvalue) { CurrentlyPressedTouchButtonSingletonDebug.jclinit(); CurrentlyPressedTouchButtonSingletonDebug.jcell_instanceC <<- jvalue; invisible(jvalue) }

CurrentlyPressedTouchButtonSingletonDebug.jfields <- function(this) {
    this$string <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$listString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$appendText <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$PRESSED_AND_FIRED <- "pressed & fired"
    this$PRESSED_AND_NOT_FIRED <- "pressed in button but not fired"
    this$ASSOCIATED_RELEASED_AND_FIRED <- "assoc. rel & fired"
    this$RELEASED_AND_FIRED <- "rel & fired 1"
    this$RELEASED_AND_FIRED_2 <- "rel & fired 2"
    this$RELEASED_AND_NOT_FIRED <- "rel & not fired"
    invisible(NULL)
}
CurrentlyPressedTouchButtonSingletonDebug.jinit_0 <- function(this) {
    CurrentlyPressedTouchButtonSingleton.jinit_0(this)
    CurrentlyPressedTouchButtonSingletonDebug.jfields(this)
    invisible(this)
}
CurrentlyPressedTouchButtonSingletonDebug.jnew_0 <- function() { this <- JR.newObject(CurrentlyPressedTouchButtonSingletonDebug.jclass); CurrentlyPressedTouchButtonSingletonDebug.jinit_0(this); this }

CurrentlyPressedTouchButtonSingletonDebug.jm_getInstance_0 <- function() {
        return(CurrentlyPressedTouchButtonSingletonDebug.jstatic_instanceC())
}

CurrentlyPressedTouchButtonSingletonDebug.jvm_appendTouchButtonInput_2 <- function(this, append, touchButtonInput) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.toString(touchButtonInput))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", append)
        this$appendText <- JR.toString(stringBuffer)
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_appendTouchButtonInput_2", CurrentlyPressedTouchButtonSingletonDebug.jvm_appendTouchButtonInput_2)

CurrentlyPressedTouchButtonSingletonDebug.jvm_append_1 <- function(this, append) {
        this$appendText <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$appendText), "jm_append_1", append))
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_append_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_append_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_clearLog_2 <- function(this, x, y) {
        this$appendText <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", GPoint.jm_toStringStatic_3(x, y, 0)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")))
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_clearLog_2", CurrentlyPressedTouchButtonSingletonDebug.jvm_clearLog_2)

CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndNotFired_0 <- function(this) {
        JR.send(this, "jm_append_1", this$RELEASED_AND_NOT_FIRED)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_releaseAndNotFired_0", CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndNotFired_0)

CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFired_1 <- function(this, touchButtonInput) {
        JR.send(this, "jm_appendTouchButtonInput_2", this$RELEASED_AND_FIRED, touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_releaseAndFired_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFired_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFired2_1 <- function(this, touchButtonInput) {
        JR.send(this, "jm_appendTouchButtonInput_2", this$RELEASED_AND_FIRED_2, touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_releaseAndFired2_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFired2_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFiredAssociated_1 <- function(this, touchButtonInput) {
        JR.send(this, "jm_appendTouchButtonInput_2", this$ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_releaseAndFiredAssociated_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_releaseAndFiredAssociated_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_pressedAndFired_1 <- function(this, touchButtonInput) {
        JR.send(this, "jm_appendTouchButtonInput_2", this$PRESSED_AND_FIRED, touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_pressedAndFired_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_pressedAndFired_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_pressedAndNotFired_1 <- function(this, touchButtonInput) {
        JR.send(this, "jm_appendTouchButtonInput_2", this$PRESSED_AND_NOT_FIRED, touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_pressedAndNotFired_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_pressedAndNotFired_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_removeAt_1 <- function(this, index) {
        touchButtonInput <- JR.sendSuper(CurrentlyPressedTouchButtonSingletonDebug.jclass, this, "jm_removeAt_1", index)
        this$listString <- JR.toString(this$list)
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
        return(touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_removeAt_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_removeAt_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_remove_1 <- function(this, touchButtonInput) {
        isRemoved <- JR.sendSuper(CurrentlyPressedTouchButtonSingletonDebug.jclass, this, "jm_remove_1", touchButtonInput)
        this$listString <- JR.toString(this$list)
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
        return(isRemoved)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_remove_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_remove_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_add_1 <- function(this, touchButtonInput) {
        JR.sendSuper(CurrentlyPressedTouchButtonSingletonDebug.jclass, this, "jm_add_1", touchButtonInput)
        this$listString <- JR.toString(this$list)
        this$string <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$listString), "jm_append_1", this$appendText))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_add_1", CurrentlyPressedTouchButtonSingletonDebug.jvm_add_1)

CurrentlyPressedTouchButtonSingletonDebug.jvm_toString_0 <- function(this) {
        return(this$string)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingletonDebug.jclass, "jm_toString_0", CurrentlyPressedTouchButtonSingletonDebug.jvm_toString_0)



