# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

GeologicalResourceInfoHudPaintableSingleton.jclass <- JR.newClass("GeologicalResourceInfoHudPaintableSingleton", function() JObject.jclass, function() list(),
    list(), FALSE)
GeologicalResourceInfoHudPaintableSingleton.jcell_instance <- NULL
GeologicalResourceInfoHudPaintableSingleton.jclinitDone <- FALSE
GeologicalResourceInfoHudPaintableSingleton.jclinit <- function() {
    if (!GeologicalResourceInfoHudPaintableSingleton.jclinitDone) {
        GeologicalResourceInfoHudPaintableSingleton.jclinitDone <<- TRUE
        GeologicalResourceInfoHudPaintableSingleton.jcell_instance <<- GeologicalResourceInfoHudPaintable.jnew_0()
    }
    invisible(NULL)
}
GeologicalResourceInfoHudPaintableSingleton.jstatic_instance <- function() { GeologicalResourceInfoHudPaintableSingleton.jclinit(); GeologicalResourceInfoHudPaintableSingleton.jcell_instance }
GeologicalResourceInfoHudPaintableSingleton.jsetstatic_instance <- function(jvalue) { GeologicalResourceInfoHudPaintableSingleton.jclinit(); GeologicalResourceInfoHudPaintableSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

GeologicalResourceInfoHudPaintableSingleton.jfields <- function(this) {
    invisible(NULL)
}
GeologicalResourceInfoHudPaintableSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeologicalResourceInfoHudPaintableSingleton.jfields(this)
    invisible(this)
}
GeologicalResourceInfoHudPaintableSingleton.jnew_0 <- function() { this <- JR.newObject(GeologicalResourceInfoHudPaintableSingleton.jclass); GeologicalResourceInfoHudPaintableSingleton.jinit_0(this); this }

GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0 <- function() {
        return(GeologicalResourceInfoHudPaintableSingleton.jstatic_instance())
}



