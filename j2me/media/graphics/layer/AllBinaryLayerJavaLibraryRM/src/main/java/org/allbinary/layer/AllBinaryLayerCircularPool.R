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

AllBinaryLayerCircularPool.jclass <- JR.newClass("AllBinaryLayerCircularPool", function() BaseCircularPool.jclass, function() list(),
    list(), FALSE)
AllBinaryLayerCircularPool.jclinitDone <- FALSE
AllBinaryLayerCircularPool.jclinit <- function() {
    if (!AllBinaryLayerCircularPool.jclinitDone) {
        AllBinaryLayerCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryLayerCircularPool.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryLayerCircularPool.jinit_0 <- function(this) {
    BaseCircularPool.jinit_0(this)
    AllBinaryLayerCircularPool.jfields(this)
    invisible(this)
}
AllBinaryLayerCircularPool.jnew_0 <- function() { this <- JR.newObject(AllBinaryLayerCircularPool.jclass); AllBinaryLayerCircularPool.jinit_0(this); this }

AllBinaryLayerCircularPool.jvm_initAllBinaryLayerCircularPool_2 <- function(this, allbinaryLayerFactoryInterface, total) {
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(total)
        this$OBJECT_ARRAY <- JR.newArray(NULL, total)
        {
            localIndex <- 0
            while (localIndex < total) {
            JR.aset(this$OBJECT_ARRAY, localIndex, JR.send(allbinaryLayerFactoryInterface, "jm_getInstance_0"))
                localIndex <- JR.i32(localIndex + 1)
            }
        }
}
JR.defineMethod(AllBinaryLayerCircularPool.jclass, "jm_initAllBinaryLayerCircularPool_2", AllBinaryLayerCircularPool.jvm_initAllBinaryLayerCircularPool_2)



