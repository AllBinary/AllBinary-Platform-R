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

ProcessPaintable.jclass <- JR.newClass("ProcessPaintable", function() Paintable.jclass, function() list(),
    list(), FALSE)
ProcessPaintable.jclinitDone <- FALSE
ProcessPaintable.jclinit <- function() {
    if (!ProcessPaintable.jclinitDone) {
        ProcessPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProcessPaintable.jfields <- function(this) {
    invisible(NULL)
}
ProcessPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    ProcessPaintable.jfields(this)
    invisible(this)
}
ProcessPaintable.jnew_0 <- function() { this <- JR.newObject(ProcessPaintable.jclass); ProcessPaintable.jinit_0(this); this }

ProcessPaintable.jvm_process_0 <- function(this) {
}
JR.defineMethod(ProcessPaintable.jclass, "jm_process_0", ProcessPaintable.jvm_process_0)



