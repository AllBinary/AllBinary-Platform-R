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
# package org.allbinary.game.layer.unit

UnitItemArrayFactory.jclass <- JR.newClass("UnitItemArrayFactory", function() JObject.jclass, function() list(ItemArraySingletonFactoryInterface.jclass),
    list(commonSeps = NULL, basicColor = NULL, resources = NULL), FALSE)
UnitItemArrayFactory.jcell_ITEMS <- NULL
UnitItemArrayFactory.jclinitDone <- FALSE
UnitItemArrayFactory.jclinit <- function() {
    if (!UnitItemArrayFactory.jclinitDone) {
        UnitItemArrayFactory.jclinitDone <<- TRUE
        UnitItemArrayFactory.jcell_ITEMS <<- JR.get(CustomItemUtil.jm_getInstance_0(), "CUSTOM_ITEM_ARRAY")
    }
    invisible(NULL)
}
UnitItemArrayFactory.jstatic_ITEMS <- function() { UnitItemArrayFactory.jclinit(); UnitItemArrayFactory.jcell_ITEMS }
UnitItemArrayFactory.jsetstatic_ITEMS <- function(jvalue) { UnitItemArrayFactory.jclinit(); UnitItemArrayFactory.jcell_ITEMS <<- jvalue; invisible(jvalue) }

UnitItemArrayFactory.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    invisible(NULL)
}

UnitItemArrayFactory.jinit_1 <- function(this, resources) {
    JObject.jinit_0(this)
    UnitItemArrayFactory.jfields(this)
        this$resources <- resources
    invisible(this)
}
UnitItemArrayFactory.jnew_1 <- function(jp1) { this <- JR.newObject(UnitItemArrayFactory.jclass); UnitItemArrayFactory.jinit_1(this, jp1); this }

UnitItemArrayFactory.jvm_createFlagItem_2 <- function(this, flagResources, layerInterfaceFactoryInterface) {
        name <- JR.get(flagResources, "NAME")
        index <- JR.indexOf(name, JR.get(this$commonSeps, "SPACE"))
        if (index >= 0) {
            name <- JR.substring(name, index)
        }
        return(JR.send(this, "jm_createNamedFlagItem_3", flagResources, name, layerInterfaceFactoryInterface))
}
JR.defineMethod(UnitItemArrayFactory.jclass, "jm_createFlagItem_2", UnitItemArrayFactory.jvm_createFlagItem_2)

UnitItemArrayFactory.jvm_createNamedFlagItem_3 <- function(this, flagResources, name, layerInterfaceFactoryInterface) {
        IMAGE_CACHE <- GameFeatureImageCacheFactory.jm_getInstance_0()
        image <- JR.send(IMAGE_CACHE, "jm_getWithKey_1", JR.get(flagResources, "RESOURCE_ICON"))
        item <- LayerInterfaceFactoryImageItem.jnew_7(name, image, LcduiImageItem.jstatic_LAYOUT_DEFAULT(), JR.get(flagResources, "NAME"), this$basicColor, JR.arrayOf(list(), RTSLayerTextAnimation.jnew_2(JR.get(RTSGameStrings.jm_getInstance_0(), "DRAGGABLE"), image)), layerInterfaceFactoryInterface)
        return(item)
}
JR.defineMethod(UnitItemArrayFactory.jclass, "jm_createNamedFlagItem_3", UnitItemArrayFactory.jvm_createNamedFlagItem_3)

UnitItemArrayFactory.jvm_getItems_0 <- function(this) {
        return(UnitItemArrayFactory.jstatic_ITEMS())
}
JR.defineMethod(UnitItemArrayFactory.jclass, "jm_getItems_0", UnitItemArrayFactory.jvm_getItems_0)

UnitItemArrayFactory.jvm_getResources_0 <- function(this) {
        return(this$resources)
}
JR.defineMethod(UnitItemArrayFactory.jclass, "jm_getResources_0", UnitItemArrayFactory.jvm_getResources_0)

UnitItemArrayFactory.jvm_indexOf_1 <- function(this, basicGameResources) {
        {
            index <- JR.i32(JR.alength(this$resources) - 1)
            while (index >= 0) {
            if (JR.same(JR.aget(this$resources, index), basicGameResources)) {
                return(index)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(UnitItemArrayFactory.jclass, "jm_indexOf_1", UnitItemArrayFactory.jvm_indexOf_1)



