# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

FakeLayerManager.jclass <- JR.newClass("FakeLayerManager", function() AllBinaryGameLayerManager.jclass, function() list(GeographicMapCompositeInterface.jclass),
    list(geographicMapInterfaceArray = NULL, cachedGeographicMapCellTypes = NULL), FALSE)
FakeLayerManager.jclinitDone <- FALSE
FakeLayerManager.jclinit <- function() {
    if (!FakeLayerManager.jclinitDone) {
        FakeLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FakeLayerManager.jfields <- function(this) {
    this$geographicMapInterfaceArray <- BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY()
    this$cachedGeographicMapCellTypes <- GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY()
    invisible(NULL)
}

FakeLayerManager.jinit_1 <- function(this, gameInfo) {
        AllBinaryGameLayerManager.jinit_3(this, JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK"), JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), gameInfo)
        FakeLayerManager.jfields(this)
    invisible(this)
}
FakeLayerManager.jnew_1 <- function(jp1) { this <- JR.newObject(FakeLayerManager.jclass); FakeLayerManager.jinit_1(this, jp1); this }

FakeLayerManager.jvm_getGeographicMapInterface_0 <- function(this) {
        return(this$geographicMapInterfaceArray)
}
JR.defineMethod(FakeLayerManager.jclass, "jm_getGeographicMapInterface_0", FakeLayerManager.jvm_getGeographicMapInterface_0)

FakeLayerManager.jvm_setGeographicMapInterface_1 <- function(this, geographicMapInterfaceArray) {
        this$geographicMapInterfaceArray <- geographicMapInterfaceArray
        this$cachedGeographicMapCellTypes <- JR.newArray(NULL, JR.alength(this$geographicMapInterfaceArray))
}
JR.defineMethod(FakeLayerManager.jclass, "jm_setGeographicMapInterface_1", FakeLayerManager.jvm_setGeographicMapInterface_1)

FakeLayerManager.jvm_geographicMapCellTypeArray_0 <- function(this) {
        return(this$cachedGeographicMapCellTypes)
}
JR.defineMethod(FakeLayerManager.jclass, "jm_geographicMapCellTypeArray_0", FakeLayerManager.jvm_geographicMapCellTypeArray_0)



