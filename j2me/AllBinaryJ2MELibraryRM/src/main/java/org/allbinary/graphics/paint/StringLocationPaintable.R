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

StringLocationPaintable.jclass <- JR.newClass("StringLocationPaintable", function() LocationPaintable.jclass, function() list(),
    list(value = NULL), FALSE)
StringLocationPaintable.jclinitDone <- FALSE
StringLocationPaintable.jclinit <- function() {
    if (!StringLocationPaintable.jclinitDone) {
        StringLocationPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StringLocationPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StringLocationPaintable.jinit_1 <- function(this, value) {
    LocationPaintable.jinit_0(this)
    StringLocationPaintable.jfields(this)
        this$value <- value
    invisible(this)
}
StringLocationPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(StringLocationPaintable.jclass); StringLocationPaintable.jinit_1(this, jp1); this }

StringLocationPaintable.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawString_4", this$value, x, y, 0)
}
JR.defineMethod(StringLocationPaintable.jclass, "jm_paintXY_3", StringLocationPaintable.jvm_paintXY_3)



