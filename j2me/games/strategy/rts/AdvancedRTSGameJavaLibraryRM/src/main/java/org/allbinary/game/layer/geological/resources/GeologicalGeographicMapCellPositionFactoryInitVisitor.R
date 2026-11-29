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
# package org.allbinary.game.layer.geological.resources

GeologicalGeographicMapCellPositionFactoryInitVisitor.jclass <- JR.newClass("GeologicalGeographicMapCellPositionFactoryInitVisitor", function() JObject.jclass, function() list(GeographicMapCellPositionFactoryInitVisitorInterface.jclass),
    list(), FALSE)
GeologicalGeographicMapCellPositionFactoryInitVisitor.jclinitDone <- FALSE
GeologicalGeographicMapCellPositionFactoryInitVisitor.jclinit <- function() {
    if (!GeologicalGeographicMapCellPositionFactoryInitVisitor.jclinitDone) {
        GeologicalGeographicMapCellPositionFactoryInitVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeologicalGeographicMapCellPositionFactoryInitVisitor.jfields <- function(this) {
    invisible(NULL)
}
GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeologicalGeographicMapCellPositionFactoryInitVisitor.jfields(this)
    invisible(this)
}
GeologicalGeographicMapCellPositionFactoryInitVisitor.jnew_0 <- function() { this <- JR.newObject(GeologicalGeographicMapCellPositionFactoryInitVisitor.jclass); GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0(this); this }

GeologicalGeographicMapCellPositionFactoryInitVisitor.jvm_visit_2 <- function(this, tiledLayer, cellPosition) {
        geologicalGeographicMapCellPosition <- (cellPosition)
        JR.send(JR.send(geologicalGeographicMapCellPosition, "jm_getGeologicalResource_0"), "jm_init_0")
}
JR.defineMethod(GeologicalGeographicMapCellPositionFactoryInitVisitor.jclass, "jm_visit_2", GeologicalGeographicMapCellPositionFactoryInitVisitor.jvm_visit_2)



