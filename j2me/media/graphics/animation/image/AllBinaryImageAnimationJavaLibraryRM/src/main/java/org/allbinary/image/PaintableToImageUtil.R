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
# package org.allbinary.image

PaintableToImageUtil.jclass <- JR.newClass("PaintableToImageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PaintableToImageUtil.jcell_instance <- NULL
PaintableToImageUtil.jclinitDone <- FALSE
PaintableToImageUtil.jclinit <- function() {
    if (!PaintableToImageUtil.jclinitDone) {
        PaintableToImageUtil.jclinitDone <<- TRUE
        PaintableToImageUtil.jcell_instance <<- PaintableToImageUtil.jnew_0()
    }
    invisible(NULL)
}
PaintableToImageUtil.jstatic_instance <- function() { PaintableToImageUtil.jclinit(); PaintableToImageUtil.jcell_instance }
PaintableToImageUtil.jsetstatic_instance <- function(jvalue) { PaintableToImageUtil.jclinit(); PaintableToImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PaintableToImageUtil.jfields <- function(this) {
    invisible(NULL)
}
PaintableToImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaintableToImageUtil.jfields(this)
    invisible(this)
}
PaintableToImageUtil.jnew_0 <- function() { this <- JR.newObject(PaintableToImageUtil.jclass); PaintableToImageUtil.jinit_0(this); this }

PaintableToImageUtil.jm_getImage_3 <- function(paintableInterface, width, height) {
        image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_get_3", JR.className(PaintableToImageUtil.jstatic_instance()), width, height)
        graphics <- JR.send(image, "jm_getGraphics_0")
        JR.send(paintableInterface, "jm_paint_1", graphics)
        return(image)
}



