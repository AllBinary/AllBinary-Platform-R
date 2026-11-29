# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.form

ItemIndexPaintable.jclass <- JR.newClass("ItemIndexPaintable", function() JObject.jclass, function() list(),
    list(), FALSE)
ItemIndexPaintable.jcell_instance <- NULL
ItemIndexPaintable.jclinitDone <- FALSE
ItemIndexPaintable.jclinit <- function() {
    if (!ItemIndexPaintable.jclinitDone) {
        ItemIndexPaintable.jclinitDone <<- TRUE
        ItemIndexPaintable.jcell_instance <<- ItemIndexPaintable.jnew_0()
    }
    invisible(NULL)
}
ItemIndexPaintable.jstatic_instance <- function() { ItemIndexPaintable.jclinit(); ItemIndexPaintable.jcell_instance }
ItemIndexPaintable.jsetstatic_instance <- function(jvalue) { ItemIndexPaintable.jclinit(); ItemIndexPaintable.jcell_instance <<- jvalue; invisible(jvalue) }

ItemIndexPaintable.jfields <- function(this) {
    invisible(NULL)
}
ItemIndexPaintable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ItemIndexPaintable.jfields(this)
    invisible(this)
}
ItemIndexPaintable.jnew_0 <- function() { this <- JR.newObject(ItemIndexPaintable.jclass); ItemIndexPaintable.jinit_0(this); this }

ItemIndexPaintable.jm_getInstance_0 <- function() {
        return(ItemIndexPaintable.jstatic_instance())
}

ItemIndexPaintable.jvm_paint_5 <- function(this, graphics, index, item, dx, dy) {
        return(0)
}
JR.defineMethod(ItemIndexPaintable.jclass, "jm_paint_5", ItemIndexPaintable.jvm_paint_5)



