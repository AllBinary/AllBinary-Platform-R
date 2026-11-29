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

TouchMotionGestureFactory.jclass <- JR.newClass("TouchMotionGestureFactory", function() JObject.jclass, function() list(),
    list(LEFT = NULL, RIGHT = NULL, UP = NULL, DOWN = NULL, PRESSED = NULL, RELEASED = NULL, DIAGONAL_DOWN_RIGHT = NULL, DIAGONAL_DOWN_LEFT = NULL, DIAGONAL_UP_RIGHT = NULL, DIAGONAL_UP_LEFT = NULL, SCROLL_UP = NULL, SCROLL_DOWN = NULL, NO_MOTION = NULL, LAST_MOTION = NULL), FALSE)
TouchMotionGestureFactory.jcell_instance <- NULL
TouchMotionGestureFactory.jclinitDone <- FALSE
TouchMotionGestureFactory.jclinit <- function() {
    if (!TouchMotionGestureFactory.jclinitDone) {
        TouchMotionGestureFactory.jclinitDone <<- TRUE
        TouchMotionGestureFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
TouchMotionGestureFactory.jstatic_instance <- function() { TouchMotionGestureFactory.jclinit(); TouchMotionGestureFactory.jcell_instance }
TouchMotionGestureFactory.jsetstatic_instance <- function(jvalue) { TouchMotionGestureFactory.jclinit(); TouchMotionGestureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TouchMotionGestureFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TouchMotionGestureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchMotionGestureFactory.jfields(this)
        MAX <- JR.get(InputFactory.jm_getInstance_0(), "MAX")
        this$LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 3), "Left Touch")
        this$RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 4), "Right Touch")
        this$UP <- MotionGestureInput.jnew_2(JR.i32(MAX - 5), "Up Touch")
        this$DOWN <- MotionGestureInput.jnew_2(JR.i32(MAX - 6), "Down Touch")
        this$PRESSED <- MotionGestureInput.jnew_2(JR.i32(MAX - 7), "Screen Press")
        this$RELEASED <- MotionGestureInput.jnew_2(JR.i32(MAX - 8), "Released")
        this$DIAGONAL_DOWN_RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 9), "Diagonal Dn R")
        this$DIAGONAL_DOWN_LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 10), "Diagonal Dn L")
        this$DIAGONAL_UP_RIGHT <- MotionGestureInput.jnew_2(JR.i32(MAX - 11), "Diagonal Up R")
        this$DIAGONAL_UP_LEFT <- MotionGestureInput.jnew_2(JR.i32(MAX - 12), "Diagonal Up L")
        this$SCROLL_UP <- MotionGestureInput.jnew_2(JR.i32(MAX - 13), "Scroll Up")
        this$SCROLL_DOWN <- MotionGestureInput.jnew_2(JR.i32(MAX - 14), "Scroll Down")
        this$NO_MOTION <- MotionGestureInput.jnew_2(JR.i32(MAX - 2), "No Motion")
        this$LAST_MOTION <- MotionGestureInput.jnew_2(JR.i32(MAX - 19), "Last Motion")
    invisible(this)
}
TouchMotionGestureFactory.jnew_0 <- function() { this <- JR.newObject(TouchMotionGestureFactory.jclass); TouchMotionGestureFactory.jinit_0(this); this }

TouchMotionGestureFactory.jm_getInstance_0 <- function() {
        if (JR.same(TouchMotionGestureFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            TouchMotionGestureFactory.jsetstatic_instance(TouchMotionGestureFactory.jnew_0())
        }
        return(TouchMotionGestureFactory.jstatic_instance())
}



