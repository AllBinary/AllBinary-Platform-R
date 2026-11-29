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

BasicArrayListPool.jclass <- JR.newClass("BasicArrayListPool", function() AbstractArrayListPool.jclass, function() list(),
    list(), FALSE)
BasicArrayListPool.jclinitDone <- FALSE
BasicArrayListPool.jclinit <- function() {
    if (!BasicArrayListPool.jclinitDone) {
        BasicArrayListPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListPool.jfields <- function(this) {
    invisible(NULL)
}

BasicArrayListPool.jinit_1 <- function(this, cacheableInterfaceFactoryInterface) {
        AbstractArrayListPool.jinit_1(this, cacheableInterfaceFactoryInterface)
        BasicArrayListPool.jfields(this)
    invisible(this)
}
BasicArrayListPool.jnew_1 <- function(jp1) { this <- JR.newObject(BasicArrayListPool.jclass); BasicArrayListPool.jinit_1(this, jp1); this }

BasicArrayListPool.jvm_clear_0 <- function(this) {
        JR.send(this$buffers, "jm_clear_0")
}
JR.defineMethod(BasicArrayListPool.jclass, "jm_clear_0", BasicArrayListPool.jvm_clear_0)

BasicArrayListPool.jvm_remove_1 <- function(this, key) {
        size <- JR.send(this$buffers, "jm_size_0")
        if (size > 0) {
            return(JR.send(this$buffers, "jm_removeAt_1", JR.i32(size - 1)))
        } else {
            return(JR.send(this$cacheableInterfaceFactoryInterface, "jm_getInstance_1", key))
        }
}
JR.defineMethod(BasicArrayListPool.jclass, "jm_remove_1", BasicArrayListPool.jvm_remove_1)

BasicArrayListPool.jvm_addAll_1 <- function(this, usedList) {
        {
            index <- JR.send(usedList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            anyType <- JR.aget(JR.get(usedList, "objectArray"), index)
            JR.send(this, "jm_add_1", anyType)
            }
        }
        JR.send(usedList, "jm_clear_0")
}
JR.defineMethod(BasicArrayListPool.jclass, "jm_addAll_1", BasicArrayListPool.jvm_addAll_1)

BasicArrayListPool.jvm_releaseUsedBackToPool_1 <- function(this, usedList) {
        {
            index <- JR.send(usedList, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            list <- JR.aget(JR.get(usedList, "objectArray"), index)
            if (JR.send(list, "jm_size_0") == 0) {
                JR.send(usedList, "jm_removeAt_1", index)
                JR.send(this, "jm_add_1", list)
            }
            }
        }
}
JR.defineMethod(BasicArrayListPool.jclass, "jm_releaseUsedBackToPool_1", BasicArrayListPool.jvm_releaseUsedBackToPool_1)



