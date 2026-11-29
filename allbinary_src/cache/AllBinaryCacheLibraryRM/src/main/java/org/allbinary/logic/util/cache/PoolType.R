# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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

PoolType.jclass <- JR.newClass("PoolType", function() JObject.jclass, function() list(),
    list(cacheType = NULL), FALSE)
PoolType.jclinitDone <- FALSE
PoolType.jclinit <- function() {
    if (!PoolType.jclinitDone) {
        PoolType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PoolType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PoolType.jinit_1 <- function(this, cacheType) {
    JObject.jinit_0(this)
    PoolType.jfields(this)
        this$cacheType <- cacheType
    invisible(this)
}
PoolType.jnew_1 <- function(jp1) { this <- JR.newObject(PoolType.jclass); PoolType.jinit_1(this, jp1); this }

PoolType.jvm_getCacheType_0 <- function(this) {
        return(this$cacheType)
}
JR.defineMethod(PoolType.jclass, "jm_getCacheType_0", PoolType.jvm_getCacheType_0)

PoolType.jvm_toString_0 <- function(this) {
        POOL_TYPE <- "PoolType: "
        return(JR.concat(JR.str(POOL_TYPE), JR.str(JR.toString(JR.send(this, "jm_getCacheType_0")))))
}
JR.defineMethod(PoolType.jclass, "jm_toString_0", PoolType.jvm_toString_0)



