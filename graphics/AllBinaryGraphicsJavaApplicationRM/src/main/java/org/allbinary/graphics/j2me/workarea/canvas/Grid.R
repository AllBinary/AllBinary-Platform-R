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
# package org.allbinary.graphics.j2me.workarea.canvas

Grid.jclass <- JR.newClass("Grid", function() JObject.jclass, function() list(),
    list(grid = NULL, isGridOn = FALSE, isGridPossible = FALSE, zoom = 0, isChanged = FALSE), FALSE)
Grid.jclinitDone <- FALSE
Grid.jclinit <- function() {
    if (!Grid.jclinitDone) {
        Grid.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Grid.jfields <- function(this) {
    invisible(NULL)
    this$isGridOn <- TRUE
    this$isGridPossible <- FALSE
    this$zoom <- 3
    this$isChanged <- TRUE
    invisible(NULL)
}

Grid.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Grid.jfields(this)
    invisible(this)
}
Grid.jnew_0 <- function() { this <- JR.newObject(Grid.jclass); Grid.jinit_0(this); this }

Grid.jinit_1 <- function(this, grid) {
    JObject.jinit_0(this)
    Grid.jfields(this)
        this$grid <- JR.get(grid, "grid")
        JR.send(this, "jm_showGrid_1", JR.get(grid, "isGridOn"))
        this$isGridPossible <- JR.get(grid, "isGridPossible")
        JR.send(this, "jm_setZoom_1", JR.send(grid, "jm_getZoom_0"))
    invisible(this)
}
Grid.jnew_1 <- function(jp1) { this <- JR.newObject(Grid.jclass); Grid.jinit_1(this, jp1); this }

Grid.jvm_isGridOn_0 <- function(this) {
        return(this$isGridOn)
}
JR.defineMethod(Grid.jclass, "jm_isGridOn_0", Grid.jvm_isGridOn_0)

Grid.jvm_isGridPossible_0 <- function(this) {
        return(this$isGridPossible)
}
JR.defineMethod(Grid.jclass, "jm_isGridPossible_0", Grid.jvm_isGridPossible_0)

Grid.jvm_getGrid_0 <- function(this) {
        return(this$grid)
}
JR.defineMethod(Grid.jclass, "jm_getGrid_0", Grid.jvm_getGrid_0)

Grid.jvm_getZoom_0 <- function(this) {
        return(this$zoom)
}
JR.defineMethod(Grid.jclass, "jm_getZoom_0", Grid.jvm_getZoom_0)

Grid.jvm_showGrid_1 <- function(this, value) {
        this$isGridOn <- value
}
JR.defineMethod(Grid.jclass, "jm_showGrid_1", Grid.jvm_showGrid_1)

Grid.jvm_setZoom_1 <- function(this, zoom) {
        this$zoom <- zoom
        if (this$zoom < 1) {
            zoom <- 1
        }
        this$isChanged <- TRUE
}
JR.defineMethod(Grid.jclass, "jm_setZoom_1", Grid.jvm_setZoom_1)



