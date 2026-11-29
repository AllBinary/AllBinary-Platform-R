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
# package org.allbinary.graphics.color

ColorCacheableFactory.jclass <- JR.newClass("ColorCacheableFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
ColorCacheableFactory.jclinitDone <- FALSE
ColorCacheableFactory.jclinit <- function() {
    if (!ColorCacheableFactory.jclinitDone) {
        ColorCacheableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorCacheableFactory.jfields <- function(this) {
    invisible(NULL)
}

ColorCacheableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorCacheableFactory.jfields(this)
    invisible(this)
}
ColorCacheableFactory.jnew_0 <- function() { this <- JR.newObject(ColorCacheableFactory.jclass); ColorCacheableFactory.jinit_0(this); this }

ColorCacheableFactory.jvm_getInstance_1 <- function(this, key) {
        return(ColorCacheable.jnew_1(key))
}
JR.defineMethod(ColorCacheableFactory.jclass, "jm_getInstance_1", ColorCacheableFactory.jvm_getInstance_1)



