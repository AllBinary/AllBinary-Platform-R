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

NoMovementFactory.jclass <- JR.newClass("NoMovementFactory", function() JObject.jclass, function() list(),
    list(movement = NULL), FALSE)
NoMovementFactory.jcell_instance <- NULL
NoMovementFactory.jclinitDone <- FALSE
NoMovementFactory.jclinit <- function() {
    if (!NoMovementFactory.jclinitDone) {
        NoMovementFactory.jclinitDone <<- TRUE
        NoMovementFactory.jcell_instance <<- NoMovementFactory.jnew_0()
    }
    invisible(NULL)
}
NoMovementFactory.jstatic_instance <- function() { NoMovementFactory.jclinit(); NoMovementFactory.jcell_instance }
NoMovementFactory.jsetstatic_instance <- function(jvalue) { NoMovementFactory.jclinit(); NoMovementFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NoMovementFactory.jfields <- function(this) {
    this$movement <- Movement.jnew_0()
    invisible(NULL)
}
NoMovementFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoMovementFactory.jfields(this)
    invisible(this)
}
NoMovementFactory.jnew_0 <- function() { this <- JR.newObject(NoMovementFactory.jclass); NoMovementFactory.jinit_0(this); this }

NoMovementFactory.jm_getInstance_0 <- function() {
        return(NoMovementFactory.jstatic_instance())
}

NoMovementFactory.jvm_getMovmentInstance_0 <- function(this) {
        return(this$movement)
}
JR.defineMethod(NoMovementFactory.jclass, "jm_getMovmentInstance_0", NoMovementFactory.jvm_getMovmentInstance_0)



