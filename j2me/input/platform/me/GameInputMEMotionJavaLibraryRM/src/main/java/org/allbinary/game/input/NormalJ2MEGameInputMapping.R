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

NormalJ2MEGameInputMapping.jclass <- JR.newClass("NormalJ2MEGameInputMapping", function() J2MEGameInputMapping.jclass, function() list(),
    list(), FALSE)
NormalJ2MEGameInputMapping.jclinitDone <- FALSE
NormalJ2MEGameInputMapping.jclinit <- function() {
    if (!NormalJ2MEGameInputMapping.jclinitDone) {
        NormalJ2MEGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NormalJ2MEGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}
NormalJ2MEGameInputMapping.jinit_0 <- function(this) {
    J2MEGameInputMapping.jinit_0(this)
    NormalJ2MEGameInputMapping.jfields(this)
    invisible(this)
}
NormalJ2MEGameInputMapping.jnew_0 <- function() { this <- JR.newObject(NormalJ2MEGameInputMapping.jclass); NormalJ2MEGameInputMapping.jinit_0(this); this }

NormalJ2MEGameInputMapping.jvm_getDefault_0 <- function(this) {
        return(JR.send(NormalJ2MEDefaultGameInputMapping.jnew_0(), "jm_getInputMapping_0"))
}
JR.defineMethod(NormalJ2MEGameInputMapping.jclass, "jm_getDefault_0", NormalJ2MEGameInputMapping.jvm_getDefault_0)



