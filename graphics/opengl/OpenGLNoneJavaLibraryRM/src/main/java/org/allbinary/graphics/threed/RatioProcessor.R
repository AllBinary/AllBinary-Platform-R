# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.threed

RatioProcessor.jclass <- JR.newClass("RatioProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
RatioProcessor.jclinitDone <- FALSE
RatioProcessor.jclinit <- function() {
    if (!RatioProcessor.jclinitDone) {
        RatioProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RatioProcessor.jfields <- function(this) {
    invisible(NULL)
}
RatioProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RatioProcessor.jfields(this)
    invisible(this)
}
RatioProcessor.jnew_0 <- function() { this <- JR.newObject(RatioProcessor.jclass); RatioProcessor.jinit_0(this); this }

RatioProcessor.jvm_setCustom_3 <- function(this, width, height, ratio) {
}
JR.defineMethod(RatioProcessor.jclass, "jm_setCustom_3", RatioProcessor.jvm_setCustom_3)



