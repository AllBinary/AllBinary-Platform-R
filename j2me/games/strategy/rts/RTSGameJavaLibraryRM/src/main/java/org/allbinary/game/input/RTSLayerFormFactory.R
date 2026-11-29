# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

RTSLayerFormFactory.jclass <- JR.newClass("RTSLayerFormFactory", function() JObject.jclass, function() list(RTSLayerFormFactoryInterface.jclass),
    list(), FALSE)
RTSLayerFormFactory.jclinitDone <- FALSE
RTSLayerFormFactory.jclinit <- function() {
    if (!RTSLayerFormFactory.jclinitDone) {
        RTSLayerFormFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerFormFactory.jfields <- function(this) {
    invisible(NULL)
}
RTSLayerFormFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSLayerFormFactory.jfields(this)
    invisible(this)
}
RTSLayerFormFactory.jnew_0 <- function() { this <- JR.newObject(RTSLayerFormFactory.jclass); RTSLayerFormFactory.jinit_0(this); this }

RTSLayerFormFactory.jvm_getInstance_1 <- function(this, rtsLayer) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayerFormFactory.jclass, "jm_getInstance_1", RTSLayerFormFactory.jvm_getInstance_1)



