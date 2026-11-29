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

RollLeftOrientationInputToGameKeyEventAction.jclass <- JR.newClass("RollLeftOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
RollLeftOrientationInputToGameKeyEventAction.jcell_instance <- NULL
RollLeftOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
RollLeftOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!RollLeftOrientationInputToGameKeyEventAction.jclinitDone) {
        RollLeftOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        RollLeftOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RollLeftOrientationInputToGameKeyEventAction.jstatic_instance <- function() { RollLeftOrientationInputToGameKeyEventAction.jclinit(); RollLeftOrientationInputToGameKeyEventAction.jcell_instance }
RollLeftOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { RollLeftOrientationInputToGameKeyEventAction.jclinit(); RollLeftOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

RollLeftOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

RollLeftOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Roll Left Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "ROLL_LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        RollLeftOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
RollLeftOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(RollLeftOrientationInputToGameKeyEventAction.jclass); RollLeftOrientationInputToGameKeyEventAction.jinit_0(this); this }

RollLeftOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(RollLeftOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RollLeftOrientationInputToGameKeyEventAction.jsetstatic_instance(RollLeftOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(RollLeftOrientationInputToGameKeyEventAction.jstatic_instance())
}



