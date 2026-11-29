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
# package org.allbinary.time

RendererInitializedStupidTimerFactory.jclass <- JR.newClass("RendererInitializedStupidTimerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RendererInitializedStupidTimerFactory.jcell_instance <- NULL
RendererInitializedStupidTimerFactory.jclinitDone <- FALSE
RendererInitializedStupidTimerFactory.jclinit <- function() {
    if (!RendererInitializedStupidTimerFactory.jclinitDone) {
        RendererInitializedStupidTimerFactory.jclinitDone <<- TRUE
        RendererInitializedStupidTimerFactory.jcell_instance <<- StupidTimer.jnew_0()
    }
    invisible(NULL)
}
RendererInitializedStupidTimerFactory.jstatic_instance <- function() { RendererInitializedStupidTimerFactory.jclinit(); RendererInitializedStupidTimerFactory.jcell_instance }
RendererInitializedStupidTimerFactory.jsetstatic_instance <- function(jvalue) { RendererInitializedStupidTimerFactory.jclinit(); RendererInitializedStupidTimerFactory.jcell_instance <<- jvalue; invisible(jvalue) }

RendererInitializedStupidTimerFactory.jfields <- function(this) {
    invisible(NULL)
}
RendererInitializedStupidTimerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RendererInitializedStupidTimerFactory.jfields(this)
    invisible(this)
}
RendererInitializedStupidTimerFactory.jnew_0 <- function() { this <- JR.newObject(RendererInitializedStupidTimerFactory.jclass); RendererInitializedStupidTimerFactory.jinit_0(this); this }

RendererInitializedStupidTimerFactory.jm_getInstance_0 <- function() {
        return(RendererInitializedStupidTimerFactory.jstatic_instance())
}



