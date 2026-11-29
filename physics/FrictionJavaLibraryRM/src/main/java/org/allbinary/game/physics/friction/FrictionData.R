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
# package org.allbinary.game.physics.friction

FrictionData.jclass <- JR.newClass("FrictionData", function() JObject.jclass, function() list(),
    list(), FALSE)
FrictionData.jcell_FRICTION_DENOMINATOR <- 0
FrictionData.jclinitDone <- FALSE
FrictionData.jclinit <- function() {
    if (!FrictionData.jclinitDone) {
        FrictionData.jclinitDone <<- TRUE
        FrictionData.jcell_FRICTION_DENOMINATOR <<- 100
    }
    invisible(NULL)
}
FrictionData.jstatic_FRICTION_DENOMINATOR <- function() { FrictionData.jclinit(); FrictionData.jcell_FRICTION_DENOMINATOR }
FrictionData.jsetstatic_FRICTION_DENOMINATOR <- function(jvalue) { FrictionData.jclinit(); FrictionData.jcell_FRICTION_DENOMINATOR <<- jvalue; invisible(jvalue) }

FrictionData.jfields <- function(this) {
    invisible(NULL)
}

FrictionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FrictionData.jfields(this)
    invisible(this)
}
FrictionData.jnew_0 <- function() { this <- JR.newObject(FrictionData.jclass); FrictionData.jinit_0(this); this }

FrictionData.jm_getFrictionDenominator_0 <- function() {
        return(FrictionData.jstatic_FRICTION_DENOMINATOR())
}



