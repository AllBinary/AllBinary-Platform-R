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
# package org.allbinary.game.physics.acceleration

BasicAccelerationProperties.jclass <- JR.newClass("BasicAccelerationProperties", function() JObject.jclass, function() list(),
    list(forward = 0, reverse = 0), FALSE)
BasicAccelerationProperties.jclinitDone <- FALSE
BasicAccelerationProperties.jclinit <- function() {
    if (!BasicAccelerationProperties.jclinitDone) {
        BasicAccelerationProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicAccelerationProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicAccelerationProperties.jinit_2 <- function(this, forward, reverse) {
    JObject.jinit_0(this)
    BasicAccelerationProperties.jfields(this)
        JR.send(this, "jm_setForward_1", forward)
        JR.send(this, "jm_setReverse_1", reverse)
    invisible(this)
}
BasicAccelerationProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicAccelerationProperties.jclass); BasicAccelerationProperties.jinit_2(this, jp1, jp2); this }

BasicAccelerationProperties.jvm_setReverse_1 <- function(this, reverse) {
        this$reverse <- reverse
}
JR.defineMethod(BasicAccelerationProperties.jclass, "jm_setReverse_1", BasicAccelerationProperties.jvm_setReverse_1)

BasicAccelerationProperties.jvm_getReverse_0 <- function(this) {
        return(this$reverse)
}
JR.defineMethod(BasicAccelerationProperties.jclass, "jm_getReverse_0", BasicAccelerationProperties.jvm_getReverse_0)

BasicAccelerationProperties.jvm_setForward_1 <- function(this, forward) {
        this$forward <- forward
}
JR.defineMethod(BasicAccelerationProperties.jclass, "jm_setForward_1", BasicAccelerationProperties.jvm_setForward_1)

BasicAccelerationProperties.jvm_getForward_0 <- function(this) {
        return(this$forward)
}
JR.defineMethod(BasicAccelerationProperties.jclass, "jm_getForward_0", BasicAccelerationProperties.jvm_getForward_0)



