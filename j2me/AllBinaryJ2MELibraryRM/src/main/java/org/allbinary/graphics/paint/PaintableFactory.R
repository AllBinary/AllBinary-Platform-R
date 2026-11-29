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

PaintableFactory.jclass <- JR.newClass("PaintableFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PaintableFactory.jclinitDone <- FALSE
PaintableFactory.jclinit <- function() {
    if (!PaintableFactory.jclinitDone) {
        PaintableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaintableFactory.jfields <- function(this) {
    invisible(NULL)
}
PaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaintableFactory.jfields(this)
    invisible(this)
}
PaintableFactory.jnew_0 <- function() { this <- JR.newObject(PaintableFactory.jclass); PaintableFactory.jinit_0(this); this }

PaintableFactory.jvm_getInstance_0 <- function(this) {
        return(NullPaintable.jm_getInstance_0())
}
JR.defineMethod(PaintableFactory.jclass, "jm_getInstance_0", PaintableFactory.jvm_getInstance_0)



