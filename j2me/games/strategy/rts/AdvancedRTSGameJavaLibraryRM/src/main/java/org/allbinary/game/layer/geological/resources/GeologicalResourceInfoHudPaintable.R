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

GeologicalResourceInfoHudPaintable.jclass <- JR.newClass("GeologicalResourceInfoHudPaintable", function() WaypointInfoHudPaintable.jclass, function() list(),
    list(keyvalueDrawString = NULL, fontHeight = 0), FALSE)
GeologicalResourceInfoHudPaintable.jcell_RESOURCES <- NULL
GeologicalResourceInfoHudPaintable.jclinitDone <- FALSE
GeologicalResourceInfoHudPaintable.jclinit <- function() {
    if (!GeologicalResourceInfoHudPaintable.jclinitDone) {
        GeologicalResourceInfoHudPaintable.jclinitDone <<- TRUE
        GeologicalResourceInfoHudPaintable.jcell_RESOURCES <<- "Resources: "
    }
    invisible(NULL)
}
GeologicalResourceInfoHudPaintable.jstatic_RESOURCES <- function() { GeologicalResourceInfoHudPaintable.jclinit(); GeologicalResourceInfoHudPaintable.jcell_RESOURCES }
GeologicalResourceInfoHudPaintable.jsetstatic_RESOURCES <- function(jvalue) { GeologicalResourceInfoHudPaintable.jclinit(); GeologicalResourceInfoHudPaintable.jcell_RESOURCES <<- jvalue; invisible(jvalue) }

GeologicalResourceInfoHudPaintable.jfields <- function(this) {
    invisible(NULL)
    this$fontHeight <- 0
    invisible(NULL)
}

GeologicalResourceInfoHudPaintable.jinit_0 <- function(this) {
    WaypointInfoHudPaintable.jinit_0(this)
    GeologicalResourceInfoHudPaintable.jfields(this)
        this$keyvalueDrawString <- KeyValueDrawCharArray.jnew_2(GeologicalResourceInfoHudPaintable.jstatic_RESOURCES(), this$textX)
    invisible(this)
}
GeologicalResourceInfoHudPaintable.jnew_0 <- function() { this <- JR.newObject(GeologicalResourceInfoHudPaintable.jclass); GeologicalResourceInfoHudPaintable.jinit_0(this); this }

GeologicalResourceInfoHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(GeologicalResourceInfoHudPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- (JR.imul(2, JR.send(font, "jm_getHeight_0")))
}
JR.defineMethod(GeologicalResourceInfoHudPaintable.jclass, "jm_updateMeasurement_1", GeologicalResourceInfoHudPaintable.jvm_updateMeasurement_1)

GeologicalResourceInfoHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
        JR.sendSuper(GeologicalResourceInfoHudPaintable.jclass, this, "jm_updateSelectionInfo_0")
        rtsLayer <- this$rtsLayerP
        list <- JR.send(JR.get(rtsLayer, "geographicMapCellPositionAreaBase"), "jm_getOccupyingGeographicMapCellPositionList_0")
        total <- 0
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            geographicMapCellPosition <- JR.send(list, "jm_get_1", index)
            total <- JR.i32(total + (JR.send(JR.send(geographicMapCellPosition, "jm_getGeologicalResource_0"), "jm_getTotal_0")))
            }
        }
        JR.send(this$keyvalueDrawString, "jm_update_2", JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCharArray_1", total), JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCurrentTotalDigits_0"))
}
JR.defineMethod(GeologicalResourceInfoHudPaintable.jclass, "jm_updateSelectionInfo_0", GeologicalResourceInfoHudPaintable.jvm_updateSelectionInfo_0)

GeologicalResourceInfoHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(GeologicalResourceInfoHudPaintable.jclass, this, "jm_paint_1", graphics)
        JR.send(this$keyvalueDrawString, "jm_paint_2", graphics, (JR.i32(this$y + this$fontHeight)))
}
JR.defineMethod(GeologicalResourceInfoHudPaintable.jclass, "jm_paint_1", GeologicalResourceInfoHudPaintable.jvm_paint_1)



