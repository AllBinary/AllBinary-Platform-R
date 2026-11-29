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
# package org.allbinary.input.motion.button

TouchButtonTurnLeftResource.jclass <- JR.newClass("TouchButtonTurnLeftResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonTurnLeftResource.jcell_instance <- NULL
TouchButtonTurnLeftResource.jclinitDone <- FALSE
TouchButtonTurnLeftResource.jclinit <- function() {
    if (!TouchButtonTurnLeftResource.jclinitDone) {
        TouchButtonTurnLeftResource.jclinitDone <<- TRUE
        TouchButtonTurnLeftResource.jcell_instance <<- TouchButtonTurnLeftResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonTurnLeftResource.jstatic_instance <- function() { TouchButtonTurnLeftResource.jclinit(); TouchButtonTurnLeftResource.jcell_instance }
TouchButtonTurnLeftResource.jsetstatic_instance <- function(jvalue) { TouchButtonTurnLeftResource.jclinit(); TouchButtonTurnLeftResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonTurnLeftResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonTurnLeftResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_turn_left_arrow_64_by_64.png", "/touch_button_turn_left_arrow_hint_64_by_64.png")
        TouchButtonTurnLeftResource.jfields(this)
    invisible(this)
}
TouchButtonTurnLeftResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonTurnLeftResource.jclass); TouchButtonTurnLeftResource.jinit_0(this); this }

TouchButtonTurnLeftResource.jm_getInstance_0 <- function() {
        return(TouchButtonTurnLeftResource.jstatic_instance())
}



