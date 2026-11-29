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
# package org.allbinary.input.motion

CompleteMotionGestureInputToGameMotionGestureInput.jclass <- JR.newClass("CompleteMotionGestureInputToGameMotionGestureInput", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <- NULL
CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone <- FALSE
CompleteMotionGestureInputToGameMotionGestureInput.jclinit <- function() {
    if (!CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone) {
        CompleteMotionGestureInputToGameMotionGestureInput.jclinitDone <<- TRUE
        CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <<- CompleteMotionGestureInputToGameMotionGestureInput.jnew_0()
    }
    invisible(NULL)
}
CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance <- function() { CompleteMotionGestureInputToGameMotionGestureInput.jclinit(); CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance }
CompleteMotionGestureInputToGameMotionGestureInput.jsetstatic_instance <- function(jvalue) { CompleteMotionGestureInputToGameMotionGestureInput.jclinit(); CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance <<- jvalue; invisible(jvalue) }

CompleteMotionGestureInputToGameMotionGestureInput.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CompleteMotionGestureInputToGameMotionGestureInput.jfields(this)
    invisible(this)
}
CompleteMotionGestureInputToGameMotionGestureInput.jnew_0 <- function() { this <- JR.newObject(CompleteMotionGestureInputToGameMotionGestureInput.jclass); CompleteMotionGestureInputToGameMotionGestureInput.jinit_0(this); this }

CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0 <- function() {
        return(CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance())
}

CompleteMotionGestureInputToGameMotionGestureInput.jvm_init_0 <- function(this) {
        PreLogUtil.jm_put_3("No Touch Button = No Compound Motion Gestures", this, JR.get(this$commonStrings, "INIT"))
}
JR.defineMethod(CompleteMotionGestureInputToGameMotionGestureInput.jclass, "jm_init_0", CompleteMotionGestureInputToGameMotionGestureInput.jvm_init_0)



