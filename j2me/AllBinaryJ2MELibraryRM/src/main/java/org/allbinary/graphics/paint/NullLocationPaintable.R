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

NullLocationPaintable.jclass <- JR.newClass("NullLocationPaintable", function() LocationPaintable.jclass, function() list(),
    list(), FALSE)
NullLocationPaintable.jcell_instanceC <- NULL
NullLocationPaintable.jclinitDone <- FALSE
NullLocationPaintable.jclinit <- function() {
    if (!NullLocationPaintable.jclinitDone) {
        NullLocationPaintable.jclinitDone <<- TRUE
        NullLocationPaintable.jcell_instanceC <<- NullLocationPaintable.jnew_0()
    }
    invisible(NULL)
}
NullLocationPaintable.jstatic_instanceC <- function() { NullLocationPaintable.jclinit(); NullLocationPaintable.jcell_instanceC }
NullLocationPaintable.jsetstatic_instanceC <- function(jvalue) { NullLocationPaintable.jclinit(); NullLocationPaintable.jcell_instanceC <<- jvalue; invisible(jvalue) }

NullLocationPaintable.jfields <- function(this) {
    invisible(NULL)
}
NullLocationPaintable.jinit_0 <- function(this) {
    LocationPaintable.jinit_0(this)
    NullLocationPaintable.jfields(this)
    invisible(this)
}
NullLocationPaintable.jnew_0 <- function() { this <- JR.newObject(NullLocationPaintable.jclass); NullLocationPaintable.jinit_0(this); this }

NullLocationPaintable.jm_getInstance_0 <- function() {
        return(NullLocationPaintable.jstatic_instanceC())
}



