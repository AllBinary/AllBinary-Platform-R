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

TouchButtonStrafeRightResource.jclass <- JR.newClass("TouchButtonStrafeRightResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonStrafeRightResource.jcell_instance <- NULL
TouchButtonStrafeRightResource.jclinitDone <- FALSE
TouchButtonStrafeRightResource.jclinit <- function() {
    if (!TouchButtonStrafeRightResource.jclinitDone) {
        TouchButtonStrafeRightResource.jclinitDone <<- TRUE
        TouchButtonStrafeRightResource.jcell_instance <<- TouchButtonStrafeRightResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonStrafeRightResource.jstatic_instance <- function() { TouchButtonStrafeRightResource.jclinit(); TouchButtonStrafeRightResource.jcell_instance }
TouchButtonStrafeRightResource.jsetstatic_instance <- function(jvalue) { TouchButtonStrafeRightResource.jclinit(); TouchButtonStrafeRightResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonStrafeRightResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonStrafeRightResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png")
        TouchButtonStrafeRightResource.jfields(this)
    invisible(this)
}
TouchButtonStrafeRightResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonStrafeRightResource.jclass); TouchButtonStrafeRightResource.jinit_0(this); this }

TouchButtonStrafeRightResource.jm_getInstance_0 <- function() {
        return(TouchButtonStrafeRightResource.jstatic_instance())
}



