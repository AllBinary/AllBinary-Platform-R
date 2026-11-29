# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview.placement

TileMapPlacementVisitor.jclass <- JR.newClass("TileMapPlacementVisitor", function() JObject.jclass, function() list(),
    list(), FALSE)
TileMapPlacementVisitor.jclinitDone <- FALSE
TileMapPlacementVisitor.jclinit <- function() {
    if (!TileMapPlacementVisitor.jclinitDone) {
        TileMapPlacementVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TileMapPlacementVisitor.jfields <- function(this) {
    invisible(NULL)
}
TileMapPlacementVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TileMapPlacementVisitor.jfields(this)
    invisible(this)
}
TileMapPlacementVisitor.jnew_0 <- function() { this <- JR.newObject(TileMapPlacementVisitor.jclass); TileMapPlacementVisitor.jinit_0(this); this }

TileMapPlacementVisitor.jvm_visit_2 <- function(this, lastMap, mapData) {
}
JR.defineMethod(TileMapPlacementVisitor.jclass, "jm_visit_2", TileMapPlacementVisitor.jvm_visit_2)



