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

Paintable.jclass <- JR.newClass("Paintable", function() JObject.jclass, function() list(PaintableInterface.jclass),
    list(), FALSE)
Paintable.jclinitDone <- FALSE
Paintable.jclinit <- function() {
    if (!Paintable.jclinitDone) {
        Paintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Paintable.jfields <- function(this) {
    invisible(NULL)
}
Paintable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Paintable.jfields(this)
    invisible(this)
}
Paintable.jnew_0 <- function() { this <- JR.newObject(Paintable.jclass); Paintable.jinit_0(this); this }

Paintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
}
JR.defineMethod(Paintable.jclass, "jm_setBasicColorP_1", Paintable.jvm_setBasicColorP_1)

Paintable.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(Paintable.jclass, "jm_paint_1", Paintable.jvm_paint_1)

Paintable.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(Paintable.jclass, "jm_paintThreed_1", Paintable.jvm_paintThreed_1)



