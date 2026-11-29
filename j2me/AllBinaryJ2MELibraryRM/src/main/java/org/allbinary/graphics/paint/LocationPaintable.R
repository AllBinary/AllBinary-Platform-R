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
# package org.allbinary.graphics.paint

LocationPaintable.jclass <- JR.newClass("LocationPaintable", function() JObject.jclass, function() list(LocationPaintableInterface.jclass),
    list(), FALSE)
LocationPaintable.jcell_instance <- NULL
LocationPaintable.jclinitDone <- FALSE
LocationPaintable.jclinit <- function() {
    if (!LocationPaintable.jclinitDone) {
        LocationPaintable.jclinitDone <<- TRUE
        LocationPaintable.jcell_instance <<- LocationPaintable.jnew_0()
    }
    invisible(NULL)
}
LocationPaintable.jstatic_instance <- function() { LocationPaintable.jclinit(); LocationPaintable.jcell_instance }
LocationPaintable.jsetstatic_instance <- function(jvalue) { LocationPaintable.jclinit(); LocationPaintable.jcell_instance <<- jvalue; invisible(jvalue) }

LocationPaintable.jfields <- function(this) {
    invisible(NULL)
}
LocationPaintable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LocationPaintable.jfields(this)
    invisible(this)
}
LocationPaintable.jnew_0 <- function() { this <- JR.newObject(LocationPaintable.jclass); LocationPaintable.jinit_0(this); this }

LocationPaintable.jm_getInstance_0 <- function() {
        return(LocationPaintable.jstatic_instance())
}

LocationPaintable.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(LocationPaintable.jclass, "jm_paintXY_3", LocationPaintable.jvm_paintXY_3)



