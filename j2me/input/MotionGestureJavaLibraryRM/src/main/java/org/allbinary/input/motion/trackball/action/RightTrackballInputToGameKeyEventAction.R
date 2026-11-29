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
# package org.allbinary.input.motion.trackball.action

RightTrackballInputToGameKeyEventAction.jclass <- JR.newClass("RightTrackballInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
RightTrackballInputToGameKeyEventAction.jcell_instance <- NULL
RightTrackballInputToGameKeyEventAction.jclinitDone <- FALSE
RightTrackballInputToGameKeyEventAction.jclinit <- function() {
    if (!RightTrackballInputToGameKeyEventAction.jclinitDone) {
        RightTrackballInputToGameKeyEventAction.jclinitDone <<- TRUE
        RightTrackballInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RightTrackballInputToGameKeyEventAction.jstatic_instance <- function() { RightTrackballInputToGameKeyEventAction.jclinit(); RightTrackballInputToGameKeyEventAction.jcell_instance }
RightTrackballInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { RightTrackballInputToGameKeyEventAction.jclinit(); RightTrackballInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

RightTrackballInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

RightTrackballInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Right Action", JR.get(TrackballMotionGestureFactory.jm_getInstance_0(), "RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        RightTrackballInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
RightTrackballInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(RightTrackballInputToGameKeyEventAction.jclass); RightTrackballInputToGameKeyEventAction.jinit_0(this); this }

RightTrackballInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(RightTrackballInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RightTrackballInputToGameKeyEventAction.jsetstatic_instance(RightTrackballInputToGameKeyEventAction.jnew_0())
        }
        return(RightTrackballInputToGameKeyEventAction.jstatic_instance())
}



