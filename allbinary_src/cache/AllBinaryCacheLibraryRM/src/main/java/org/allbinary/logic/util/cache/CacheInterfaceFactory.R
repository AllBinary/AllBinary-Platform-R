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

CacheInterfaceFactory.jclass <- JR.newClass("CacheInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CacheInterfaceFactory.jclinitDone <- FALSE
CacheInterfaceFactory.jclinit <- function() {
    if (!CacheInterfaceFactory.jclinitDone) {
        CacheInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CacheInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

CacheInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CacheInterfaceFactory.jfields(this)
    invisible(this)
}
CacheInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(CacheInterfaceFactory.jclass); CacheInterfaceFactory.jinit_0(this); this }

CacheInterfaceFactory.jm_getInstance_2 <- function(cacheType, cachePolicy) {
        JR.throw(Exception.jnew_1(JR.concat("No such ", JR.str(JR.toString(cacheType)))))
}



