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

LayerInterfaceFactory.jclass <- JR.newClass("LayerInterfaceFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, list = NULL, HASHTABLE_LABEL = NULL), FALSE)
LayerInterfaceFactory.jcell_SINGLETON <- NULL
LayerInterfaceFactory.jclinitDone <- FALSE
LayerInterfaceFactory.jclinit <- function() {
    if (!LayerInterfaceFactory.jclinitDone) {
        LayerInterfaceFactory.jclinitDone <<- TRUE
        LayerInterfaceFactory.jcell_SINGLETON <<- LayerInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
LayerInterfaceFactory.jstatic_SINGLETON <- function() { LayerInterfaceFactory.jclinit(); LayerInterfaceFactory.jcell_SINGLETON }
LayerInterfaceFactory.jsetstatic_SINGLETON <- function(jvalue) { LayerInterfaceFactory.jclinit(); LayerInterfaceFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

LayerInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$list <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$HASHTABLE_LABEL <- "Hashtable: "
    invisible(NULL)
}
LayerInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerInterfaceFactory.jfields(this)
    invisible(this)
}
LayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(LayerInterfaceFactory.jclass); LayerInterfaceFactory.jinit_0(this); this }

LayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(LayerInterfaceFactory.jstatic_SINGLETON())
}

LayerInterfaceFactory.jvm_init_0 <- function(this) {
        this$list <- BasicArrayListD.jnew_0()
}
JR.defineMethod(LayerInterfaceFactory.jclass, "jm_init_0", LayerInterfaceFactory.jvm_init_0)

LayerInterfaceFactory.jvm_getNexInstance_4 <- function(this, hashtable, x, y, z) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$HASHTABLE_LABEL), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", hashtable))), this, JR.get(commonStrings, "GET_INSTANCE"))
        typeInteger <- JR.send(hashtable, "jm_get_1", Layer.jstatic_ID())
        layerInterfaceFactoryInterface <- JR.aget(JR.get(this$list, "objectArray"), JR.i32(JR.send(typeInteger, "jm_intValue_0") - 1))
        return(JR.send(layerInterfaceFactoryInterface, "jm_getNextInstance_4", hashtable, x, y, z))
}
JR.defineMethod(LayerInterfaceFactory.jclass, "jm_getNexInstance_4", LayerInterfaceFactory.jvm_getNexInstance_4)

LayerInterfaceFactory.jvm_add_1 <- function(this, layerInterfaceFactoryInterface) {
        JR.send(this$list, "jm_add_1", layerInterfaceFactoryInterface)
}
JR.defineMethod(LayerInterfaceFactory.jclass, "jm_add_1", LayerInterfaceFactory.jvm_add_1)



