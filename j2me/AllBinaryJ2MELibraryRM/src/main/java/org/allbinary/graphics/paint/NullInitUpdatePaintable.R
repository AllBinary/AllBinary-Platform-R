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

NullInitUpdatePaintable.jclass <- JR.newClass("NullInitUpdatePaintable", function() InitUpdatePaintable.jclass, function() list(),
    list(), FALSE)
NullInitUpdatePaintable.jcell_SINGLETON <- NULL
NullInitUpdatePaintable.jclinitDone <- FALSE
NullInitUpdatePaintable.jclinit <- function() {
    if (!NullInitUpdatePaintable.jclinitDone) {
        NullInitUpdatePaintable.jclinitDone <<- TRUE
        NullInitUpdatePaintable.jcell_SINGLETON <<- NullInitUpdatePaintable.jnew_0()
    }
    invisible(NULL)
}
NullInitUpdatePaintable.jstatic_SINGLETON <- function() { NullInitUpdatePaintable.jclinit(); NullInitUpdatePaintable.jcell_SINGLETON }
NullInitUpdatePaintable.jsetstatic_SINGLETON <- function(jvalue) { NullInitUpdatePaintable.jclinit(); NullInitUpdatePaintable.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullInitUpdatePaintable.jfields <- function(this) {
    invisible(NULL)
}

NullInitUpdatePaintable.jinit_0 <- function(this) {
    InitUpdatePaintable.jinit_0(this)
    NullInitUpdatePaintable.jfields(this)
    invisible(this)
}
NullInitUpdatePaintable.jnew_0 <- function() { this <- JR.newObject(NullInitUpdatePaintable.jclass); NullInitUpdatePaintable.jinit_0(this); this }

NullInitUpdatePaintable.jm_getInstance_0 <- function() {
        return(NullInitUpdatePaintable.jstatic_SINGLETON())
}



