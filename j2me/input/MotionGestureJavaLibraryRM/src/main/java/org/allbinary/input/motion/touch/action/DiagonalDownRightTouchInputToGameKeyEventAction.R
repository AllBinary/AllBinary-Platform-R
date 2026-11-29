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

DiagonalDownRightTouchInputToGameKeyEventAction.jclass <- JR.newClass("DiagonalDownRightTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance <- NULL
DiagonalDownRightTouchInputToGameKeyEventAction.jclinitDone <- FALSE
DiagonalDownRightTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!DiagonalDownRightTouchInputToGameKeyEventAction.jclinitDone) {
        DiagonalDownRightTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance <- function() { DiagonalDownRightTouchInputToGameKeyEventAction.jclinit(); DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance }
DiagonalDownRightTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DiagonalDownRightTouchInputToGameKeyEventAction.jclinit(); DiagonalDownRightTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DiagonalDownRightTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Diagonal Down Right Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DIAGONAL_DOWN_RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DiagonalDownRightTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DiagonalDownRightTouchInputToGameKeyEventAction.jclass); DiagonalDownRightTouchInputToGameKeyEventAction.jinit_0(this); this }

DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DiagonalDownRightTouchInputToGameKeyEventAction.jsetstatic_instance(DiagonalDownRightTouchInputToGameKeyEventAction.jnew_0())
        }
        return(DiagonalDownRightTouchInputToGameKeyEventAction.jstatic_instance())
}



