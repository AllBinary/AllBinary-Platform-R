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
# package org.allbinary.input.motion.touch.action

ReleaseTouchInputToGameKeyEventAction.jclass <- JR.newClass("ReleaseTouchInputToGameKeyEventAction", function() GameKeyCompleteMotionGestureInputEvent.jclass, function() list(),
    list(NONE = NULL), FALSE)
ReleaseTouchInputToGameKeyEventAction.jcell_instance <- NULL
ReleaseTouchInputToGameKeyEventAction.jclinitDone <- FALSE
ReleaseTouchInputToGameKeyEventAction.jclinit <- function() {
    if (!ReleaseTouchInputToGameKeyEventAction.jclinitDone) {
        ReleaseTouchInputToGameKeyEventAction.jclinitDone <<- TRUE
        ReleaseTouchInputToGameKeyEventAction.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
ReleaseTouchInputToGameKeyEventAction.jstatic_instance <- function() { ReleaseTouchInputToGameKeyEventAction.jclinit(); ReleaseTouchInputToGameKeyEventAction.jcell_instance }
ReleaseTouchInputToGameKeyEventAction.jsetstatic_instance <- function(jvalue) { ReleaseTouchInputToGameKeyEventAction.jclinit(); ReleaseTouchInputToGameKeyEventAction.jcell_instance <<- jvalue; invisible(jvalue) }

ReleaseTouchInputToGameKeyEventAction.jfields <- function(this) {
    this$NONE <- JR.get(GameKeyFactory.jm_getInstance_0(), "NONE")
    invisible(NULL)
}

ReleaseTouchInputToGameKeyEventAction.jinit_0 <- function(this) {
        GameKeyCompleteMotionGestureInputEvent.jinit_3(this, "Release Action", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RELEASED"), JR.send(JR.send(PlatformInputMappingFactory.jm_getInstance_0(), "jm_getPersistentInputMappingInstance_0"), "jm_getInputMapping_0"))
        ReleaseTouchInputToGameKeyEventAction.jfields(this)
        jcaught1 <- tryCatch({
            JR.send(this, "jm_setGameKey_1", this$NONE)
            JR.send(this, "jm_setGameKeyEvent_1", JR.send(GameKeyEventFactory.jm_getInstance_0(), "jm_getInstanceForInput_2", this, this$NONE))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
ReleaseTouchInputToGameKeyEventAction.jnew_0 <- function() { this <- JR.newObject(ReleaseTouchInputToGameKeyEventAction.jclass); ReleaseTouchInputToGameKeyEventAction.jinit_0(this); this }

ReleaseTouchInputToGameKeyEventAction.jm_getInstance_0 <- function() {
        if (JR.same(ReleaseTouchInputToGameKeyEventAction.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            ReleaseTouchInputToGameKeyEventAction.jsetstatic_instance(ReleaseTouchInputToGameKeyEventAction.jnew_0())
        }
        return(ReleaseTouchInputToGameKeyEventAction.jstatic_instance())
}

ReleaseTouchInputToGameKeyEventAction.jvm_update_0 <- function(this) {
}
JR.defineMethod(ReleaseTouchInputToGameKeyEventAction.jclass, "jm_update_0", ReleaseTouchInputToGameKeyEventAction.jvm_update_0)



