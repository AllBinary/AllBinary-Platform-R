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
# package org.allbinary.input.gyro

OrientationMotionGestureFactory.jclass <- JR.newClass("OrientationMotionGestureFactory", function() JObject.jclass, function() list(),
    list(LEFT = NULL, RIGHT = NULL, UP = NULL, DOWN = NULL, ROLL_LEFT = NULL, ROLL_RIGHT = NULL), FALSE)
OrientationMotionGestureFactory.jcell_instance <- NULL
OrientationMotionGestureFactory.jclinitDone <- FALSE
OrientationMotionGestureFactory.jclinit <- function() {
    if (!OrientationMotionGestureFactory.jclinitDone) {
        OrientationMotionGestureFactory.jclinitDone <<- TRUE
        OrientationMotionGestureFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
OrientationMotionGestureFactory.jstatic_instance <- function() { OrientationMotionGestureFactory.jclinit(); OrientationMotionGestureFactory.jcell_instance }
OrientationMotionGestureFactory.jsetstatic_instance <- function(jvalue) { OrientationMotionGestureFactory.jclinit(); OrientationMotionGestureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OrientationMotionGestureFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrientationMotionGestureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrientationMotionGestureFactory.jfields(this)
        MAX <- JR.get(InputFactory.jm_getInstance_0(), "MAX")
        this$LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 20), "Left Orient")
        this$RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 21), "Right Orient")
        this$UP <- MotionGestureInput.jnew_2(JR.i32(MAX - 22), "Up Orient")
        this$DOWN <- MotionGestureInput.jnew_2(JR.i32(MAX - 23), "Down Orient")
        this$ROLL_LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 24), "Roll Left")
        this$ROLL_RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 25), "Roll Right")
    invisible(this)
}
OrientationMotionGestureFactory.jnew_0 <- function() { this <- JR.newObject(OrientationMotionGestureFactory.jclass); OrientationMotionGestureFactory.jinit_0(this); this }

OrientationMotionGestureFactory.jm_getInstance_0 <- function() {
        if (JR.same(OrientationMotionGestureFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            OrientationMotionGestureFactory.jsetstatic_instance(OrientationMotionGestureFactory.jnew_0())
        }
        return(OrientationMotionGestureFactory.jstatic_instance())
}



