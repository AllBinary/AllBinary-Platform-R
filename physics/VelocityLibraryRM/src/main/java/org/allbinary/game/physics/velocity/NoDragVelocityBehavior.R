# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.physics.velocity

NoDragVelocityBehavior.jclass <- JR.newClass("NoDragVelocityBehavior", function() VelocityBehaviorBase.jclass, function() list(),
    list(), FALSE)
NoDragVelocityBehavior.jcell_instance <- NULL
NoDragVelocityBehavior.jclinitDone <- FALSE
NoDragVelocityBehavior.jclinit <- function() {
    if (!NoDragVelocityBehavior.jclinitDone) {
        NoDragVelocityBehavior.jclinitDone <<- TRUE
        NoDragVelocityBehavior.jcell_instance <<- NoDragVelocityBehavior.jnew_0()
    }
    invisible(NULL)
}
NoDragVelocityBehavior.jstatic_instance <- function() { NoDragVelocityBehavior.jclinit(); NoDragVelocityBehavior.jcell_instance }
NoDragVelocityBehavior.jsetstatic_instance <- function(jvalue) { NoDragVelocityBehavior.jclinit(); NoDragVelocityBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

NoDragVelocityBehavior.jfields <- function(this) {
    invisible(NULL)
}
NoDragVelocityBehavior.jinit_0 <- function(this) {
    VelocityBehaviorBase.jinit_0(this)
    NoDragVelocityBehavior.jfields(this)
    invisible(this)
}
NoDragVelocityBehavior.jnew_0 <- function() { this <- JR.newObject(NoDragVelocityBehavior.jclass); NoDragVelocityBehavior.jinit_0(this); this }



