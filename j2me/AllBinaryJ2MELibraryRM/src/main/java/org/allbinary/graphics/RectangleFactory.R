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
# package org.allbinary.graphics

RectangleFactory.jclass <- JR.newClass("RectangleFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RectangleFactory.jcell_SINGLETON <- NULL
RectangleFactory.jcell_ARRAY_OF_ARRAYS <- NULL
RectangleFactory.jclinitDone <- FALSE
RectangleFactory.jclinit <- function() {
    if (!RectangleFactory.jclinitDone) {
        RectangleFactory.jclinitDone <<- TRUE
        RectangleFactory.jcell_SINGLETON <<- Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0)
        RectangleFactory.jcell_ARRAY_OF_ARRAYS <<- JR.newArray(NULL, 0, 0)
    }
    invisible(NULL)
}
RectangleFactory.jstatic_SINGLETON <- function() { RectangleFactory.jclinit(); RectangleFactory.jcell_SINGLETON }
RectangleFactory.jsetstatic_SINGLETON <- function(jvalue) { RectangleFactory.jclinit(); RectangleFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }
RectangleFactory.jstatic_ARRAY_OF_ARRAYS <- function() { RectangleFactory.jclinit(); RectangleFactory.jcell_ARRAY_OF_ARRAYS }
RectangleFactory.jsetstatic_ARRAY_OF_ARRAYS <- function(jvalue) { RectangleFactory.jclinit(); RectangleFactory.jcell_ARRAY_OF_ARRAYS <<- jvalue; invisible(jvalue) }

RectangleFactory.jfields <- function(this) {
    invisible(NULL)
}
RectangleFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RectangleFactory.jfields(this)
    invisible(this)
}
RectangleFactory.jnew_0 <- function() { this <- JR.newObject(RectangleFactory.jclass); RectangleFactory.jinit_0(this); this }



