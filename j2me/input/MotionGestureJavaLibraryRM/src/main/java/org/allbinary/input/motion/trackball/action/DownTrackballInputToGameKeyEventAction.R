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

DownTrackballInputToGameKeyEventAction.jclass <- JR.newClass("DownTrackballInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DownTrackballInputToGameKeyEventAction.jcell_instance <- NULL
DownTrackballInputToGameKeyEventAction.jclinitDone <- FALSE
DownTrackballInputToGameKeyEventAction.jclinit <- function() {
    if (!DownTrackballInputToGameKeyEventAction.jclinitDone) {
        DownTrackballInputToGameKeyEventAction.jclinitDone <<- TRUE
        DownTrackballInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DownTrackballInputToGameKeyEventAction.jstatic_instance <- function() { DownTrackballInputToGameKeyEventAction.jclinit(); DownTrackballInputToGameKeyEventAction.jcell_instance }
DownTrackballInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DownTrackballInputToGameKeyEventAction.jclinit(); DownTrackballInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DownTrackballInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DownTrackballInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Down Action", JR.get(TrackballMotionGestureFactory.jm_getInstance_0(), "DOWN"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DownTrackballInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DownTrackballInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DownTrackballInputToGameKeyEventAction.jclass); DownTrackballInputToGameKeyEventAction.jinit_0(this); this }

DownTrackballInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DownTrackballInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DownTrackballInputToGameKeyEventAction.jsetstatic_instance(DownTrackballInputToGameKeyEventAction.jnew_0())
        }
        return(DownTrackballInputToGameKeyEventAction.jstatic_instance())
}



