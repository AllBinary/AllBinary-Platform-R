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
# package org.allbinary.graphics.form

ItemPaintable.jclass <- JR.newClass("ItemPaintable", function() JObject.jclass, function() list(),
    list(), FALSE)
ItemPaintable.jclinitDone <- FALSE
ItemPaintable.jclinit <- function() {
    if (!ItemPaintable.jclinitDone) {
        ItemPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ItemPaintable.jfields <- function(this) {
    invisible(NULL)
}
ItemPaintable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ItemPaintable.jfields(this)
    invisible(this)
}
ItemPaintable.jnew_0 <- function() { this <- JR.newObject(ItemPaintable.jclass); ItemPaintable.jinit_0(this); this }

ItemPaintable.jvm_paint_4 <- function(this, graphics, currentIndex, x, y) {
}
JR.defineMethod(ItemPaintable.jclass, "jm_paint_4", ItemPaintable.jvm_paint_4)



