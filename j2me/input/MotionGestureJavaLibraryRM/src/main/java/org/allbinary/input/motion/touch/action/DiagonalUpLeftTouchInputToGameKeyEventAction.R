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

DiagonalUpLeftTouchInputToGameKeyEventAction.jclass <- JR.newClass("DiagonalUpLeftTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance <- NULL
DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitDone <- FALSE
DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitDone) {
        DiagonalUpLeftTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance <- function() { DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit(); DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance }
DiagonalUpLeftTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit(); DiagonalUpLeftTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DiagonalUpLeftTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DiagonalUpLeftTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Diagonal Up Left Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DIAGONAL_UP_LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DiagonalUpLeftTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DiagonalUpLeftTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DiagonalUpLeftTouchInputToGameKeyEventAction.jclass); DiagonalUpLeftTouchInputToGameKeyEventAction.jinit_0(this); this }

DiagonalUpLeftTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DiagonalUpLeftTouchInputToGameKeyEventAction.jsetstatic_instance(DiagonalUpLeftTouchInputToGameKeyEventAction.jnew_0())
        }
        return(DiagonalUpLeftTouchInputToGameKeyEventAction.jstatic_instance())
}



