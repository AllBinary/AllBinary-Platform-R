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

UpTrackballInputToGameKeyEventAction.jclass <- JR.newClass("UpTrackballInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
UpTrackballInputToGameKeyEventAction.jcell_instance <- NULL
UpTrackballInputToGameKeyEventAction.jclinitDone <- FALSE
UpTrackballInputToGameKeyEventAction.jclinit <- function() {
    if (!UpTrackballInputToGameKeyEventAction.jclinitDone) {
        UpTrackballInputToGameKeyEventAction.jclinitDone <<- TRUE
        UpTrackballInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
UpTrackballInputToGameKeyEventAction.jstatic_instance <- function() { UpTrackballInputToGameKeyEventAction.jclinit(); UpTrackballInputToGameKeyEventAction.jcell_instance }
UpTrackballInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { UpTrackballInputToGameKeyEventAction.jclinit(); UpTrackballInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

UpTrackballInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

UpTrackballInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Up Action", JR.get(TrackballMotionGestureFactory.jm_getInstance_0(), "UP"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        UpTrackballInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
UpTrackballInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(UpTrackballInputToGameKeyEventAction.jclass); UpTrackballInputToGameKeyEventAction.jinit_0(this); this }

UpTrackballInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(UpTrackballInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            UpTrackballInputToGameKeyEventAction.jsetstatic_instance(UpTrackballInputToGameKeyEventAction.jnew_0())
        }
        return(UpTrackballInputToGameKeyEventAction.jstatic_instance())
}



