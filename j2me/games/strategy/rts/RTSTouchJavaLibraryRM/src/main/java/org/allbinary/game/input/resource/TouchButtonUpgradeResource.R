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

TouchButtonUpgradeResource.jclass <- JR.newClass("TouchButtonUpgradeResource", function() TouchButtonResource.jclass, function() list(),
    list(), FALSE)
TouchButtonUpgradeResource.jcell_instance <- NULL
TouchButtonUpgradeResource.jclinitDone <- FALSE
TouchButtonUpgradeResource.jclinit <- function() {
    if (!TouchButtonUpgradeResource.jclinitDone) {
        TouchButtonUpgradeResource.jclinitDone <<- TRUE
        TouchButtonUpgradeResource.jcell_instance <<- TouchButtonUpgradeResource.jnew_0()
    }
    invisible(NULL)
}
TouchButtonUpgradeResource.jstatic_instance <- function() { TouchButtonUpgradeResource.jclinit(); TouchButtonUpgradeResource.jcell_instance }
TouchButtonUpgradeResource.jsetstatic_instance <- function(jvalue) { TouchButtonUpgradeResource.jclinit(); TouchButtonUpgradeResource.jcell_instance <<- jvalue; invisible(jvalue) }

TouchButtonUpgradeResource.jfields <- function(this) {
    invisible(NULL)
}

TouchButtonUpgradeResource.jinit_0 <- function(this) {
        TouchButtonResource.jinit_2(this, "/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
        TouchButtonUpgradeResource.jfields(this)
    invisible(this)
}
TouchButtonUpgradeResource.jnew_0 <- function() { this <- JR.newObject(TouchButtonUpgradeResource.jclass); TouchButtonUpgradeResource.jinit_0(this); this }

TouchButtonUpgradeResource.jm_getInstance_0 <- function() {
        return(TouchButtonUpgradeResource.jstatic_instance())
}



