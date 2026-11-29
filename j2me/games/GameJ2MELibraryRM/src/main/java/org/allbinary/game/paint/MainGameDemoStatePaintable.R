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
# package org.allbinary.game.paint

MainGameDemoStatePaintable.jclass <- JR.newClass("MainGameDemoStatePaintable", function() Paintable.jclass, function() list(),
    list(ownershipPaintableInterface = NULL, menuPaintableInterface = NULL), FALSE)
MainGameDemoStatePaintable.jclinitDone <- FALSE
MainGameDemoStatePaintable.jclinit <- function() {
    if (!MainGameDemoStatePaintable.jclinitDone) {
        MainGameDemoStatePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MainGameDemoStatePaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MainGameDemoStatePaintable.jinit_2 <- function(this, ownershipPaintableInterface, menuPaintableInterface) {
    Paintable.jinit_0(this)
    MainGameDemoStatePaintable.jfields(this)
        this$ownershipPaintableInterface <- ownershipPaintableInterface
        this$menuPaintableInterface <- menuPaintableInterface
    invisible(this)
}
MainGameDemoStatePaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MainGameDemoStatePaintable.jclass); MainGameDemoStatePaintable.jinit_2(this, jp1, jp2); this }

MainGameDemoStatePaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$menuPaintableInterface, "jm_paint_1", graphics)
        JR.send(this$ownershipPaintableInterface, "jm_paint_1", graphics)
}
JR.defineMethod(MainGameDemoStatePaintable.jclass, "jm_paint_1", MainGameDemoStatePaintable.jvm_paint_1)

MainGameDemoStatePaintable.jvm_getOwnershipPaintableInterface_0 <- function(this) {
        return(this$ownershipPaintableInterface)
}
JR.defineMethod(MainGameDemoStatePaintable.jclass, "jm_getOwnershipPaintableInterface_0", MainGameDemoStatePaintable.jvm_getOwnershipPaintableInterface_0)

MainGameDemoStatePaintable.jvm_getMenuPaintableInterface_0 <- function(this) {
        return(this$menuPaintableInterface)
}
JR.defineMethod(MainGameDemoStatePaintable.jclass, "jm_getMenuPaintableInterface_0", MainGameDemoStatePaintable.jvm_getMenuPaintableInterface_0)



