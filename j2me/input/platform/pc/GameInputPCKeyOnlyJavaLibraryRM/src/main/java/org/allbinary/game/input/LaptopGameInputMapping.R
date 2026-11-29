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

LaptopGameInputMapping.jclass <- JR.newClass("LaptopGameInputMapping", function() PCGameInputMapping.jclass, function() list(),
    list(), FALSE)
LaptopGameInputMapping.jclinitDone <- FALSE
LaptopGameInputMapping.jclinit <- function() {
    if (!LaptopGameInputMapping.jclinitDone) {
        LaptopGameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LaptopGameInputMapping.jfields <- function(this) {
    invisible(NULL)
}
LaptopGameInputMapping.jinit_0 <- function(this) {
    PCGameInputMapping.jinit_0(this)
    LaptopGameInputMapping.jfields(this)
    invisible(this)
}
LaptopGameInputMapping.jnew_0 <- function() { this <- JR.newObject(LaptopGameInputMapping.jclass); LaptopGameInputMapping.jinit_0(this); this }

LaptopGameInputMapping.jvm_getDefault_0 <- function(this) {
        return(JR.send(LaptopDefaultGameInputMapping.jnew_0(), "jm_getInputMapping_0"))
}
JR.defineMethod(LaptopGameInputMapping.jclass, "jm_getDefault_0", LaptopGameInputMapping.jvm_getDefault_0)



