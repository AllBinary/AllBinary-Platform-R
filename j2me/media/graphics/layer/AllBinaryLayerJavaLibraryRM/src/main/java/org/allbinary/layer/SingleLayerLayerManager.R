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
# package org.allbinary.layer

SingleLayerLayerManager.jclass <- JR.newClass("SingleLayerLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
SingleLayerLayerManager.jclinitDone <- FALSE
SingleLayerLayerManager.jclinit <- function() {
    if (!SingleLayerLayerManager.jclinitDone) {
        SingleLayerLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingleLayerLayerManager.jfields <- function(this) {
    invisible(NULL)
}

SingleLayerLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        SingleLayerLayerManager.jfields(this)
    invisible(this)
}
SingleLayerLayerManager.jnew_0 <- function() { this <- JR.newObject(SingleLayerLayerManager.jclass); SingleLayerLayerManager.jinit_0(this); this }



