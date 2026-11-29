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

BaseServiceReference.jclass <- JR.newClass("BaseServiceReference", function() JObject.jclass, function() list(ServiceReference.jclass),
    list(), FALSE)
BaseServiceReference.jclinitDone <- FALSE
BaseServiceReference.jclinit <- function() {
    if (!BaseServiceReference.jclinitDone) {
        BaseServiceReference.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseServiceReference.jfields <- function(this) {
    invisible(NULL)
}
BaseServiceReference.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseServiceReference.jfields(this)
    invisible(this)
}
BaseServiceReference.jnew_0 <- function() { this <- JR.newObject(BaseServiceReference.jclass); BaseServiceReference.jinit_0(this); this }

BaseServiceReference.jvm_getProperty_1 <- function(this, key) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BaseServiceReference.jclass, "jm_getProperty_1", BaseServiceReference.jvm_getProperty_1)

BaseServiceReference.jvm_getPropertyKeys_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BaseServiceReference.jclass, "jm_getPropertyKeys_0", BaseServiceReference.jvm_getPropertyKeys_0)

BaseServiceReference.jvm_compareTo_1 <- function(this, o) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BaseServiceReference.jclass, "jm_compareTo_1", BaseServiceReference.jvm_compareTo_1)



