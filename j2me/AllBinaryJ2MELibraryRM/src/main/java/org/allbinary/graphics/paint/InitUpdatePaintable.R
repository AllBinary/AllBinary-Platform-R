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

InitUpdatePaintable.jclass <- JR.newClass("InitUpdatePaintable", function() Paintable.jclass, function() list(InitUpdatePaintableInterface.jclass),
    list(), FALSE)
InitUpdatePaintable.jclinitDone <- FALSE
InitUpdatePaintable.jclinit <- function() {
    if (!InitUpdatePaintable.jclinitDone) {
        InitUpdatePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitUpdatePaintable.jfields <- function(this) {
    invisible(NULL)
}

InitUpdatePaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    InitUpdatePaintable.jfields(this)
    invisible(this)
}
InitUpdatePaintable.jnew_0 <- function() { this <- JR.newObject(InitUpdatePaintable.jclass); InitUpdatePaintable.jinit_0(this); this }

InitUpdatePaintable.jvm_init_0 <- function(this) {
}
JR.defineMethod(InitUpdatePaintable.jclass, "jm_init_0", InitUpdatePaintable.jvm_init_0)

InitUpdatePaintable.jvm_update_0 <- function(this) {
}
JR.defineMethod(InitUpdatePaintable.jclass, "jm_update_0", InitUpdatePaintable.jvm_update_0)



