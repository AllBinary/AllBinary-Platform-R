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

LeftOrientationInputToGameKeyEventAction.jclass <- JR.newClass("LeftOrientationInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(), FALSE)
LeftOrientationInputToGameKeyEventAction.jcell_instance <- NULL
LeftOrientationInputToGameKeyEventAction.jclinitDone <- FALSE
LeftOrientationInputToGameKeyEventAction.jclinit <- function() {
    if (!LeftOrientationInputToGameKeyEventAction.jclinitDone) {
        LeftOrientationInputToGameKeyEventAction.jclinitDone <<- TRUE
        LeftOrientationInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
LeftOrientationInputToGameKeyEventAction.jstatic_instance <- function() { LeftOrientationInputToGameKeyEventAction.jclinit(); LeftOrientationInputToGameKeyEventAction.jcell_instance }
LeftOrientationInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { LeftOrientationInputToGameKeyEventAction.jclinit(); LeftOrientationInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

LeftOrientationInputToGameKeyEventAction.jfields <- function(this) {
    invisible(NULL)
}

LeftOrientationInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Left Action", JR.get(OrientationMotionGestureFactory.jm_getInstance_0(), "LEFT"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        LeftOrientationInputToGameKeyEventAction.jfields(this)
    invisible(this)
}
LeftOrientationInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(LeftOrientationInputToGameKeyEventAction.jclass); LeftOrientationInputToGameKeyEventAction.jinit_0(this); this }

LeftOrientationInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(LeftOrientationInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            LeftOrientationInputToGameKeyEventAction.jsetstatic_instance(LeftOrientationInputToGameKeyEventAction.jnew_0())
        }
        return(LeftOrientationInputToGameKeyEventAction.jstatic_instance())
}



