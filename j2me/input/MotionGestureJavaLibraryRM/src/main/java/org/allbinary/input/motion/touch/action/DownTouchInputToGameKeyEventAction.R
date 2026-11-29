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

DownTouchInputToGameKeyEventAction.jclass <- JR.newClass("DownTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DownTouchInputToGameKeyEventAction.jcell_instance <- NULL
DownTouchInputToGameKeyEventAction.jclinitDone <- FALSE
DownTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!DownTouchInputToGameKeyEventAction.jclinitDone) {
        DownTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        DownTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DownTouchInputToGameKeyEventAction.jstatic_instance <- function() { DownTouchInputToGameKeyEventAction.jclinit(); DownTouchInputToGameKeyEventAction.jcell_instance }
DownTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DownTouchInputToGameKeyEventAction.jclinit(); DownTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DownTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DownTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Down Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "DOWN"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DownTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DownTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DownTouchInputToGameKeyEventAction.jclass); DownTouchInputToGameKeyEventAction.jinit_0(this); this }

DownTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DownTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DownTouchInputToGameKeyEventAction.jsetstatic_instance(DownTouchInputToGameKeyEventAction.jnew_0())
        }
        return(DownTouchInputToGameKeyEventAction.jstatic_instance())
}



