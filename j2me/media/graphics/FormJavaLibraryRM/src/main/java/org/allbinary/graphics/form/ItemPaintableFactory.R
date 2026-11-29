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

ItemPaintableFactory.jclass <- JR.newClass("ItemPaintableFactory", function() ItemPaintable.jclass, function() list(),
    list(), FALSE)
ItemPaintableFactory.jcell_instance <- NULL
ItemPaintableFactory.jclinitDone <- FALSE
ItemPaintableFactory.jclinit <- function() {
    if (!ItemPaintableFactory.jclinitDone) {
        ItemPaintableFactory.jclinitDone <<- TRUE
        ItemPaintableFactory.jcell_instance <<- ItemPaintableFactory.jnew_0()
    }
    invisible(NULL)
}
ItemPaintableFactory.jstatic_instance <- function() { ItemPaintableFactory.jclinit(); ItemPaintableFactory.jcell_instance }
ItemPaintableFactory.jsetstatic_instance <- function(jvalue) { ItemPaintableFactory.jclinit(); ItemPaintableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ItemPaintableFactory.jfields <- function(this) {
    invisible(NULL)
}
ItemPaintableFactory.jinit_0 <- function(this) {
    ItemPaintable.jinit_0(this)
    ItemPaintableFactory.jfields(this)
    invisible(this)
}
ItemPaintableFactory.jnew_0 <- function() { this <- JR.newObject(ItemPaintableFactory.jclass); ItemPaintableFactory.jinit_0(this); this }

ItemPaintableFactory.jm_getInstance_0 <- function() {
        return(ItemPaintableFactory.jstatic_instance())
}

ItemPaintableFactory.jvm_getInstanceItemPaintable_1 <- function(this, paintableForm) {
        return(ItemPaintableFactory.jstatic_instance())
}
JR.defineMethod(ItemPaintableFactory.jclass, "jm_getInstanceItemPaintable_1", ItemPaintableFactory.jvm_getInstanceItemPaintable_1)



