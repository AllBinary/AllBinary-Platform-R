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

GDLazyResources.jclass <- JR.newClass("GDLazyResources", function() JObject.jclass, function() list(),
    list(imageResourceWidthArray = NULL, imageResourceHeightArray = NULL, requiredResourcesBeforeLoadingArray = NULL), FALSE)
GDLazyResources.jcell_instance <- NULL
GDLazyResources.jclinitDone <- FALSE
GDLazyResources.jclinit <- function() {
    if (!GDLazyResources.jclinitDone) {
        GDLazyResources.jclinitDone <<- TRUE
        GDLazyResources.jcell_instance <<- GDLazyResources.jnew_0()
    }
    invisible(NULL)
}
GDLazyResources.jstatic_instance <- function() { GDLazyResources.jclinit(); GDLazyResources.jcell_instance }
GDLazyResources.jsetstatic_instance <- function(jvalue) { GDLazyResources.jclinit(); GDLazyResources.jcell_instance <<- jvalue; invisible(jvalue) }

GDLazyResources.jfields <- function(this) {
    this$imageResourceWidthArray <- JR.arrayOf(numeric(0))
    this$imageResourceHeightArray <- JR.arrayOf(numeric(0))
    this$requiredResourcesBeforeLoadingArray <- JR.arrayOf(list())
    invisible(NULL)
}
GDLazyResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GDLazyResources.jfields(this)
    invisible(this)
}
GDLazyResources.jnew_0 <- function() { this <- JR.newObject(GDLazyResources.jclass); GDLazyResources.jinit_0(this); this }

GDLazyResources.jm_getInstance_0 <- function() {
        return(GDLazyResources.jstatic_instance())
}



