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
# package org.allbinary.thread

NullRunnable.jclass <- JR.newClass("NullRunnable", function() ARunnable.jclass, function() list(),
    list(), FALSE)
NullRunnable.jcell_instance <- NULL
NullRunnable.jclinitDone <- FALSE
NullRunnable.jclinit <- function() {
    if (!NullRunnable.jclinitDone) {
        NullRunnable.jclinitDone <<- TRUE
        NullRunnable.jcell_instance <<- NullRunnable.jnew_0()
    }
    invisible(NULL)
}
NullRunnable.jstatic_instance <- function() { NullRunnable.jclinit(); NullRunnable.jcell_instance }
NullRunnable.jsetstatic_instance <- function(jvalue) { NullRunnable.jclinit(); NullRunnable.jcell_instance <<- jvalue; invisible(jvalue) }

NullRunnable.jfields <- function(this) {
    invisible(NULL)
}

NullRunnable.jinit_0 <- function(this) {
    ARunnable.jinit_0(this)
    NullRunnable.jfields(this)
    invisible(this)
}
NullRunnable.jnew_0 <- function() { this <- JR.newObject(NullRunnable.jclass); NullRunnable.jinit_0(this); this }

NullRunnable.jm_getInstance_0 <- function() {
        return(NullRunnable.jstatic_instance())
}



