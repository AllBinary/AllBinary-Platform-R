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

VelocityBehaviorBase.jclass <- JR.newClass("VelocityBehaviorBase", function() JObject.jclass, function() list(),
    list(), FALSE)
VelocityBehaviorBase.jclinitDone <- FALSE
VelocityBehaviorBase.jclinit <- function() {
    if (!VelocityBehaviorBase.jclinitDone) {
        VelocityBehaviorBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VelocityBehaviorBase.jfields <- function(this) {
    invisible(NULL)
}
VelocityBehaviorBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VelocityBehaviorBase.jfields(this)
    invisible(this)
}
VelocityBehaviorBase.jnew_0 <- function() { this <- JR.newObject(VelocityBehaviorBase.jclass); VelocityBehaviorBase.jinit_0(this); this }

VelocityBehaviorBase.jvm_reduce_3 <- function(this, velocityProperties, nominator, denominator) {
}
JR.defineMethod(VelocityBehaviorBase.jclass, "jm_reduce_3", VelocityBehaviorBase.jvm_reduce_3)

VelocityBehaviorBase.jvm_reduceX_3 <- function(this, velocityProperties, nominator, denominator) {
}
JR.defineMethod(VelocityBehaviorBase.jclass, "jm_reduceX_3", VelocityBehaviorBase.jvm_reduceX_3)

VelocityBehaviorBase.jvm_reduceY_3 <- function(this, velocityProperties, nominator, denominator) {
}
JR.defineMethod(VelocityBehaviorBase.jclass, "jm_reduceY_3", VelocityBehaviorBase.jvm_reduceY_3)



