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

LeftTrackballInputToGameKeyEventAction.jclass <- JR.newClass("LeftTrackballInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
LeftTrackballInputToGameKeyEventAction.jcell_instance <- NULL
LeftTrackballInputToGameKeyEventAction.jclinitDone <- FALSE
LeftTrackballInputToGameKeyEventAction.jclinit <- function() {
    if (!LeftTrackballInputToGameKeyEventAction.jclinitDone) {
        LeftTrackballInputToGameKeyEventAction.jclinitDone <<- TRUE
        LeftTrackballInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
LeftTrackballInputToGameKeyEventAction.jstatic_instance <- function() { LeftTrackballInputToGameKeyEventAction.jclinit(); LeftTrackballInputToGameKeyEventAction.jcell_instance }
LeftTrackballInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { LeftTrackballInputToGameKeyEventAction.jclinit(); LeftTrackballInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

LeftTrackballInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

LeftTrackballInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Left Action", JR.get(TrackballMotionGestureFactory.jm_getInstance_0(), "LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        LeftTrackballInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
LeftTrackballInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(LeftTrackballInputToGameKeyEventAction.jclass); LeftTrackballInputToGameKeyEventAction.jinit_0(this); this }

LeftTrackballInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(LeftTrackballInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            LeftTrackballInputToGameKeyEventAction.jsetstatic_instance(LeftTrackballInputToGameKeyEventAction.jnew_0())
        }
        return(LeftTrackballInputToGameKeyEventAction.jstatic_instance())
}



