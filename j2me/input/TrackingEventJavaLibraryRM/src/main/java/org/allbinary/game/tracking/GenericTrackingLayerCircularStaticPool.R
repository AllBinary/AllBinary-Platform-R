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

GenericTrackingLayerCircularStaticPool.jclass <- JR.newClass("GenericTrackingLayerCircularStaticPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
GenericTrackingLayerCircularStaticPool.jcell_SINGLETON <- NULL
GenericTrackingLayerCircularStaticPool.jclinitDone <- FALSE
GenericTrackingLayerCircularStaticPool.jclinit <- function() {
    if (!GenericTrackingLayerCircularStaticPool.jclinitDone) {
        GenericTrackingLayerCircularStaticPool.jclinitDone <<- TRUE
        GenericTrackingLayerCircularStaticPool.jcell_SINGLETON <<- GenericTrackingLayerCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON <- function() { GenericTrackingLayerCircularStaticPool.jclinit(); GenericTrackingLayerCircularStaticPool.jcell_SINGLETON }
GenericTrackingLayerCircularStaticPool.jsetstatic_SINGLETON <- function(jvalue) { GenericTrackingLayerCircularStaticPool.jclinit(); GenericTrackingLayerCircularStaticPool.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GenericTrackingLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}

GenericTrackingLayerCircularStaticPool.jinit_0 <- function(this) {
    AllBinaryLayerCircularPool.jinit_0(this)
    GenericTrackingLayerCircularStaticPool.jfields(this)
    invisible(this)
}
GenericTrackingLayerCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(GenericTrackingLayerCircularStaticPool.jclass); GenericTrackingLayerCircularStaticPool.jinit_0(this); this }

GenericTrackingLayerCircularStaticPool.jm_getInstance_0 <- function() {
        return(GenericTrackingLayerCircularStaticPool.jstatic_SINGLETON())
}



