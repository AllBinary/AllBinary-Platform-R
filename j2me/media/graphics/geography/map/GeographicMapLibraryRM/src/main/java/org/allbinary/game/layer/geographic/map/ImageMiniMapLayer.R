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
# package org.allbinary.game.layer.geographic.map

ImageMiniMapLayer.jclass <- JR.newClass("ImageMiniMapLayer", function() MiniMapLayer.jclass, function() list(),
    list(image = NULL, anchor = 0), FALSE)
ImageMiniMapLayer.jclinitDone <- FALSE
ImageMiniMapLayer.jclinit <- function() {
    if (!ImageMiniMapLayer.jclinitDone) {
        ImageMiniMapLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageMiniMapLayer.jfields <- function(this) {
    this$image <- NullImage.jstatic_NULL_IMAGE()
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

ImageMiniMapLayer.jinit_2 <- function(this, geographicMapInterface, viewPosition) {
        MiniMapLayer.jinit_2(this, geographicMapInterface, viewPosition)
        ImageMiniMapLayer.jfields(this)
    invisible(this)
}
ImageMiniMapLayer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageMiniMapLayer.jclass); ImageMiniMapLayer.jinit_2(this, jp1, jp2); this }

ImageMiniMapLayer.jvm_init_0 <- function(this) {
        aWidth <- JR.send(this$allBinaryTiledLayer, "jm_getWidth_0")
        aHeight <- JR.send(this$allBinaryTiledLayer, "jm_getHeight_0")
        this$image <- PaintableToImageUtil.jm_getImage_3(this$allBinaryTiledLayer, aWidth, aHeight)
}
JR.defineMethod(ImageMiniMapLayer.jclass, "jm_init_0", ImageMiniMapLayer.jvm_init_0)

ImageMiniMapLayer.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_drawImage_4", this$image, this$x, this$y, this$anchor)
        JR.send(this, "jm_paintDots_1", graphics)
}
JR.defineMethod(ImageMiniMapLayer.jclass, "jm_paint_1", ImageMiniMapLayer.jvm_paint_1)



