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

UpTouchInputToGameKeyEventAction.jclass <- JR.newClass("UpTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
UpTouchInputToGameKeyEventAction.jcell_instance <- NULL
UpTouchInputToGameKeyEventAction.jclinitDone <- FALSE
UpTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!UpTouchInputToGameKeyEventAction.jclinitDone) {
        UpTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        UpTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
UpTouchInputToGameKeyEventAction.jstatic_instance <- function() { UpTouchInputToGameKeyEventAction.jclinit(); UpTouchInputToGameKeyEventAction.jcell_instance }
UpTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { UpTouchInputToGameKeyEventAction.jclinit(); UpTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

UpTouchInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

UpTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Up Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "UP"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        UpTouchInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
UpTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(UpTouchInputToGameKeyEventAction.jclass); UpTouchInputToGameKeyEventAction.jinit_0(this); this }

UpTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(UpTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            UpTouchInputToGameKeyEventAction.jsetstatic_instance(UpTouchInputToGameKeyEventAction.jnew_0())
        }
        return(UpTouchInputToGameKeyEventAction.jstatic_instance())
}



