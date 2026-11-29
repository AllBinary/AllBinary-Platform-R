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
# package org.allbinary.input.motion.touch.action

DiagonalDownLeftTouchInputToGameKeyEventAction.jclass <- JR.newClass("DiagonalDownLeftTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance <- NULL
DiagonalDownLeftTouchInputToGameKeyEventAction.jclinitDone <- FALSE
DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!DiagonalDownLeftTouchInputToGameKeyEventAction.jclinitDone) {
        DiagonalDownLeftTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance <- function() { DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit(); DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance }
DiagonalDownLeftTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit(); DiagonalDownLeftTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DiagonalDownLeftTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DiagonalDownLeftTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Diagonal Down Left Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DIAGONAL_DOWN_LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DiagonalDownLeftTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DiagonalDownLeftTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DiagonalDownLeftTouchInputToGameKeyEventAction.jclass); DiagonalDownLeftTouchInputToGameKeyEventAction.jinit_0(this); this }

DiagonalDownLeftTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DiagonalDownLeftTouchInputToGameKeyEventAction.jsetstatic_instance(DiagonalDownLeftTouchInputToGameKeyEventAction.jnew_0())
        }
        return(DiagonalDownLeftTouchInputToGameKeyEventAction.jstatic_instance())
}



