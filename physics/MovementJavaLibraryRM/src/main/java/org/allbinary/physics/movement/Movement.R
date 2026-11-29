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
# package org.allbinary.physics.movement

Movement.jclass <- JR.newClass("Movement", function() JObject.jclass, function() list(MovementInterface.jclass),
    list(), FALSE)
Movement.jclinitDone <- FALSE
Movement.jclinit <- function() {
    if (!Movement.jclinitDone) {
        Movement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Movement.jfields <- function(this) {
    invisible(NULL)
}

Movement.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Movement.jfields(this)
    invisible(this)
}
Movement.jnew_0 <- function() { this <- JR.newObject(Movement.jclass); Movement.jinit_0(this); this }

Movement.jvm_init_3 <- function(this, speedBasicDecimal, angle, otherAngle) {
}
JR.defineMethod(Movement.jclass, "jm_init_3", Movement.jvm_init_3)

Movement.jvm_process_1 <- function(this, layer) {
}
JR.defineMethod(Movement.jclass, "jm_process_1", Movement.jvm_process_1)

Movement.jvm_stop_0 <- function(this) {
}
JR.defineMethod(Movement.jclass, "jm_stop_0", Movement.jvm_stop_0)



