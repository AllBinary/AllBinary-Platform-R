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

TouchButtonStrafeLeftResource.jclass <- JR.newClass("TouchButtonStrafeLeftResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonStrafeLeftResource.jcell_instance <- NULL
TouchButtonStrafeLeftResource.jclinitDone <- FALSE
TouchButtonStrafeLeftResource.jclinit <- function() {
    if (!TouchButtonStrafeLeftResource.jclinitDone) {
        TouchButtonStrafeLeftResource.jclinitDone <<- TRUE
        TouchButtonStrafeLeftResource.jcell_instance <<- TouchButtonStrafeLeftResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonStrafeLeftResource.jstatic_instance <- function() { TouchButtonStrafeLeftResource.jclinit(); TouchButtonStrafeLeftResource.jcell_instance }
TouchButtonStrafeLeftResource.jsetstatic_instance <- function(jvalue) { TouchButtonStrafeLeftResource.jclinit(); TouchButtonStrafeLeftResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonStrafeLeftResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonStrafeLeftResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_strafe_left_arrow_64_by_64.png", "/touch_button_strafe_left_arrow_hint_64_by_64.png")
        TouchButtonStrafeLeftResource.jfields(this)
    invisible(this)
}
TouchButtonStrafeLeftResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonStrafeLeftResource.jclass); TouchButtonStrafeLeftResource.jinit_0(this); this }

TouchButtonStrafeLeftResource.jm_getInstance_0 <- function() {
        return(TouchButtonStrafeLeftResource.jstatic_instance())
}



