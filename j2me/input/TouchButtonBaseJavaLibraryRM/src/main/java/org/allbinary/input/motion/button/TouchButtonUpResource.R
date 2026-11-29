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

TouchButtonUpResource.jclass <- JR.newClass("TouchButtonUpResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonUpResource.jcell_instance <- NULL
TouchButtonUpResource.jclinitDone <- FALSE
TouchButtonUpResource.jclinit <- function() {
    if (!TouchButtonUpResource.jclinitDone) {
        TouchButtonUpResource.jclinitDone <<- TRUE
        TouchButtonUpResource.jcell_instance <<- TouchButtonUpResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonUpResource.jstatic_instance <- function() { TouchButtonUpResource.jclinit(); TouchButtonUpResource.jcell_instance }
TouchButtonUpResource.jsetstatic_instance <- function(jvalue) { TouchButtonUpResource.jclinit(); TouchButtonUpResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonUpResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonUpResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_up_arrow_64_by_64.png", "/touch_button_up_arrow_hint_64_by_64.png")
        TouchButtonUpResource.jfields(this)
    invisible(this)
}
TouchButtonUpResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonUpResource.jclass); TouchButtonUpResource.jinit_0(this); this }

TouchButtonUpResource.jm_getInstance_0 <- function() {
        return(TouchButtonUpResource.jstatic_instance())
}



