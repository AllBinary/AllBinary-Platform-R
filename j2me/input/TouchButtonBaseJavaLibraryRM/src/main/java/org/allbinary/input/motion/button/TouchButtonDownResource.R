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

TouchButtonDownResource.jclass <- JR.newClass("TouchButtonDownResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonDownResource.jcell_instance <- NULL
TouchButtonDownResource.jclinitDone <- FALSE
TouchButtonDownResource.jclinit <- function() {
    if (!TouchButtonDownResource.jclinitDone) {
        TouchButtonDownResource.jclinitDone <<- TRUE
        TouchButtonDownResource.jcell_instance <<- TouchButtonDownResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonDownResource.jstatic_instance <- function() { TouchButtonDownResource.jclinit(); TouchButtonDownResource.jcell_instance }
TouchButtonDownResource.jsetstatic_instance <- function(jvalue) { TouchButtonDownResource.jclinit(); TouchButtonDownResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonDownResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonDownResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png")
        TouchButtonDownResource.jfields(this)
    invisible(this)
}
TouchButtonDownResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonDownResource.jclass); TouchButtonDownResource.jinit_0(this); this }

TouchButtonDownResource.jm_getInstance_0 <- function() {
        return(TouchButtonDownResource.jstatic_instance())
}



