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

PointHelper.jclass <- JR.newClass("PointHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
PointHelper.jcell_two <- 0
PointHelper.jclinitDone <- FALSE
PointHelper.jclinit <- function() {
    if (!PointHelper.jclinitDone) {
        PointHelper.jclinitDone <<- TRUE
        PointHelper.jcell_two <<- 2
    }
    invisible(NULL)
}
PointHelper.jstatic_two <- function() { PointHelper.jclinit(); PointHelper.jcell_two }
PointHelper.jsetstatic_two <- function(jvalue) { PointHelper.jclinit(); PointHelper.jcell_two <<- jvalue; invisible(jvalue) }

PointHelper.jfields <- function(this) {
    invisible(NULL)
}

PointHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointHelper.jfields(this)
    invisible(this)
}
PointHelper.jnew_0 <- function() { this <- JR.newObject(PointHelper.jclass); PointHelper.jinit_0(this); this }

PointHelper.jm_getCenterPoint_1 <- function(rectangle) {
        x <- JR.send(rectangle, "jm_getX_0") + JR.send(rectangle, "jm_getWidth_0") / PointHelper.jstatic_two()
        y <- JR.send(rectangle, "jm_getY_0") + JR.send(rectangle, "jm_getHeight_0") / PointHelper.jstatic_two()
        return(PointFactory.jm_getInstance_2(JR.d2i(x), JR.d2i(y)))
}



