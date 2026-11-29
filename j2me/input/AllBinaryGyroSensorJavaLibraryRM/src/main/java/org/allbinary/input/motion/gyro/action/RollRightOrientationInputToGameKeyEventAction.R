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

RollRightOrientationInputToGameKeyEventAction.jclass <- JR.newClass("RollRightOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
RollRightOrientationInputToGameKeyEventAction.jcell_instance <- NULL
RollRightOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
RollRightOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!RollRightOrientationInputToGameKeyEventAction.jclinitDone) {
        RollRightOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        RollRightOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RollRightOrientationInputToGameKeyEventAction.jstatic_instance <- function() { RollRightOrientationInputToGameKeyEventAction.jclinit(); RollRightOrientationInputToGameKeyEventAction.jcell_instance }
RollRightOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { RollRightOrientationInputToGameKeyEventAction.jclinit(); RollRightOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

RollRightOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

RollRightOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Roll Right Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "ROLL_RIGHT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        RollRightOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
RollRightOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(RollRightOrientationInputToGameKeyEventAction.jclass); RollRightOrientationInputToGameKeyEventAction.jinit_0(this); this }

RollRightOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(RollRightOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RollRightOrientationInputToGameKeyEventAction.jsetstatic_instance(RollRightOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(RollRightOrientationInputToGameKeyEventAction.jstatic_instance())
}



