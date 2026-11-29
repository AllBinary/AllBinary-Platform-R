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
# package org.allbinary.game.input

MotionJ2MEGameInputMapping.jclass <- JR.newClass("MotionJ2MEGameInputMapping", function() J2MEGameInputMapping.jclass, function() list(),
    list(), FALSE)
MotionJ2MEGameInputMapping.jclinitDone <- FALSE
MotionJ2MEGameInputMapping.jclinit <- function() {
    if (!MotionJ2MEGameInputMapping.jclinitDone) {
        MotionJ2MEGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionJ2MEGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}
MotionJ2MEGameInputMapping.jinit_0 <- function(this) {
    J2MEGameInputMapping.jinit_0(this)
    MotionJ2MEGameInputMapping.jfields(this)
    invisible(this)
}
MotionJ2MEGameInputMapping.jnew_0 <- function() { this <- JR.newObject(MotionJ2MEGameInputMapping.jclass); MotionJ2MEGameInputMapping.jinit_0(this); this }

MotionJ2MEGameInputMapping.jvm_getDefault_0 <- function(this) {
        return(JR.send(MotionJ2MEDefaultGameInputMapping.jnew_0(), "jm_getInputMapping_0"))
}
JR.defineMethod(MotionJ2MEGameInputMapping.jclass, "jm_getDefault_0", MotionJ2MEGameInputMapping.jvm_getDefault_0)



