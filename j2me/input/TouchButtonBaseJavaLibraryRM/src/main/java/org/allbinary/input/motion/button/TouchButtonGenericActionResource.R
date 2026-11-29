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

TouchButtonGenericActionResource.jclass <- JR.newClass("TouchButtonGenericActionResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonGenericActionResource.jcell_instance <- NULL
TouchButtonGenericActionResource.jclinitDone <- FALSE
TouchButtonGenericActionResource.jclinit <- function() {
    if (!TouchButtonGenericActionResource.jclinitDone) {
        TouchButtonGenericActionResource.jclinitDone <<- TRUE
        TouchButtonGenericActionResource.jcell_instance <<- TouchButtonGenericActionResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonGenericActionResource.jstatic_instance <- function() { TouchButtonGenericActionResource.jclinit(); TouchButtonGenericActionResource.jcell_instance }
TouchButtonGenericActionResource.jsetstatic_instance <- function(jvalue) { TouchButtonGenericActionResource.jclinit(); TouchButtonGenericActionResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonGenericActionResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonGenericActionResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_generic_action_64_by_64.png", "/touch_button_generic_action_hint_64_by_64.png")
        TouchButtonGenericActionResource.jfields(this)
    invisible(this)
}
TouchButtonGenericActionResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonGenericActionResource.jclass); TouchButtonGenericActionResource.jinit_0(this); this }

TouchButtonGenericActionResource.jm_getInstance_0 <- function() {
        return(TouchButtonGenericActionResource.jstatic_instance())
}



