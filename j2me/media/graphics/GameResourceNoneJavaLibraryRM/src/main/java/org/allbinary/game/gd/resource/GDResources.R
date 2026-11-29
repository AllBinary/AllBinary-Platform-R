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
# package org.allbinary.game.gd.resource

GDResources.jclass <- JR.newClass("GDResources", function() JObject.jclass, function() list(),
    list(resourceStringArray = NULL, currentLayoutRequiredTotal = 0), FALSE)
GDResources.jcell_instance <- NULL
GDResources.jclinitDone <- FALSE
GDResources.jclinit <- function() {
    if (!GDResources.jclinitDone) {
        GDResources.jclinitDone <<- TRUE
        GDResources.jcell_instance <<- GDResources.jnew_0()
    }
    invisible(NULL)
}
GDResources.jstatic_instance <- function() { GDResources.jclinit(); GDResources.jcell_instance }
GDResources.jsetstatic_instance <- function(jvalue) { GDResources.jclinit(); GDResources.jcell_instance <<- jvalue; invisible(jvalue) }

GDResources.jfields <- function(this) {
    this$resourceStringArray <- JR.arrayOf(list())
    invisible(NULL)
    invisible(NULL)
}
GDResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GDResources.jfields(this)
    invisible(this)
}
GDResources.jnew_0 <- function() { this <- JR.newObject(GDResources.jclass); GDResources.jinit_0(this); this }

GDResources.jm_getInstance_0 <- function() {
        return(GDResources.jstatic_instance())
}



