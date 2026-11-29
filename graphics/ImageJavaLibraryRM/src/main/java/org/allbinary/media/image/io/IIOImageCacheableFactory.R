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
# package org.allbinary.media.image.io

IIOImageCacheableFactory.jclass <- JR.newClass("IIOImageCacheableFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
IIOImageCacheableFactory.jclinitDone <- FALSE
IIOImageCacheableFactory.jclinit <- function() {
    if (!IIOImageCacheableFactory.jclinitDone) {
        IIOImageCacheableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IIOImageCacheableFactory.jfields <- function(this) {
    invisible(NULL)
}

IIOImageCacheableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    IIOImageCacheableFactory.jfields(this)
    invisible(this)
}
IIOImageCacheableFactory.jnew_0 <- function() { this <- JR.newObject(IIOImageCacheableFactory.jclass); IIOImageCacheableFactory.jinit_0(this); this }

IIOImageCacheableFactory.jvm_getInstance_1 <- function(this, key) {
        return(IIOImageCacheable.jnew_1(key))
}
JR.defineMethod(IIOImageCacheableFactory.jclass, "jm_getInstance_1", IIOImageCacheableFactory.jvm_getInstance_1)



