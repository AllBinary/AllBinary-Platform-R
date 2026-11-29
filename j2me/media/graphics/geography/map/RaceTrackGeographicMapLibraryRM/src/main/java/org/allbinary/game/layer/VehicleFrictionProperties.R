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
# package org.allbinary.game.layer

VehicleFrictionProperties.jclass <- JR.newClass("VehicleFrictionProperties", function() FrictionProperties.jclass, function() list(),
    list(TIRE_FRICTION_NOMINATOR = 0, BRAKE_FRICTION_NOMINATOR = 0, AIR_FRICTION_NOMINATOR = 0, CRASH_FRICTION_NOMINATOR = 0), FALSE)
VehicleFrictionProperties.jclinitDone <- FALSE
VehicleFrictionProperties.jclinit <- function() {
    if (!VehicleFrictionProperties.jclinitDone) {
        VehicleFrictionProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VehicleFrictionProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VehicleFrictionProperties.jinit_4 <- function(this, tireFriction, brakeFriction, airFriction, crashFriction) {
    FrictionProperties.jinit_0(this)
    VehicleFrictionProperties.jfields(this)
        this$TIRE_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - tireFriction)
        this$BRAKE_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - brakeFriction)
        this$AIR_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - airFriction)
        this$CRASH_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - crashFriction)
    invisible(this)
}
VehicleFrictionProperties.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(VehicleFrictionProperties.jclass); VehicleFrictionProperties.jinit_4(this, jp1, jp2, jp3, jp4); this }

VehicleFrictionProperties.jvm_getTireFrictionNominator_0 <- function(this) {
        return(this$TIRE_FRICTION_NOMINATOR)
}
JR.defineMethod(VehicleFrictionProperties.jclass, "jm_getTireFrictionNominator_0", VehicleFrictionProperties.jvm_getTireFrictionNominator_0)

VehicleFrictionProperties.jvm_getBrakeFrictionNominator_0 <- function(this) {
        return(this$BRAKE_FRICTION_NOMINATOR)
}
JR.defineMethod(VehicleFrictionProperties.jclass, "jm_getBrakeFrictionNominator_0", VehicleFrictionProperties.jvm_getBrakeFrictionNominator_0)

VehicleFrictionProperties.jvm_getAirFrictionNominator_0 <- function(this) {
        return(this$AIR_FRICTION_NOMINATOR)
}
JR.defineMethod(VehicleFrictionProperties.jclass, "jm_getAirFrictionNominator_0", VehicleFrictionProperties.jvm_getAirFrictionNominator_0)

VehicleFrictionProperties.jvm_getCrashFrictionNominator_0 <- function(this) {
        return(this$CRASH_FRICTION_NOMINATOR)
}
JR.defineMethod(VehicleFrictionProperties.jclass, "jm_getCrashFrictionNominator_0", VehicleFrictionProperties.jvm_getCrashFrictionNominator_0)



