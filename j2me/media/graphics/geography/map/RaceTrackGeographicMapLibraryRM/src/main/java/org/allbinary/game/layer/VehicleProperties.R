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

VehicleProperties.jclass <- JR.newClass("VehicleProperties", function() JObject.jclass, function() list(),
    list(velocityProperties = NULL, vehicleFrictionProperties = NULL), FALSE)
VehicleProperties.jclinitDone <- FALSE
VehicleProperties.jclinit <- function() {
    if (!VehicleProperties.jclinitDone) {
        VehicleProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VehicleProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

VehicleProperties.jinit_2 <- function(this, velocityProperties, vehicleFrictionProperties) {
    JObject.jinit_0(this)
    VehicleProperties.jfields(this)
        this$velocityProperties <- velocityProperties
        this$vehicleFrictionProperties <- vehicleFrictionProperties
    invisible(this)
}
VehicleProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(VehicleProperties.jclass); VehicleProperties.jinit_2(this, jp1, jp2); this }

VehicleProperties.jvm_getVehicleFrictionProperties_0 <- function(this) {
        return(this$vehicleFrictionProperties)
}
JR.defineMethod(VehicleProperties.jclass, "jm_getVehicleFrictionProperties_0", VehicleProperties.jvm_getVehicleFrictionProperties_0)

VehicleProperties.jvm_setVehicleFrictionProperties_1 <- function(this, vehicleFrictionProperties) {
        this$vehicleFrictionProperties <- vehicleFrictionProperties
}
JR.defineMethod(VehicleProperties.jclass, "jm_setVehicleFrictionProperties_1", VehicleProperties.jvm_setVehicleFrictionProperties_1)

VehicleProperties.jvm_getVelocityProperties_0 <- function(this) {
        return(this$velocityProperties)
}
JR.defineMethod(VehicleProperties.jclass, "jm_getVelocityProperties_0", VehicleProperties.jvm_getVelocityProperties_0)



