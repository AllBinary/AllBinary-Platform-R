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
# package org.allbinary.input.motion.gesture

TrackballMotionGestureFactory.jclass <- JR.newClass("TrackballMotionGestureFactory", function() JObject.jclass, function() list(),
    list(LEFT = NULL, RIGHT = NULL, UP = NULL, DOWN = NULL), FALSE)
TrackballMotionGestureFactory.jcell_instance <- NULL
TrackballMotionGestureFactory.jclinitDone <- FALSE
TrackballMotionGestureFactory.jclinit <- function() {
    if (!TrackballMotionGestureFactory.jclinitDone) {
        TrackballMotionGestureFactory.jclinitDone <<- TRUE
        TrackballMotionGestureFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
TrackballMotionGestureFactory.jstatic_instance <- function() { TrackballMotionGestureFactory.jclinit(); TrackballMotionGestureFactory.jcell_instance }
TrackballMotionGestureFactory.jsetstatic_instance <- function(jvalue) { TrackballMotionGestureFactory.jclinit(); TrackballMotionGestureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TrackballMotionGestureFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TrackballMotionGestureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TrackballMotionGestureFactory.jfields(this)
        MAX <- JR.get(InputFactory.jm_getInstance_0(), "MAX")
        this$LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 26), "L Trackball")
        this$RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 27), "R Trackball")
        this$UP <- MotionGestureInput.jnew_2(JR.i32(MAX - 28), "Up Trackball")
        this$DOWN <- MotionGestureInput.jnew_2(JR.i32(MAX - 29), "D Trackball")
    invisible(this)
}
TrackballMotionGestureFactory.jnew_0 <- function() { this <- JR.newObject(TrackballMotionGestureFactory.jclass); TrackballMotionGestureFactory.jinit_0(this); this }

TrackballMotionGestureFactory.jm_getInstance_0 <- function() {
        if (JR.same(TrackballMotionGestureFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            TrackballMotionGestureFactory.jsetstatic_instance(TrackballMotionGestureFactory.jnew_0())
        }
        return(TrackballMotionGestureFactory.jstatic_instance())
}



