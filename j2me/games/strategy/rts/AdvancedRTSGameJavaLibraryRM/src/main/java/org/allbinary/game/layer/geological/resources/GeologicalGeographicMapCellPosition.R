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

GeologicalGeographicMapCellPosition.jclass <- JR.newClass("GeologicalGeographicMapCellPosition", function() GeographicMapCellPosition.jclass, function() list(),
    list(geologicalResource = NULL), FALSE)
GeologicalGeographicMapCellPosition.jclinitDone <- FALSE
GeologicalGeographicMapCellPosition.jclinit <- function() {
    if (!GeologicalGeographicMapCellPosition.jclinitDone) {
        GeologicalGeographicMapCellPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeologicalGeographicMapCellPosition.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GeologicalGeographicMapCellPosition.jinit_7 <- function(this, column, row, columns, rows, width, height, geologicalResource) {
        GeographicMapCellPosition.jinit_6(this, column, row, columns, rows, width, height)
        GeologicalGeographicMapCellPosition.jfields(this)
        this$geologicalResource <- geologicalResource
    invisible(this)
}
GeologicalGeographicMapCellPosition.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(GeologicalGeographicMapCellPosition.jclass); GeologicalGeographicMapCellPosition.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

GeologicalGeographicMapCellPosition.jvm_getGeologicalResource_0 <- function(this) {
        return(this$geologicalResource)
}
JR.defineMethod(GeologicalGeographicMapCellPosition.jclass, "jm_getGeologicalResource_0", GeologicalGeographicMapCellPosition.jvm_getGeologicalResource_0)



