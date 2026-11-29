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
# package org.allbinary.logic.util.event

AllBinaryEventCircularPool.jclass <- JR.newClass("AllBinaryEventCircularPool", function() BaseCircularPool.jclass, function() list(),
    list(), FALSE)
AllBinaryEventCircularPool.jclinitDone <- FALSE
AllBinaryEventCircularPool.jclinit <- function() {
    if (!AllBinaryEventCircularPool.jclinitDone) {
        AllBinaryEventCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryEventCircularPool.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryEventCircularPool.jinit_1 <- function(this, max) {
    BaseCircularPool.jinit_0(this)
    AllBinaryEventCircularPool.jfields(this)
        this$OBJECT_ARRAY <- JR.newArray(NULL, max)
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(max)
    invisible(this)
}
AllBinaryEventCircularPool.jnew_1 <- function(jp1) { this <- JR.newObject(AllBinaryEventCircularPool.jclass); AllBinaryEventCircularPool.jinit_1(this, jp1); this }

AllBinaryEventCircularPool.jvm_initAllBinaryEventCircularPool_1 <- function(this, allBinaryEventObjectFactoryInterface) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", 0)
        size <- JR.send(this$circularIndexUtil, "jm_getSize_0")
        {
            index <- 0
            while (index < size) {
            JR.aset(this$OBJECT_ARRAY, index, JR.send(allBinaryEventObjectFactoryInterface, "jm_getInstance_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllBinaryEventCircularPool.jclass, "jm_initAllBinaryEventCircularPool_1", AllBinaryEventCircularPool.jvm_initAllBinaryEventCircularPool_1)



