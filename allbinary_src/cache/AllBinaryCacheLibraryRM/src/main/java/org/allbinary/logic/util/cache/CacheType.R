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

CacheType.jclass <- JR.newClass("CacheType", function() JObject.jclass, function() list(),
    list(vendor = NULL, type = NULL), FALSE)
CacheType.jclinitDone <- FALSE
CacheType.jclinit <- function() {
    if (!CacheType.jclinitDone) {
        CacheType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CacheType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CacheType.jinit_2 <- function(this, vendor, type) {
    JObject.jinit_0(this)
    CacheType.jfields(this)
        this$vendor <- vendor
        this$type <- type
    invisible(this)
}
CacheType.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CacheType.jclass); CacheType.jinit_2(this, jp1, jp2); this }

CacheType.jvm_getVendor_0 <- function(this) {
        return(this$vendor)
}
JR.defineMethod(CacheType.jclass, "jm_getVendor_0", CacheType.jvm_getVendor_0)

CacheType.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(CacheType.jclass, "jm_getType_0", CacheType.jvm_getType_0)

CacheType.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "CacheType: Vendor: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getVendor_0"))
        JR.send(stringBuffer, "jm_append_1", " Type: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getType_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CacheType.jclass, "jm_toString_0", CacheType.jvm_toString_0)



