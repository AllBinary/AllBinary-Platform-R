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
# package org.allbinary.input.automation

PointFactory.jclass <- JR.newClass("PointFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PointFactory.jcell_pointArray <- NULL
PointFactory.jclinitDone <- FALSE
PointFactory.jclinit <- function() {
    if (!PointFactory.jclinitDone) {
        PointFactory.jclinitDone <<- TRUE
        PointFactory.jcell_pointArray <<- JR.newArray(NULL, 3000, 3000)
    }
    invisible(NULL)
}
PointFactory.jstatic_pointArray <- function() { PointFactory.jclinit(); PointFactory.jcell_pointArray }
PointFactory.jsetstatic_pointArray <- function(jvalue) { PointFactory.jclinit(); PointFactory.jcell_pointArray <<- jvalue; invisible(jvalue) }

PointFactory.jfields <- function(this) {
    invisible(NULL)
}

PointFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointFactory.jfields(this)
    invisible(this)
}
PointFactory.jnew_0 <- function() { this <- JR.newObject(PointFactory.jclass); PointFactory.jinit_0(this); this }

PointFactory.jm_getInstance_2 <- function(x, y) {
        point <- JR.aget(JR.aget(PointFactory.jstatic_pointArray(), x), y)
        if (is.null(point)) {
            JR.aset(JR.aget(PointFactory.jstatic_pointArray(), x), y, Point.jnew_2(x, y))
            point <- JR.aget(JR.aget(PointFactory.jstatic_pointArray(), x), y)
        }
        return(point)
}



