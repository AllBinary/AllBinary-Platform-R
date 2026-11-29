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

UpOrientationInputToGameKeyEventAction.jclass <- JR.newClass("UpOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
UpOrientationInputToGameKeyEventAction.jcell_instance <- NULL
UpOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
UpOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!UpOrientationInputToGameKeyEventAction.jclinitDone) {
        UpOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        UpOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
UpOrientationInputToGameKeyEventAction.jstatic_instance <- function() { UpOrientationInputToGameKeyEventAction.jclinit(); UpOrientationInputToGameKeyEventAction.jcell_instance }
UpOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { UpOrientationInputToGameKeyEventAction.jclinit(); UpOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

UpOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

UpOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Up Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "UP"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        UpOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
UpOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(UpOrientationInputToGameKeyEventAction.jclass); UpOrientationInputToGameKeyEventAction.jinit_0(this); this }

UpOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(UpOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            UpOrientationInputToGameKeyEventAction.jsetstatic_instance(UpOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(UpOrientationInputToGameKeyEventAction.jstatic_instance())
}



