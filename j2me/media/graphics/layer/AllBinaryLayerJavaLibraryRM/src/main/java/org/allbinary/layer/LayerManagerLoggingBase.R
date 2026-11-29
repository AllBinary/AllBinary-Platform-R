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

LayerManagerLoggingBase.jclass <- JR.newClass("LayerManagerLoggingBase", function() JObject.jclass, function() list(),
    list(), FALSE)
LayerManagerLoggingBase.jclinitDone <- FALSE
LayerManagerLoggingBase.jclinit <- function() {
    if (!LayerManagerLoggingBase.jclinitDone) {
        LayerManagerLoggingBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerManagerLoggingBase.jfields <- function(this) {
    invisible(NULL)
}
LayerManagerLoggingBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerManagerLoggingBase.jfields(this)
    invisible(this)
}
LayerManagerLoggingBase.jnew_0 <- function() { this <- JR.newObject(LayerManagerLoggingBase.jclass); LayerManagerLoggingBase.jinit_0(this); this }

LayerManagerLoggingBase.jvm_append_1 <- function(this, layerInterface) {
}
JR.defineMethod(LayerManagerLoggingBase.jclass, "jm_append_1", LayerManagerLoggingBase.jvm_append_1)

LayerManagerLoggingBase.jvm_appendAt_2 <- function(this, layerInterface, index) {
}
JR.defineMethod(LayerManagerLoggingBase.jclass, "jm_appendAt_2", LayerManagerLoggingBase.jvm_appendAt_2)

LayerManagerLoggingBase.jvm_remove_1 <- function(this, layerInterface) {
}
JR.defineMethod(LayerManagerLoggingBase.jclass, "jm_remove_1", LayerManagerLoggingBase.jvm_remove_1)

LayerManagerLoggingBase.jvm_removeResult_3 <- function(this, layerManager, layerInterface, result) {
}
JR.defineMethod(LayerManagerLoggingBase.jclass, "jm_removeResult_3", LayerManagerLoggingBase.jvm_removeResult_3)

LayerManagerLoggingBase.jvm_clear_0 <- function(this) {
}
JR.defineMethod(LayerManagerLoggingBase.jclass, "jm_clear_0", LayerManagerLoggingBase.jvm_clear_0)



