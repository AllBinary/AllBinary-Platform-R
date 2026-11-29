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
# package org.allbinary.game.physics

FrictionProperties.jclass <- JR.newClass("FrictionProperties", function() JObject.jclass, function() list(),
    list(), FALSE)
FrictionProperties.jclinitDone <- FALSE
FrictionProperties.jclinit <- function() {
    if (!FrictionProperties.jclinitDone) {
        FrictionProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FrictionProperties.jfields <- function(this) {
    invisible(NULL)
}

FrictionProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FrictionProperties.jfields(this)
    invisible(this)
}
FrictionProperties.jnew_0 <- function() { this <- JR.newObject(FrictionProperties.jclass); FrictionProperties.jinit_0(this); this }

FrictionProperties.jvm_friction_2 <- function(this, velocityProperties, nominator) {
        JR.send(DragVelocityBehavior.jstatic_instance(), "jm_reduce_3", velocityProperties, nominator, FrictionData.jm_getFrictionDenominator_0())
}
JR.defineMethod(FrictionProperties.jclass, "jm_friction_2", FrictionProperties.jvm_friction_2)



