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

NullPaintable.jclass <- JR.newClass("NullPaintable", function() Paintable.jclass, function() list(),
    list(), FALSE)
NullPaintable.jcell_SINGLETON <- NULL
NullPaintable.jclinitDone <- FALSE
NullPaintable.jclinit <- function() {
    if (!NullPaintable.jclinitDone) {
        NullPaintable.jclinitDone <<- TRUE
        NullPaintable.jcell_SINGLETON <<- NullPaintable.jnew_0()
    }
    invisible(NULL)
}
NullPaintable.jstatic_SINGLETON <- function() { NullPaintable.jclinit(); NullPaintable.jcell_SINGLETON }
NullPaintable.jsetstatic_SINGLETON <- function(jvalue) { NullPaintable.jclinit(); NullPaintable.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullPaintable.jfields <- function(this) {
    invisible(NULL)
}

NullPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    NullPaintable.jfields(this)
    invisible(this)
}
NullPaintable.jnew_0 <- function() { this <- JR.newObject(NullPaintable.jclass); NullPaintable.jinit_0(this); this }

NullPaintable.jm_getInstance_0 <- function() {
        return(NullPaintable.jstatic_SINGLETON())
}



