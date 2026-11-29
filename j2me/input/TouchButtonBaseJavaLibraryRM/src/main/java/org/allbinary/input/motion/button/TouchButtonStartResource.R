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

TouchButtonStartResource.jclass <- JR.newClass("TouchButtonStartResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonStartResource.jcell_instance <- NULL
TouchButtonStartResource.jclinitDone <- FALSE
TouchButtonStartResource.jclinit <- function() {
    if (!TouchButtonStartResource.jclinitDone) {
        TouchButtonStartResource.jclinitDone <<- TRUE
        TouchButtonStartResource.jcell_instance <<- TouchButtonStartResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonStartResource.jstatic_instance <- function() { TouchButtonStartResource.jclinit(); TouchButtonStartResource.jcell_instance }
TouchButtonStartResource.jsetstatic_instance <- function(jvalue) { TouchButtonStartResource.jclinit(); TouchButtonStartResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonStartResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonStartResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png")
        TouchButtonStartResource.jfields(this)
    invisible(this)
}
TouchButtonStartResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonStartResource.jclass); TouchButtonStartResource.jinit_0(this); this }

TouchButtonStartResource.jm_getInstance_0 <- function() {
        return(TouchButtonStartResource.jstatic_instance())
}



