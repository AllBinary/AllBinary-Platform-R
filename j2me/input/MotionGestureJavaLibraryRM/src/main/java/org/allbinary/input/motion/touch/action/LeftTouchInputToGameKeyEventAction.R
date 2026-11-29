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

LeftTouchInputToGameKeyEventAction.jclass <- JR.newClass("LeftTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
LeftTouchInputToGameKeyEventAction.jcell_instance <- NULL
LeftTouchInputToGameKeyEventAction.jclinitDone <- FALSE
LeftTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!LeftTouchInputToGameKeyEventAction.jclinitDone) {
        LeftTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        LeftTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
LeftTouchInputToGameKeyEventAction.jstatic_instance <- function() { LeftTouchInputToGameKeyEventAction.jclinit(); LeftTouchInputToGameKeyEventAction.jcell_instance }
LeftTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { LeftTouchInputToGameKeyEventAction.jclinit(); LeftTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

LeftTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

LeftTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Left Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        LeftTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
LeftTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(LeftTouchInputToGameKeyEventAction.jclass); LeftTouchInputToGameKeyEventAction.jinit_0(this); this }

LeftTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(LeftTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            LeftTouchInputToGameKeyEventAction.jsetstatic_instance(LeftTouchInputToGameKeyEventAction.jnew_0())
        }
        return(LeftTouchInputToGameKeyEventAction.jstatic_instance())
}



