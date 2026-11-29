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

CurrentlyPressedTouchButtonSingleton.jclass <- JR.newClass("CurrentlyPressedTouchButtonSingleton", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
CurrentlyPressedTouchButtonSingleton.jcell_instance <- NULL
CurrentlyPressedTouchButtonSingleton.jclinitDone <- FALSE
CurrentlyPressedTouchButtonSingleton.jclinit <- function() {
    if (!CurrentlyPressedTouchButtonSingleton.jclinitDone) {
        CurrentlyPressedTouchButtonSingleton.jclinitDone <<- TRUE
        CurrentlyPressedTouchButtonSingleton.jcell_instance <<- CurrentlyPressedTouchButtonSingleton.jnew_0()
    }
    invisible(NULL)
}
CurrentlyPressedTouchButtonSingleton.jstatic_instance <- function() { CurrentlyPressedTouchButtonSingleton.jclinit(); CurrentlyPressedTouchButtonSingleton.jcell_instance }
CurrentlyPressedTouchButtonSingleton.jsetstatic_instance <- function(jvalue) { CurrentlyPressedTouchButtonSingleton.jclinit(); CurrentlyPressedTouchButtonSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

CurrentlyPressedTouchButtonSingleton.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

CurrentlyPressedTouchButtonSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CurrentlyPressedTouchButtonSingleton.jfields(this)
    invisible(this)
}
CurrentlyPressedTouchButtonSingleton.jnew_0 <- function() { this <- JR.newObject(CurrentlyPressedTouchButtonSingleton.jclass); CurrentlyPressedTouchButtonSingleton.jinit_0(this); this }

CurrentlyPressedTouchButtonSingleton.jm_getInstance_0 <- function() {
        return(CurrentlyPressedTouchButtonSingleton.jstatic_instance())
}

CurrentlyPressedTouchButtonSingleton.jvm_size_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_size_0", CurrentlyPressedTouchButtonSingleton.jvm_size_0)

CurrentlyPressedTouchButtonSingleton.jvm_removeAt_1 <- function(this, index) {
        return(JR.send(this$list, "jm_removeAt_1", index))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_removeAt_1", CurrentlyPressedTouchButtonSingleton.jvm_removeAt_1)

CurrentlyPressedTouchButtonSingleton.jvm_remove_1 <- function(this, touchButtonInput) {
        return(JR.send(this$list, "jm_remove_1", touchButtonInput))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_remove_1", CurrentlyPressedTouchButtonSingleton.jvm_remove_1)

CurrentlyPressedTouchButtonSingleton.jvm_get_1 <- function(this, index) {
        return(JR.aget(JR.get(this$list, "objectArray"), index))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_get_1", CurrentlyPressedTouchButtonSingleton.jvm_get_1)

CurrentlyPressedTouchButtonSingleton.jvm_contains_1 <- function(this, touchButtonInput) {
        return(JR.send(this$list, "jm_contains_1", touchButtonInput))
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_contains_1", CurrentlyPressedTouchButtonSingleton.jvm_contains_1)

CurrentlyPressedTouchButtonSingleton.jvm_add_1 <- function(this, touchButtonInput) {
        JR.send(this$list, "jm_add_1", touchButtonInput)
}
JR.defineMethod(CurrentlyPressedTouchButtonSingleton.jclass, "jm_add_1", CurrentlyPressedTouchButtonSingleton.jvm_add_1)



