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

BasicArrayListCacheable.jclass <- JR.newClass("BasicArrayListCacheable", function() BasicArrayListD.jclass, function() list(CacheableInterface.jclass),
    list(), FALSE)
BasicArrayListCacheable.jclinitDone <- FALSE
BasicArrayListCacheable.jclinit <- function() {
    if (!BasicArrayListCacheable.jclinitDone) {
        BasicArrayListCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicArrayListCacheable.jfields <- function(this) {
    invisible(NULL)
}
BasicArrayListCacheable.jinit_0 <- function(this) {
    BasicArrayListD.jinit_0(this)
    BasicArrayListCacheable.jfields(this)
    invisible(this)
}
BasicArrayListCacheable.jnew_0 <- function() { this <- JR.newObject(BasicArrayListCacheable.jclass); BasicArrayListCacheable.jinit_0(this); this }

BasicArrayListCacheable.jvm_getKey_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(BasicArrayListCacheable.jclass, "jm_getKey_0", BasicArrayListCacheable.jvm_getKey_0)



