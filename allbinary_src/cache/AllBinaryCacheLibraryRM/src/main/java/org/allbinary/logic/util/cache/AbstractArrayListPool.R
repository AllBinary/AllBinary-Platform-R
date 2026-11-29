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

AbstractArrayListPool.jclass <- JR.newClass("AbstractArrayListPool", function() JObject.jclass, function() list(PoolInterface.jclass),
    list(commonStrings = NULL, buffers = NULL, cacheableInterfaceFactoryInterface = NULL), FALSE)
AbstractArrayListPool.jclinitDone <- FALSE
AbstractArrayListPool.jclinit <- function() {
    if (!AbstractArrayListPool.jclinitDone) {
        AbstractArrayListPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbstractArrayListPool.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$buffers <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

AbstractArrayListPool.jinit_1 <- function(this, cacheableInterfaceFactoryInterface) {
    JObject.jinit_0(this)
    AbstractArrayListPool.jfields(this)
        this$cacheableInterfaceFactoryInterface <- cacheableInterfaceFactoryInterface
    invisible(this)
}
AbstractArrayListPool.jnew_1 <- function(jp1) { this <- JR.newObject(AbstractArrayListPool.jclass); AbstractArrayListPool.jinit_1(this, jp1); this }

AbstractArrayListPool.jvm_clear_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbstractArrayListPool.jclass, "jm_clear_0", AbstractArrayListPool.jvm_clear_0)

AbstractArrayListPool.jvm_remove_1 <- function(this, key) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AbstractArrayListPool.jclass, "jm_remove_1", AbstractArrayListPool.jvm_remove_1)

AbstractArrayListPool.jvm_add_1 <- function(this, cacheableInterface) {
        JR.send(this$buffers, "jm_add_1", cacheableInterface)
}
JR.defineMethod(AbstractArrayListPool.jclass, "jm_add_1", AbstractArrayListPool.jvm_add_1)

AbstractArrayListPool.jvm_addArray_1 <- function(this, cacheableInterfaces) {
        {
            index <- 0
            while (index < JR.alength(cacheableInterfaces)) {
            JR.send(this$buffers, "jm_add_1", JR.aget(cacheableInterfaces, index))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AbstractArrayListPool.jclass, "jm_addArray_1", AbstractArrayListPool.jvm_addArray_1)



