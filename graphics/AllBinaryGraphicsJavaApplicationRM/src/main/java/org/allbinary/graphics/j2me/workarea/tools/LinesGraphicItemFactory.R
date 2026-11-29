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
# package org.allbinary.graphics.j2me.workarea.tools

LinesGraphicItemFactory.jclass <- JR.newClass("LinesGraphicItemFactory", function() JObject.jclass, function() list(GraphicsItemInterfaceFactoryInterface.jclass),
    list(), FALSE)
LinesGraphicItemFactory.jclinitDone <- FALSE
LinesGraphicItemFactory.jclinit <- function() {
    if (!LinesGraphicItemFactory.jclinitDone) {
        LinesGraphicItemFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LinesGraphicItemFactory.jfields <- function(this) {
    invisible(NULL)
}
LinesGraphicItemFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LinesGraphicItemFactory.jfields(this)
    invisible(this)
}
LinesGraphicItemFactory.jnew_0 <- function() { this <- JR.newObject(LinesGraphicItemFactory.jclass); LinesGraphicItemFactory.jinit_0(this); this }

LinesGraphicItemFactory.jvm_getInstance_1 <- function(this, canvasJPanel) {
        return(LinesGraphicItem.jnew_0())
}
JR.defineMethod(LinesGraphicItemFactory.jclass, "jm_getInstance_1", LinesGraphicItemFactory.jvm_getInstance_1)



