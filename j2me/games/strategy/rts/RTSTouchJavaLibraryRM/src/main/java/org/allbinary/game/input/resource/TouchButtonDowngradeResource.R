# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.game.input.resource

TouchButtonDowngradeResource.jclass <- JR.newClass("TouchButtonDowngradeResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonDowngradeResource.jcell_instance <- NULL
TouchButtonDowngradeResource.jclinitDone <- FALSE
TouchButtonDowngradeResource.jclinit <- function() {
    if (!TouchButtonDowngradeResource.jclinitDone) {
        TouchButtonDowngradeResource.jclinitDone <<- TRUE
        TouchButtonDowngradeResource.jcell_instance <<- TouchButtonDowngradeResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonDowngradeResource.jstatic_instance <- function() { TouchButtonDowngradeResource.jclinit(); TouchButtonDowngradeResource.jcell_instance }
TouchButtonDowngradeResource.jsetstatic_instance <- function(jvalue) { TouchButtonDowngradeResource.jclinit(); TouchButtonDowngradeResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonDowngradeResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonDowngradeResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
        TouchButtonDowngradeResource.jfields(this)
    invisible(this)
}
TouchButtonDowngradeResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonDowngradeResource.jclass); TouchButtonDowngradeResource.jinit_0(this); this }

TouchButtonDowngradeResource.jm_getInstance_0 <- function() {
        return(TouchButtonDowngradeResource.jstatic_instance())
}



