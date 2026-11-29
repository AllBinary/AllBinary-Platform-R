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

LayerManagerNoDebug.jclass <- JR.newClass("LayerManagerNoDebug", function() LayerManagerLoggingBase.jclass, function() list(),
    list(), FALSE)
LayerManagerNoDebug.jcell_instance <- NULL
LayerManagerNoDebug.jclinitDone <- FALSE
LayerManagerNoDebug.jclinit <- function() {
    if (!LayerManagerNoDebug.jclinitDone) {
        LayerManagerNoDebug.jclinitDone <<- TRUE
        LayerManagerNoDebug.jcell_instance <<- LayerManagerNoDebug.jnew_0()
    }
    invisible(NULL)
}
LayerManagerNoDebug.jstatic_instance <- function() { LayerManagerNoDebug.jclinit(); LayerManagerNoDebug.jcell_instance }
LayerManagerNoDebug.jsetstatic_instance <- function(jvalue) { LayerManagerNoDebug.jclinit(); LayerManagerNoDebug.jcell_instance <<- jvalue; invisible(jvalue) }

LayerManagerNoDebug.jfields <- function(this) {
    invisible(NULL)
}
LayerManagerNoDebug.jinit_0 <- function(this) {
    LayerManagerLoggingBase.jinit_0(this)
    LayerManagerNoDebug.jfields(this)
    invisible(this)
}
LayerManagerNoDebug.jnew_0 <- function() { this <- JR.newObject(LayerManagerNoDebug.jclass); LayerManagerNoDebug.jinit_0(this); this }

LayerManagerNoDebug.jm_getInstance_0 <- function() {
        return(LayerManagerNoDebug.jstatic_instance())
}



