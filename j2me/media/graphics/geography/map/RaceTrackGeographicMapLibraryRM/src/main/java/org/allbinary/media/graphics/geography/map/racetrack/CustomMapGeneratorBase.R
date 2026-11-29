# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.racetrack

CustomMapGeneratorBase.jclass <- JR.newClass("CustomMapGeneratorBase", function() JObject.jclass, function() list(),
    list(), FALSE)
CustomMapGeneratorBase.jclinitDone <- FALSE
CustomMapGeneratorBase.jclinit <- function() {
    if (!CustomMapGeneratorBase.jclinitDone) {
        CustomMapGeneratorBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomMapGeneratorBase.jfields <- function(this) {
    invisible(NULL)
}
CustomMapGeneratorBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomMapGeneratorBase.jfields(this)
    invisible(this)
}
CustomMapGeneratorBase.jnew_0 <- function() { this <- JR.newObject(CustomMapGeneratorBase.jclass); CustomMapGeneratorBase.jinit_0(this); this }

CustomMapGeneratorBase.jvm_copyMapIntoCustomMap_0 <- function(this) {
}
JR.defineMethod(CustomMapGeneratorBase.jclass, "jm_copyMapIntoCustomMap_0", CustomMapGeneratorBase.jvm_copyMapIntoCustomMap_0)

CustomMapGeneratorBase.jvm_getCustomMapArray_0 <- function(this) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY"))
}
JR.defineMethod(CustomMapGeneratorBase.jclass, "jm_getCustomMapArray_0", CustomMapGeneratorBase.jvm_getCustomMapArray_0)

CustomMapGeneratorBase.jvm_getCustomType_3 <- function(this, column, row, currentType) {
        return(JR.i32(-1))
}
JR.defineMethod(CustomMapGeneratorBase.jclass, "jm_getCustomType_3", CustomMapGeneratorBase.jvm_getCustomType_3)



