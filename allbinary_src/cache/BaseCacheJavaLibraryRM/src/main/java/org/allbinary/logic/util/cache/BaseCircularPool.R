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
# package org.allbinary.logic.util.cache

BaseCircularPool.jclass <- JR.newClass("BaseCircularPool", function() JObject.jclass, function() list(),
    list(circularIndexUtil = NULL, OBJECT_ARRAY = NULL), FALSE)
BaseCircularPool.jclinitDone <- FALSE
BaseCircularPool.jclinit <- function() {
    if (!BaseCircularPool.jclinitDone) {
        BaseCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseCircularPool.jfields <- function(this) {
    this$circularIndexUtil <- CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL()
    this$OBJECT_ARRAY <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT_ARRAY")
    invisible(NULL)
}
BaseCircularPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseCircularPool.jfields(this)
    invisible(this)
}
BaseCircularPool.jnew_0 <- function() { this <- JR.newObject(BaseCircularPool.jclass); BaseCircularPool.jinit_0(this); this }

BaseCircularPool.jvm_getNextInstance_0 <- function(this) {
        anyType <- JR.aget(this$OBJECT_ARRAY, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        JR.send(this$circularIndexUtil, "jm_next_0")
        return(anyType)
}
JR.defineMethod(BaseCircularPool.jclass, "jm_getNextInstance_0", BaseCircularPool.jvm_getNextInstance_0)

BaseCircularPool.jvm_init_1 <- function(this, allBinaryObjectFactoryInterface) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", 0)
        size <- JR.send(this$circularIndexUtil, "jm_getSize_0")
        {
            index <- 0
            while (index < size) {
            JR.aset(this$OBJECT_ARRAY, index, JR.send(allBinaryObjectFactoryInterface, "jm_getInstance_0"))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BaseCircularPool.jclass, "jm_init_1", BaseCircularPool.jvm_init_1)

BaseCircularPool.jvm_getInstance_1 <- function(this, index) {
        return(JR.aget(this$OBJECT_ARRAY, index))
}
JR.defineMethod(BaseCircularPool.jclass, "jm_getInstance_1", BaseCircularPool.jvm_getInstance_1)



