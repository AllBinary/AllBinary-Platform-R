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

RightTouchInputToGameKeyEventAction.jclass <- JR.newClass("RightTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
RightTouchInputToGameKeyEventAction.jcell_instance <- NULL
RightTouchInputToGameKeyEventAction.jclinitDone <- FALSE
RightTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!RightTouchInputToGameKeyEventAction.jclinitDone) {
        RightTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        RightTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RightTouchInputToGameKeyEventAction.jstatic_instance <- function() { RightTouchInputToGameKeyEventAction.jclinit(); RightTouchInputToGameKeyEventAction.jcell_instance }
RightTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { RightTouchInputToGameKeyEventAction.jclinit(); RightTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

RightTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

RightTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Right Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        RightTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
RightTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(RightTouchInputToGameKeyEventAction.jclass); RightTouchInputToGameKeyEventAction.jinit_0(this); this }

RightTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(RightTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RightTouchInputToGameKeyEventAction.jsetstatic_instance(RightTouchInputToGameKeyEventAction.jnew_0())
        }
        return(RightTouchInputToGameKeyEventAction.jstatic_instance())
}



