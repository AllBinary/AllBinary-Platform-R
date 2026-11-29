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
# package org.allbinary.game.layer.item

LayerInterfaceFactoryImageItem.jclass <- JR.newClass("LayerInterfaceFactoryImageItem", function() ABCustomImageItem.jclass, function() list(),
    list(animationArray = NULL, layerInterfaceFactoryInterface = NULL), FALSE)
LayerInterfaceFactoryImageItem.jclinitDone <- FALSE
LayerInterfaceFactoryImageItem.jclinit <- function() {
    if (!LayerInterfaceFactoryImageItem.jclinitDone) {
        LayerInterfaceFactoryImageItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerInterfaceFactoryImageItem.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LayerInterfaceFactoryImageItem.jinit_7 <- function(this, label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface) {
        ABCustomImageItem.jinit_6(this, label, img, layout, altText, basicColor, 0)
        LayerInterfaceFactoryImageItem.jfields(this)
        this$animationArray <- animationArray
        this$layerInterfaceFactoryInterface <- layerInterfaceFactoryInterface
    invisible(this)
}
LayerInterfaceFactoryImageItem.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(LayerInterfaceFactoryImageItem.jclass); LayerInterfaceFactoryImageItem.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

LayerInterfaceFactoryImageItem.jvm_getLayerInterfaceFactoryInterface_0 <- function(this) {
        return(this$layerInterfaceFactoryInterface)
}
JR.defineMethod(LayerInterfaceFactoryImageItem.jclass, "jm_getLayerInterfaceFactoryInterface_0", LayerInterfaceFactoryImageItem.jvm_getLayerInterfaceFactoryInterface_0)

LayerInterfaceFactoryImageItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(LayerInterfaceFactoryImageItem.jclass, this, "jm_paintXY_3", graphics, x, y)
        {
            index <- JR.alength(this$animationArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationArray, index), "jm_paintXY_3", graphics, x, y)
            }
        }
}
JR.defineMethod(LayerInterfaceFactoryImageItem.jclass, "jm_paintXY_3", LayerInterfaceFactoryImageItem.jvm_paintXY_3)



