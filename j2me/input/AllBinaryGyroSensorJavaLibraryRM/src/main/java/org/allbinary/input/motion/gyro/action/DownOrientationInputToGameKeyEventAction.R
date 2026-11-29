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
# package org.allbinary.input.motion.gyro.action

DownOrientationInputToGameKeyEventAction.jclass <- JR.newClass("DownOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
DownOrientationInputToGameKeyEventAction.jcell_instance <- NULL
DownOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
DownOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!DownOrientationInputToGameKeyEventAction.jclinitDone) {
        DownOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        DownOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
DownOrientationInputToGameKeyEventAction.jstatic_instance <- function() { DownOrientationInputToGameKeyEventAction.jclinit(); DownOrientationInputToGameKeyEventAction.jcell_instance }
DownOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { DownOrientationInputToGameKeyEventAction.jclinit(); DownOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

DownOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

DownOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Down Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "DOWN"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        DownOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
DownOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(DownOrientationInputToGameKeyEventAction.jclass); DownOrientationInputToGameKeyEventAction.jinit_0(this); this }

DownOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(DownOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            DownOrientationInputToGameKeyEventAction.jsetstatic_instance(DownOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(DownOrientationInputToGameKeyEventAction.jstatic_instance())
}



