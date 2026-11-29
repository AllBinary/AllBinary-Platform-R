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

MotionLaptopGameInputMapping.jclass <- JR.newClass("MotionLaptopGameInputMapping", function() PCGameInputMapping.jclass, function() list(),
    list(), FALSE)
MotionLaptopGameInputMapping.jclinitDone <- FALSE
MotionLaptopGameInputMapping.jclinit <- function() {
    if (!MotionLaptopGameInputMapping.jclinitDone) {
        MotionLaptopGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionLaptopGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}
MotionLaptopGameInputMapping.jinit_0 <- function(this) {
    PCGameInputMapping.jinit_0(this)
    MotionLaptopGameInputMapping.jfields(this)
    invisible(this)
}
MotionLaptopGameInputMapping.jnew_0 <- function() { this <- JR.newObject(MotionLaptopGameInputMapping.jclass); MotionLaptopGameInputMapping.jinit_0(this); this }

MotionLaptopGameInputMapping.jvm_getDefault_0 <- function(this) {
        return(JR.send(MotionLaptopDefaultGameInputMapping.jnew_0(), "jm_getInputMapping_0"))
}
JR.defineMethod(MotionLaptopGameInputMapping.jclass, "jm_getDefault_0", MotionLaptopGameInputMapping.jvm_getDefault_0)



