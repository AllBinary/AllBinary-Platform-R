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
# package org.allbinary.game.layer.drop

DropLayerFactory.jclass <- JR.newClass("DropLayerFactory", function() JObject.jclass, function() list(),
    list(list = NULL, basicArrayListUtil = NULL), FALSE)
DropLayerFactory.jcell_DROP_LAYER_FACTORY <- NULL
DropLayerFactory.jclinitDone <- FALSE
DropLayerFactory.jclinit <- function() {
    if (!DropLayerFactory.jclinitDone) {
        DropLayerFactory.jclinitDone <<- TRUE
        DropLayerFactory.jcell_DROP_LAYER_FACTORY <<- DropLayerFactory.jnew_0()
    }
    invisible(NULL)
}
DropLayerFactory.jstatic_DROP_LAYER_FACTORY <- function() { DropLayerFactory.jclinit(); DropLayerFactory.jcell_DROP_LAYER_FACTORY }
DropLayerFactory.jsetstatic_DROP_LAYER_FACTORY <- function(jvalue) { DropLayerFactory.jclinit(); DropLayerFactory.jcell_DROP_LAYER_FACTORY <<- jvalue; invisible(jvalue) }

DropLayerFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

DropLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DropLayerFactory.jfields(this)
    invisible(this)
}
DropLayerFactory.jnew_0 <- function() { this <- JR.newObject(DropLayerFactory.jclass); DropLayerFactory.jinit_0(this); this }

DropLayerFactory.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(DropLayerFactory.jclass, "jm_clear_0", DropLayerFactory.jvm_clear_0)

DropLayerFactory.jm_getInstance_0 <- function() {
        return(DropLayerFactory.jstatic_DROP_LAYER_FACTORY())
}

DropLayerFactory.jvm_getSize_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(DropLayerFactory.jclass, "jm_getSize_0", DropLayerFactory.jvm_getSize_0)

DropLayerFactory.jvm_getRandomInstance_0 <- function(this) {
        return(JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$list))
}
JR.defineMethod(DropLayerFactory.jclass, "jm_getRandomInstance_0", DropLayerFactory.jvm_getRandomInstance_0)

DropLayerFactory.jvm_add_1 <- function(this, layerInterfaceFactoryInterface) {
        JR.send(this$list, "jm_add_1", layerInterfaceFactoryInterface)
}
JR.defineMethod(DropLayerFactory.jclass, "jm_add_1", DropLayerFactory.jvm_add_1)

DropLayerFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(DropLayerFactory.jclass, "jm_getList_0", DropLayerFactory.jvm_getList_0)



