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

MotionEventCircularPool.jclass <- JR.newClass("MotionEventCircularPool", function() JObject.jclass, function() list(),
    list(MIN = 0, eventPool = NULL), FALSE)
MotionEventCircularPool.jclinitDone <- FALSE
MotionEventCircularPool.jclinit <- function() {
    if (!MotionEventCircularPool.jclinitDone) {
        MotionEventCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionEventCircularPool.jfields <- function(this) {
    this$MIN <- JR.send(JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "LAST_MOTION"), "jm_getId_0")
    this$eventPool <- AllBinaryEventCircularPool.jnew_1(JR.i32((JR.i32(JR.get(InputFactory.jm_getInstance_0(), "MAX") - 1)) - this$MIN))
    invisible(NULL)
}

MotionEventCircularPool.jinit_1 <- function(this, id) {
    JObject.jinit_0(this)
    MotionEventCircularPool.jfields(this)
        JR.send(this$eventPool, "jm_initAllBinaryEventCircularPool_1", MotionEventFactory.jnew_2(this$eventPool, id))
    invisible(this)
}
MotionEventCircularPool.jnew_1 <- function(jp1) { this <- JR.newObject(MotionEventCircularPool.jclass); MotionEventCircularPool.jinit_1(this, jp1); this }

MotionEventCircularPool.jm_createPool_1 <- function(id) {
        return(MotionEventCircularPool.jnew_1(id))
}

MotionEventCircularPool.jvm_getInstance_1 <- function(this, motionGestureInput) {
        return(JR.send(this$eventPool, "jm_getInstance_1", JR.i32(JR.send(motionGestureInput, "jm_getId_0") - this$MIN)))
}
JR.defineMethod(MotionEventCircularPool.jclass, "jm_getInstance_1", MotionEventCircularPool.jvm_getInstance_1)



