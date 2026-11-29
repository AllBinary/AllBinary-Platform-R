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

IndexedBasicArrayListCache.jclass <- JR.newClass("IndexedBasicArrayListCache", function() BaseBasicArrayListCache.jclass, function() list(CacheInterface.jclass),
    list(commonStrings = NULL, size = 0, index = 0), FALSE)
IndexedBasicArrayListCache.jclinitDone <- FALSE
IndexedBasicArrayListCache.jclinit <- function() {
    if (!IndexedBasicArrayListCache.jclinitDone) {
        IndexedBasicArrayListCache.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndexedBasicArrayListCache.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$size <- 0
    this$index <- 0
    invisible(NULL)
}

IndexedBasicArrayListCache.jinit_0 <- function(this) {
    BaseBasicArrayListCache.jinit_0(this)
    IndexedBasicArrayListCache.jfields(this)
    invisible(this)
}
IndexedBasicArrayListCache.jnew_0 <- function() { this <- JR.newObject(IndexedBasicArrayListCache.jclass); IndexedBasicArrayListCache.jinit_0(this); this }

IndexedBasicArrayListCache.jm_createCache_1 <- function(size) {
        indexedBasicArrayListCache <- IndexedBasicArrayListCache.jnew_0()
        JR.send(indexedBasicArrayListCache, "jm_init_1", size)
        return(indexedBasicArrayListCache)
}

IndexedBasicArrayListCache.jvm_init_1 <- function(this, size) {
        if (this$size < size) {
            JR.send(this$list, "jm_ensureCapacity_1", size)
            {
                index <- JR.i32(size - 1)
                while (index >= this$size) {
                JR.send(this, "jm_addDefault_0")
                    index <- JR.i32(index - 1)
                }
            }
            this$size <- size
        }
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_init_1", IndexedBasicArrayListCache.jvm_init_1)

IndexedBasicArrayListCache.jvm_getAt_1 <- function(this, index) {
        return(JR.aget(JR.get(this$list, "objectArray"), index))
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_getAt_1", IndexedBasicArrayListCache.jvm_getAt_1)

IndexedBasicArrayListCache.jvm_addDefault_0 <- function(this) {
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_addDefault_0", IndexedBasicArrayListCache.jvm_addDefault_0)

IndexedBasicArrayListCache.jvm_addObject_1 <- function(this, anyType) {
        JR.send(this$list, "jm_add_1", anyType)
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_addObject_1", IndexedBasicArrayListCache.jvm_addObject_1)

IndexedBasicArrayListCache.jvm_add_1 <- function(this, cacheableInterface) {
        JR.send(this$list, "jm_add_1", cacheableInterface)
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_add_1", IndexedBasicArrayListCache.jvm_add_1)

IndexedBasicArrayListCache.jvm_addArray_1 <- function(this, cacheableInterfaces) {
        JR.throw(Exception.jnew_1("No Imple"))
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_addArray_1", IndexedBasicArrayListCache.jvm_addArray_1)

IndexedBasicArrayListCache.jvm_clear_0 <- function(this) {
        this$index <- 0
}
JR.defineMethod(IndexedBasicArrayListCache.jclass, "jm_clear_0", IndexedBasicArrayListCache.jvm_clear_0)



