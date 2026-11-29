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
# package org.allbinary.layer

NullLayer.jclass <- JR.newClass("NullLayer", function() Layer.jclass, function() list(),
    list(), FALSE)
NullLayer.jcell_instance <- NULL
NullLayer.jclinitDone <- FALSE
NullLayer.jclinit <- function() {
    if (!NullLayer.jclinitDone) {
        NullLayer.jclinitDone <<- TRUE
        NullLayer.jcell_instance <<- NullLayer.jnew_0()
    }
    invisible(NULL)
}
NullLayer.jstatic_instance <- function() { NullLayer.jclinit(); NullLayer.jcell_instance }
NullLayer.jsetstatic_instance <- function(jvalue) { NullLayer.jclinit(); NullLayer.jcell_instance <<- jvalue; invisible(jvalue) }

NullLayer.jfields <- function(this) {
    invisible(NULL)
}

NullLayer.jinit_0 <- function(this) {
        Layer.jinit_2(this, 0, 0)
        NullLayer.jfields(this)
    invisible(this)
}
NullLayer.jnew_0 <- function() { this <- JR.newObject(NullLayer.jclass); NullLayer.jinit_0(this); this }

NullLayer.jm_getInstance_0 <- function() {
        return(NullLayer.jstatic_instance())
}

NullLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(NullLayer.jclass, "jm_paint_1", NullLayer.jvm_paint_1)



