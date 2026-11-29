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
# package org.allbinary.input.motion.gesture.observer

MotionEventFactory.jclass <- JR.newClass("MotionEventFactory", function() JObject.jclass, function() list(AllBinaryEventObjectFactoryInterface.jclass),
    list(source = NULL, id = 0), FALSE)
MotionEventFactory.jcell_index <- 0
MotionEventFactory.jclinitDone <- FALSE
MotionEventFactory.jclinit <- function() {
    if (!MotionEventFactory.jclinitDone) {
        MotionEventFactory.jclinitDone <<- TRUE
        MotionEventFactory.jcell_index <<- 0
    }
    invisible(NULL)
}
MotionEventFactory.jstatic_index <- function() { MotionEventFactory.jclinit(); MotionEventFactory.jcell_index }
MotionEventFactory.jsetstatic_index <- function(jvalue) { MotionEventFactory.jclinit(); MotionEventFactory.jcell_index <<- jvalue; invisible(jvalue) }

MotionEventFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionEventFactory.jinit_2 <- function(this, source, id) {
    JObject.jinit_0(this)
    MotionEventFactory.jfields(this)
        this$source <- source
        this$id <- id
        MotionEventFactory.jsetstatic_index(JR.send(JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "LAST_MOTION"), "jm_getId_0"))
    invisible(this)
}
MotionEventFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MotionEventFactory.jclass); MotionEventFactory.jinit_2(this, jp1, jp2); this }

MotionEventFactory.jvm_getInstance_0 <- function(this) {
        inputFactory <- InputFactory.jm_getInstance_0()
        input <- JR.send(inputFactory, "jm_getInstanceById_1", { jvalue <- MotionEventFactory.jstatic_index(); MotionEventFactory.jsetstatic_index(JR.i32(jvalue + 1)); jvalue })
        if (JR.same(input, JR.get(inputFactory, "NO_INPUT"))) {
            return(MotionGestureEvent.jnew_3(this$source, this$id, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")))
        } else {
            return(MotionGestureEvent.jnew_3(this$source, this$id, input))
        }
}
JR.defineMethod(MotionEventFactory.jclass, "jm_getInstance_0", MotionEventFactory.jvm_getInstance_0)



