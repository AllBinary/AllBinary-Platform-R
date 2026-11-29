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

CachePolicy.jclass <- JR.newClass("CachePolicy", function() JObject.jclass, function() list(),
    list(name = NULL, maxTime = 0, maxSize = 0), FALSE)
CachePolicy.jclinitDone <- FALSE
CachePolicy.jclinit <- function() {
    if (!CachePolicy.jclinitDone) {
        CachePolicy.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CachePolicy.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CachePolicy.jinit_3 <- function(this, name, maxTime, maxSize) {
    JObject.jinit_0(this)
    CachePolicy.jfields(this)
        this$name <- name
        JR.send(this, "jm_setMaxTime_1", maxTime)
        JR.send(this, "jm_setMaxSize_1", maxSize)
    invisible(this)
}
CachePolicy.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CachePolicy.jclass); CachePolicy.jinit_3(this, jp1, jp2, jp3); this }

CachePolicy.jvm_getMaxTime_0 <- function(this) {
        return(this$maxTime)
}
JR.defineMethod(CachePolicy.jclass, "jm_getMaxTime_0", CachePolicy.jvm_getMaxTime_0)

CachePolicy.jvm_setMaxTime_1 <- function(this, maxTime) {
        this$maxTime <- maxTime
}
JR.defineMethod(CachePolicy.jclass, "jm_setMaxTime_1", CachePolicy.jvm_setMaxTime_1)

CachePolicy.jvm_getMaxSize_0 <- function(this) {
        return(this$maxSize)
}
JR.defineMethod(CachePolicy.jclass, "jm_getMaxSize_0", CachePolicy.jvm_getMaxSize_0)

CachePolicy.jvm_setMaxSize_1 <- function(this, maxSize) {
        this$maxSize <- maxSize
}
JR.defineMethod(CachePolicy.jclass, "jm_setMaxSize_1", CachePolicy.jvm_setMaxSize_1)

CachePolicy.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(CachePolicy.jclass, "jm_getName_0", CachePolicy.jvm_getName_0)



