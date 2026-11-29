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

BasicArrayListResetablePool.jclass <- JR.newClass("BasicArrayListResetablePool", function() AbstractArrayListPool.jclass, function() list(),
    list(), FALSE)
BasicArrayListResetablePool.jclinitDone <- FALSE
BasicArrayListResetablePool.jclinit <- function() {
    if (!BasicArrayListResetablePool.jclinitDone) {
        BasicArrayListResetablePool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListResetablePool.jfields <- function(this) {
    invisible(NULL)
}

BasicArrayListResetablePool.jinit_1 <- function(this, cacheableInterfaceFactoryInterface) {
        AbstractArrayListPool.jinit_1(this, cacheableInterfaceFactoryInterface)
        BasicArrayListResetablePool.jfields(this)
    invisible(this)
}
BasicArrayListResetablePool.jnew_1 <- function(jp1) { this <- JR.newObject(BasicArrayListResetablePool.jclass); BasicArrayListResetablePool.jinit_1(this, jp1); this }

BasicArrayListResetablePool.jvm_clear_0 <- function(this) {
}
JR.defineMethod(BasicArrayListResetablePool.jclass, "jm_clear_0", BasicArrayListResetablePool.jvm_clear_0)

BasicArrayListResetablePool.jvm_remove_1 <- function(this, key) {
        size <- JR.send(this$buffers, "jm_size_0")
        if (size > 0) {
            return(JR.send(this$buffers, "jm_removeAt_1", JR.i32(size - 1)))
        } else {
            return(JR.send(this$cacheableInterfaceFactoryInterface, "jm_getInstance_1", key))
        }
}
JR.defineMethod(BasicArrayListResetablePool.jclass, "jm_remove_1", BasicArrayListResetablePool.jvm_remove_1)



