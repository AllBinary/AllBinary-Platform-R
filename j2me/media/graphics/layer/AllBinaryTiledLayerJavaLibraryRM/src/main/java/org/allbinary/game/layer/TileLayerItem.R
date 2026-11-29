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
# package org.allbinary.game.layer

TileLayerItem.jclass <- JR.newClass("TileLayerItem", function() ABCustomItem.jclass, function() list(ABCustomItemInterface.jclass),
    list(tiledLayer = NULL), FALSE)
TileLayerItem.jclinitDone <- FALSE
TileLayerItem.jclinit <- function() {
    if (!TileLayerItem.jclinitDone) {
        TileLayerItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TileLayerItem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TileLayerItem.jinit_6 <- function(this, label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ABCustomItem.jinit_3(this, label, backgroundBasicColor, foregroundBasicColor)
        TileLayerItem.jfields(this)
        this$tiledLayer <- tiledLayer
    invisible(this)
}
TileLayerItem.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(TileLayerItem.jclass); TileLayerItem.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

TileLayerItem.jvm_setOwner_1 <- function(this, owner) {
}
JR.defineMethod(TileLayerItem.jclass, "jm_setOwner_1", TileLayerItem.jvm_setOwner_1)

TileLayerItem.jvm_getMinimumWidth_0 <- function(this) {
        return(JR.send(this$tiledLayer, "jm_getWidth_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getMinimumWidth_0", TileLayerItem.jvm_getMinimumWidth_0)

TileLayerItem.jvm_getMinimumHeight_0 <- function(this) {
        return(JR.send(this$tiledLayer, "jm_getHeight_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getMinimumHeight_0", TileLayerItem.jvm_getMinimumHeight_0)

TileLayerItem.jvm_getMinContentHeight_0 <- function(this) {
        return(JR.send(this$tiledLayer, "jm_getHeight_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getMinContentHeight_0", TileLayerItem.jvm_getMinContentHeight_0)

TileLayerItem.jvm_getMinContentWidth_0 <- function(this) {
        return(JR.send(this$tiledLayer, "jm_getWidth_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getMinContentWidth_0", TileLayerItem.jvm_getMinContentWidth_0)

TileLayerItem.jvm_getPrefContentHeight_1 <- function(this, width) {
        return(JR.send(this$tiledLayer, "jm_getHeight_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getPrefContentHeight_1", TileLayerItem.jvm_getPrefContentHeight_1)

TileLayerItem.jvm_getPrefContentWidth_1 <- function(this, height) {
        return(JR.send(this$tiledLayer, "jm_getWidth_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getPrefContentWidth_1", TileLayerItem.jvm_getPrefContentWidth_1)

TileLayerItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$tiledLayer, "jm_setPosition_3", x, y, JR.send(this$tiledLayer, "jm_getZP_0"))
        JR.send(this$tiledLayer, "jm_paint_1", graphics)
}
JR.defineMethod(TileLayerItem.jclass, "jm_paintXY_3", TileLayerItem.jvm_paintXY_3)

TileLayerItem.jvm_paintUnselected_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(TileLayerItem.jclass, "jm_paintUnselected_3", TileLayerItem.jvm_paintUnselected_3)

TileLayerItem.jvm_getLabel_0 <- function(this) {
        return(JR.sendSuper(TileLayerItem.jclass, this, "jm_getLabel_0"))
}
JR.defineMethod(TileLayerItem.jclass, "jm_getLabel_0", TileLayerItem.jvm_getLabel_0)



