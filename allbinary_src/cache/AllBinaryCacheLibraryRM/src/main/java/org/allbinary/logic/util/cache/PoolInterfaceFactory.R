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

PoolInterfaceFactory.jclass <- JR.newClass("PoolInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PoolInterfaceFactory.jclinitDone <- FALSE
PoolInterfaceFactory.jclinit <- function() {
    if (!PoolInterfaceFactory.jclinitDone) {
        PoolInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PoolInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

PoolInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PoolInterfaceFactory.jfields(this)
    invisible(this)
}
PoolInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(PoolInterfaceFactory.jclass); PoolInterfaceFactory.jinit_0(this); this }

PoolInterfaceFactory.jm_getInstance_3 <- function(cacheableInterfaceFactoryInterface, poolType, cachePolicy) {
        JR.throw(Exception.jnew_1(JR.concat("No Such PoolType: ", JR.str(JR.toString(poolType)))))
}



