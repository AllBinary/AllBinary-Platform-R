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

TouchButtonFireResource.jclass <- JR.newClass("TouchButtonFireResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonFireResource.jcell_instance <- NULL
TouchButtonFireResource.jclinitDone <- FALSE
TouchButtonFireResource.jclinit <- function() {
    if (!TouchButtonFireResource.jclinitDone) {
        TouchButtonFireResource.jclinitDone <<- TRUE
        TouchButtonFireResource.jcell_instance <<- TouchButtonFireResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonFireResource.jstatic_instance <- function() { TouchButtonFireResource.jclinit(); TouchButtonFireResource.jcell_instance }
TouchButtonFireResource.jsetstatic_instance <- function(jvalue) { TouchButtonFireResource.jclinit(); TouchButtonFireResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonFireResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonFireResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_fire_64_by_64.png", "/touch_button_fire_hint_64_by_64.png")
        TouchButtonFireResource.jfields(this)
    invisible(this)
}
TouchButtonFireResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonFireResource.jclass); TouchButtonFireResource.jinit_0(this); this }

TouchButtonFireResource.jm_getInstance_0 <- function() {
        return(TouchButtonFireResource.jstatic_instance())
}



