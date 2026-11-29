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

MotionGestureInput.jclass <- JR.newClass("MotionGestureInput", function() Input.jclass, function() list(),
    list(), FALSE)
MotionGestureInput.jclinitDone <- FALSE
MotionGestureInput.jclinit <- function() {
    if (!MotionGestureInput.jclinitDone) {
        MotionGestureInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionGestureInput.jfields <- function(this) {
    invisible(NULL)
}

MotionGestureInput.jinit_2 <- function(this, id, name) {
        Input.jinit_2(this, id, name)
        MotionGestureInput.jfields(this)
        inputFactory <- InputFactory.jm_getInstance_0()
        JR.send(inputFactory, "jm_add_2", JR.send(this, "jm_getId_0"), this)
    invisible(this)
}
MotionGestureInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MotionGestureInput.jclass); MotionGestureInput.jinit_2(this, jp1, jp2); this }



