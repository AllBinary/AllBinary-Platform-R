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
# package org.allbinary.media.image.cache

BufferedImageCacheableFactory.jclass <- JR.newClass("BufferedImageCacheableFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
BufferedImageCacheableFactory.jclinitDone <- FALSE
BufferedImageCacheableFactory.jclinit <- function() {
    if (!BufferedImageCacheableFactory.jclinitDone) {
        BufferedImageCacheableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedImageCacheableFactory.jfields <- function(this) {
    invisible(NULL)
}

BufferedImageCacheableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedImageCacheableFactory.jfields(this)
    invisible(this)
}
BufferedImageCacheableFactory.jnew_0 <- function() { this <- JR.newObject(BufferedImageCacheableFactory.jclass); BufferedImageCacheableFactory.jinit_0(this); this }

BufferedImageCacheableFactory.jvm_getInstance_1 <- function(this, key) {
        return(BufferedImageCacheable.jnew_1(key))
}
JR.defineMethod(BufferedImageCacheableFactory.jclass, "jm_getInstance_1", BufferedImageCacheableFactory.jvm_getInstance_1)



