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
# package org.allbinary.game.tracking

Tracking.jclass <- JR.newClass("Tracking", function() JObject.jclass, function() list(),
    list(), FALSE)
Tracking.jclinitDone <- FALSE
Tracking.jclinit <- function() {
    if (!Tracking.jclinitDone) {
        Tracking.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Tracking.jfields <- function(this) {
    invisible(NULL)
}

Tracking.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Tracking.jfields(this)
    invisible(this)
}
Tracking.jnew_0 <- function() { this <- JR.newObject(Tracking.jclass); Tracking.jinit_0(this); this }

Tracking.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(Tracking.jclass, "jm_paint_1", Tracking.jvm_paint_1)



