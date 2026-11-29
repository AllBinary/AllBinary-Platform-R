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

NoCacheableFactory.jclass <- JR.newClass("NoCacheableFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
NoCacheableFactory.jclinitDone <- FALSE
NoCacheableFactory.jclinit <- function() {
    if (!NoCacheableFactory.jclinitDone) {
        NoCacheableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoCacheableFactory.jfields <- function(this) {
    invisible(NULL)
}

NoCacheableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoCacheableFactory.jfields(this)
    invisible(this)
}
NoCacheableFactory.jnew_0 <- function() { this <- JR.newObject(NoCacheableFactory.jclass); NoCacheableFactory.jinit_0(this); this }

NoCacheableFactory.jvm_getInstance_1 <- function(this, key) {
        JR.throw(Exception.jnew_1("This Factory Does Not"))
}
JR.defineMethod(NoCacheableFactory.jclass, "jm_getInstance_1", NoCacheableFactory.jvm_getInstance_1)



