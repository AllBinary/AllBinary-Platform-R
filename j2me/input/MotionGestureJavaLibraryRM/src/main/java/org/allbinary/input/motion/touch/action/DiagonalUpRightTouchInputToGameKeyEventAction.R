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

DiagonalUpRightTouchInputToGameKeyEventAction.jclass <- JR.newClass("DiagonalUpRightTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance <- NULL
DiagonalUpRightTouchInputToGameKeyEventAction.jclinitDone <- FALSE
DiagonalUpRightTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!DiagonalUpRightTouchInputToGameKeyEventAction.jclinitDone) {
        DiagonalUpRightTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance <- function() { DiagonalUpRightTouchInputToGameKeyEventAction.jclinit(); DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance }
DiagonalUpRightTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DiagonalUpRightTouchInputToGameKeyEventAction.jclinit(); DiagonalUpRightTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DiagonalUpRightTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Diagonal Up Right Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DIAGONAL_UP_RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DiagonalUpRightTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DiagonalUpRightTouchInputToGameKeyEventAction.jclass); DiagonalUpRightTouchInputToGameKeyEventAction.jinit_0(this); this }

DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DiagonalUpRightTouchInputToGameKeyEventAction.jsetstatic_instance(DiagonalUpRightTouchInputToGameKeyEventAction.jnew_0())
        }
        return(DiagonalUpRightTouchInputToGameKeyEventAction.jstatic_instance())
}



