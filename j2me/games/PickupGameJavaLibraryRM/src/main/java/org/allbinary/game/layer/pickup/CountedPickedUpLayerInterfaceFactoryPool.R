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
# package org.allbinary.game.layer.pickup

CountedPickedUpLayerInterfaceFactoryPool.jclass <- JR.newClass("CountedPickedUpLayerInterfaceFactoryPool", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON <- NULL
CountedPickedUpLayerInterfaceFactoryPool.jclinitDone <- FALSE
CountedPickedUpLayerInterfaceFactoryPool.jclinit <- function() {
    if (!CountedPickedUpLayerInterfaceFactoryPool.jclinitDone) {
        CountedPickedUpLayerInterfaceFactoryPool.jclinitDone <<- TRUE
        CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON <<- CountedPickedUpLayerInterfaceFactoryPool.jnew_0()
    }
    invisible(NULL)
}
CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON <- function() { CountedPickedUpLayerInterfaceFactoryPool.jclinit(); CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON }
CountedPickedUpLayerInterfaceFactoryPool.jsetstatic_SINGLETON <- function(jvalue) { CountedPickedUpLayerInterfaceFactoryPool.jclinit(); CountedPickedUpLayerInterfaceFactoryPool.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

CountedPickedUpLayerInterfaceFactoryPool.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CountedPickedUpLayerInterfaceFactoryPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CountedPickedUpLayerInterfaceFactoryPool.jfields(this)
        this$list <- BasicArrayListD.jnew_0()
    invisible(this)
}
CountedPickedUpLayerInterfaceFactoryPool.jnew_0 <- function() { this <- JR.newObject(CountedPickedUpLayerInterfaceFactoryPool.jclass); CountedPickedUpLayerInterfaceFactoryPool.jinit_0(this); this }

CountedPickedUpLayerInterfaceFactoryPool.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(CountedPickedUpLayerInterfaceFactoryPool.jclass, "jm_getList_0", CountedPickedUpLayerInterfaceFactoryPool.jvm_getList_0)

CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0 <- function() {
        return(CountedPickedUpLayerInterfaceFactoryPool.jstatic_SINGLETON())
}

CountedPickedUpLayerInterfaceFactoryPool.jm_init_0 <- function() {
        CountedPickedUpLayerInterfaceFactoryPool.jsetstatic_SINGLETON(CountedPickedUpLayerInterfaceFactoryPool.jnew_0())
}



