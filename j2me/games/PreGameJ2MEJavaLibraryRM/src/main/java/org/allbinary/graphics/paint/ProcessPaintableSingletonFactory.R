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

ProcessPaintableSingletonFactory.jclass <- JR.newClass("ProcessPaintableSingletonFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProcessPaintableSingletonFactory.jcell_SINGLETON <- NULL
ProcessPaintableSingletonFactory.jclinitDone <- FALSE
ProcessPaintableSingletonFactory.jclinit <- function() {
    if (!ProcessPaintableSingletonFactory.jclinitDone) {
        ProcessPaintableSingletonFactory.jclinitDone <<- TRUE
        ProcessPaintableSingletonFactory.jcell_SINGLETON <<- ProcessPaintable.jnew_0()
    }
    invisible(NULL)
}
ProcessPaintableSingletonFactory.jstatic_SINGLETON <- function() { ProcessPaintableSingletonFactory.jclinit(); ProcessPaintableSingletonFactory.jcell_SINGLETON }
ProcessPaintableSingletonFactory.jsetstatic_SINGLETON <- function(jvalue) { ProcessPaintableSingletonFactory.jclinit(); ProcessPaintableSingletonFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ProcessPaintableSingletonFactory.jfields <- function(this) {
    invisible(NULL)
}

ProcessPaintableSingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProcessPaintableSingletonFactory.jfields(this)
    invisible(this)
}
ProcessPaintableSingletonFactory.jnew_0 <- function() { this <- JR.newObject(ProcessPaintableSingletonFactory.jclass); ProcessPaintableSingletonFactory.jinit_0(this); this }

ProcessPaintableSingletonFactory.jm_getInstance_0 <- function() {
        return(ProcessPaintableSingletonFactory.jstatic_SINGLETON())
}



