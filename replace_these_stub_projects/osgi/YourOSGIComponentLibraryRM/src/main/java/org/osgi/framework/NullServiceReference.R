# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.osgi.framework

NullServiceReference.jclass <- JR.newClass("NullServiceReference", function() JObject.jclass, function() list(),
    list(), FALSE)
NullServiceReference.jclinitDone <- FALSE
NullServiceReference.jclinit <- function() {
    if (!NullServiceReference.jclinitDone) {
        NullServiceReference.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullServiceReference.jfields <- function(this) {
    invisible(NULL)
}
NullServiceReference.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullServiceReference.jfields(this)
    invisible(this)
}
NullServiceReference.jnew_0 <- function() { this <- JR.newObject(NullServiceReference.jclass); NullServiceReference.jinit_0(this); this }

NullServiceReference.jvm_getProperty_1 <- function(this, key) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(NullServiceReference.jclass, "jm_getProperty_1", NullServiceReference.jvm_getProperty_1)

NullServiceReference.jvm_getPropertyKeys_0 <- function(this) {
        return(JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"))
}
JR.defineMethod(NullServiceReference.jclass, "jm_getPropertyKeys_0", NullServiceReference.jvm_getPropertyKeys_0)

NullServiceReference.jvm_compareTo_1 <- function(this, o) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullServiceReference.jclass, "jm_compareTo_1", NullServiceReference.jvm_compareTo_1)



