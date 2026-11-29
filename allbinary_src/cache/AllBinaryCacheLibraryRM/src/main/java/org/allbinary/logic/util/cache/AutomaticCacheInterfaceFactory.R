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

AutomaticCacheInterfaceFactory.jclass <- JR.newClass("AutomaticCacheInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AutomaticCacheInterfaceFactory.jclinitDone <- FALSE
AutomaticCacheInterfaceFactory.jclinit <- function() {
    if (!AutomaticCacheInterfaceFactory.jclinitDone) {
        AutomaticCacheInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AutomaticCacheInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

AutomaticCacheInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AutomaticCacheInterfaceFactory.jfields(this)
    invisible(this)
}
AutomaticCacheInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(AutomaticCacheInterfaceFactory.jclass); AutomaticCacheInterfaceFactory.jinit_0(this); this }

AutomaticCacheInterfaceFactory.jm_getInstance_3 <- function(cacheableInterfaceFactoryInterface, cacheType, cachePolicy) {
        JR.throw(Exception.jnew_1(JR.concat("No such ", JR.str(JR.toString(cacheType)))))
}



