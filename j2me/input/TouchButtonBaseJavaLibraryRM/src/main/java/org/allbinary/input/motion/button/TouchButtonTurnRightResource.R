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

TouchButtonTurnRightResource.jclass <- JR.newClass("TouchButtonTurnRightResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonTurnRightResource.jcell_instance <- NULL
TouchButtonTurnRightResource.jclinitDone <- FALSE
TouchButtonTurnRightResource.jclinit <- function() {
    if (!TouchButtonTurnRightResource.jclinitDone) {
        TouchButtonTurnRightResource.jclinitDone <<- TRUE
        TouchButtonTurnRightResource.jcell_instance <<- TouchButtonTurnRightResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonTurnRightResource.jstatic_instance <- function() { TouchButtonTurnRightResource.jclinit(); TouchButtonTurnRightResource.jcell_instance }
TouchButtonTurnRightResource.jsetstatic_instance <- function(jvalue) { TouchButtonTurnRightResource.jclinit(); TouchButtonTurnRightResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonTurnRightResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonTurnRightResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png")
        TouchButtonTurnRightResource.jfields(this)
    invisible(this)
}
TouchButtonTurnRightResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonTurnRightResource.jclass); TouchButtonTurnRightResource.jinit_0(this); this }

TouchButtonTurnRightResource.jm_getInstance_0 <- function() {
        return(TouchButtonTurnRightResource.jstatic_instance())
}



