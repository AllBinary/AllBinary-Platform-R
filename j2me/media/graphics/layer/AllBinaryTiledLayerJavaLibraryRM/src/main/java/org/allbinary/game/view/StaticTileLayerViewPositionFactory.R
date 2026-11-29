# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.view

StaticTileLayerViewPositionFactory.jclass <- JR.newClass("StaticTileLayerViewPositionFactory", function() JObject.jclass, function() list(ViewPositionFactoryInterface.jclass),
    list(), FALSE)
StaticTileLayerViewPositionFactory.jclinitDone <- FALSE
StaticTileLayerViewPositionFactory.jclinit <- function() {
    if (!StaticTileLayerViewPositionFactory.jclinitDone) {
        StaticTileLayerViewPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticTileLayerViewPositionFactory.jfields <- function(this) {
    invisible(NULL)
}
StaticTileLayerViewPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StaticTileLayerViewPositionFactory.jfields(this)
    invisible(this)
}
StaticTileLayerViewPositionFactory.jnew_0 <- function() { this <- JR.newObject(StaticTileLayerViewPositionFactory.jclass); StaticTileLayerViewPositionFactory.jinit_0(this); this }

StaticTileLayerViewPositionFactory.jvm_getInstance_0 <- function(this) {
        return(StaticTileLayerIntoPositionViewPosition.jnew_0())
}
JR.defineMethod(StaticTileLayerViewPositionFactory.jclass, "jm_getInstance_0", StaticTileLayerViewPositionFactory.jvm_getInstance_0)



