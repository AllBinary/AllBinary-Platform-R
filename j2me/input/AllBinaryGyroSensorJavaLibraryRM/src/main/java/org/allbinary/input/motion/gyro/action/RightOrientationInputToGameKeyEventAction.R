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

RightOrientationInputToGameKeyEventAction.jclass <- JR.newClass("RightOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
RightOrientationInputToGameKeyEventAction.jcell_instance <- NULL
RightOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
RightOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!RightOrientationInputToGameKeyEventAction.jclinitDone) {
        RightOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        RightOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RightOrientationInputToGameKeyEventAction.jstatic_instance <- function() { RightOrientationInputToGameKeyEventAction.jclinit(); RightOrientationInputToGameKeyEventAction.jcell_instance }
RightOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { RightOrientationInputToGameKeyEventAction.jclinit(); RightOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

RightOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

RightOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Right Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        RightOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
RightOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(RightOrientationInputToGameKeyEventAction.jclass); RightOrientationInputToGameKeyEventAction.jinit_0(this); this }

RightOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(RightOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RightOrientationInputToGameKeyEventAction.jsetstatic_instance(RightOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(RightOrientationInputToGameKeyEventAction.jstatic_instance())
}



