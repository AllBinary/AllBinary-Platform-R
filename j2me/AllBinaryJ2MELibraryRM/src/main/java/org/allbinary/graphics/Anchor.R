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

Anchor.jclass <- JR.newClass("Anchor", function() JObject.jclass, function() list(),
    list(), FALSE)
Anchor.jcell_TOP_LEFT <- 0
Anchor.jclinitDone <- FALSE
Anchor.jclinit <- function() {
    if (!Anchor.jclinitDone) {
        Anchor.jclinitDone <<- TRUE
        Anchor.jcell_TOP_LEFT <<- JR.band(Graphics.jstatic_TOP(), Graphics.jstatic_LEFT())
    }
    invisible(NULL)
}
Anchor.jstatic_TOP_LEFT <- function() { Anchor.jclinit(); Anchor.jcell_TOP_LEFT }
Anchor.jsetstatic_TOP_LEFT <- function(jvalue) { Anchor.jclinit(); Anchor.jcell_TOP_LEFT <<- jvalue; invisible(jvalue) }

Anchor.jfields <- function(this) {
    invisible(NULL)
}
Anchor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Anchor.jfields(this)
    invisible(this)
}
Anchor.jnew_0 <- function() { this <- JR.newObject(Anchor.jclass); Anchor.jinit_0(this); this }



