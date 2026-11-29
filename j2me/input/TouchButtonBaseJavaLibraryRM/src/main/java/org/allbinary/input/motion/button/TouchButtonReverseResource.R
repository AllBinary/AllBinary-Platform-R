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

TouchButtonReverseResource.jclass <- JR.newClass("TouchButtonReverseResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonReverseResource.jcell_instance <- NULL
TouchButtonReverseResource.jclinitDone <- FALSE
TouchButtonReverseResource.jclinit <- function() {
    if (!TouchButtonReverseResource.jclinitDone) {
        TouchButtonReverseResource.jclinitDone <<- TRUE
        TouchButtonReverseResource.jcell_instance <<- TouchButtonReverseResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonReverseResource.jstatic_instance <- function() { TouchButtonReverseResource.jclinit(); TouchButtonReverseResource.jcell_instance }
TouchButtonReverseResource.jsetstatic_instance <- function(jvalue) { TouchButtonReverseResource.jclinit(); TouchButtonReverseResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonReverseResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonReverseResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_reverse_64_by_64.png", "/touch_button_reverse_hint_64_by_64.png")
        TouchButtonReverseResource.jfields(this)
    invisible(this)
}
TouchButtonReverseResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonReverseResource.jclass); TouchButtonReverseResource.jinit_0(this); this }

TouchButtonReverseResource.jm_getInstance_0 <- function() {
        return(TouchButtonReverseResource.jstatic_instance())
}



