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

TouchButtonBlankResource.jclass <- JR.newClass("TouchButtonBlankResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonBlankResource.jcell_instance <- NULL
TouchButtonBlankResource.jclinitDone <- FALSE
TouchButtonBlankResource.jclinit <- function() {
    if (!TouchButtonBlankResource.jclinitDone) {
        TouchButtonBlankResource.jclinitDone <<- TRUE
        TouchButtonBlankResource.jcell_instance <<- TouchButtonBlankResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonBlankResource.jstatic_instance <- function() { TouchButtonBlankResource.jclinit(); TouchButtonBlankResource.jcell_instance }
TouchButtonBlankResource.jsetstatic_instance <- function(jvalue) { TouchButtonBlankResource.jclinit(); TouchButtonBlankResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonBlankResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonBlankResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_64_by_64.png", "/touch_button_hint_64_by_64.png")
        TouchButtonBlankResource.jfields(this)
    invisible(this)
}
TouchButtonBlankResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonBlankResource.jclass); TouchButtonBlankResource.jinit_0(this); this }

TouchButtonBlankResource.jm_getInstance_0 <- function() {
        return(TouchButtonBlankResource.jstatic_instance())
}



