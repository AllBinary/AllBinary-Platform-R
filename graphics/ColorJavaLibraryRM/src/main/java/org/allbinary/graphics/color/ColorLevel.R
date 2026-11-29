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
# package org.allbinary.graphics.color

ColorLevel.jclass <- JR.newClass("ColorLevel", function() JObject.jclass, function() list(),
    list(), FALSE)
ColorLevel.jcell_COLOR_MASK <- 0
ColorLevel.jcell_MIN <- 0
ColorLevel.jcell_AVG <- 0
ColorLevel.jcell_LIGHT <- 0
ColorLevel.jcell_HIGH <- 0
ColorLevel.jclinitDone <- FALSE
ColorLevel.jclinit <- function() {
    if (!ColorLevel.jclinitDone) {
        ColorLevel.jclinitDone <<- TRUE
        ColorLevel.jcell_COLOR_MASK <<- 0x00FFFFFF
        ColorLevel.jcell_MIN <<- 0x44
        ColorLevel.jcell_AVG <<- 0x77
        ColorLevel.jcell_LIGHT <<- 0xAA
        ColorLevel.jcell_HIGH <<- 0xEE
    }
    invisible(NULL)
}
ColorLevel.jstatic_COLOR_MASK <- function() { ColorLevel.jclinit(); ColorLevel.jcell_COLOR_MASK }
ColorLevel.jsetstatic_COLOR_MASK <- function(jvalue) { ColorLevel.jclinit(); ColorLevel.jcell_COLOR_MASK <<- jvalue; invisible(jvalue) }
ColorLevel.jstatic_MIN <- function() { ColorLevel.jclinit(); ColorLevel.jcell_MIN }
ColorLevel.jsetstatic_MIN <- function(jvalue) { ColorLevel.jclinit(); ColorLevel.jcell_MIN <<- jvalue; invisible(jvalue) }
ColorLevel.jstatic_AVG <- function() { ColorLevel.jclinit(); ColorLevel.jcell_AVG }
ColorLevel.jsetstatic_AVG <- function(jvalue) { ColorLevel.jclinit(); ColorLevel.jcell_AVG <<- jvalue; invisible(jvalue) }
ColorLevel.jstatic_LIGHT <- function() { ColorLevel.jclinit(); ColorLevel.jcell_LIGHT }
ColorLevel.jsetstatic_LIGHT <- function(jvalue) { ColorLevel.jclinit(); ColorLevel.jcell_LIGHT <<- jvalue; invisible(jvalue) }
ColorLevel.jstatic_HIGH <- function() { ColorLevel.jclinit(); ColorLevel.jcell_HIGH }
ColorLevel.jsetstatic_HIGH <- function(jvalue) { ColorLevel.jclinit(); ColorLevel.jcell_HIGH <<- jvalue; invisible(jvalue) }

ColorLevel.jfields <- function(this) {
    invisible(NULL)
}

ColorLevel.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorLevel.jfields(this)
    invisible(this)
}
ColorLevel.jnew_0 <- function() { this <- JR.newObject(ColorLevel.jclass); ColorLevel.jinit_0(this); this }



