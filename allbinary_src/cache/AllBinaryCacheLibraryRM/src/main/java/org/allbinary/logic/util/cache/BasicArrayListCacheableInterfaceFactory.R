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

BasicArrayListCacheableInterfaceFactory.jclass <- JR.newClass("BasicArrayListCacheableInterfaceFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
BasicArrayListCacheableInterfaceFactory.jclinitDone <- FALSE
BasicArrayListCacheableInterfaceFactory.jclinit <- function() {
    if (!BasicArrayListCacheableInterfaceFactory.jclinitDone) {
        BasicArrayListCacheableInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListCacheableInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicArrayListCacheableInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicArrayListCacheableInterfaceFactory.jfields(this)
    invisible(this)
}
BasicArrayListCacheableInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(BasicArrayListCacheableInterfaceFactory.jclass); BasicArrayListCacheableInterfaceFactory.jinit_0(this); this }

BasicArrayListCacheableInterfaceFactory.jvm_getInstance_1 <- function(this, key) {
        return(BasicArrayListCacheable.jnew_0())
}
JR.defineMethod(BasicArrayListCacheableInterfaceFactory.jclass, "jm_getInstance_1", BasicArrayListCacheableInterfaceFactory.jvm_getInstance_1)



