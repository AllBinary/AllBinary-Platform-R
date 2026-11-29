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
# package org.platform

ThreedObjResources.jclass <- JR.newClass("ThreedObjResources", function() JObject.jclass, function() list(),
    list(hashtable = NULL), FALSE)
ThreedObjResources.jcell_instance <- NULL
ThreedObjResources.jclinitDone <- FALSE
ThreedObjResources.jclinit <- function() {
    if (!ThreedObjResources.jclinitDone) {
        ThreedObjResources.jclinitDone <<- TRUE
        ThreedObjResources.jcell_instance <<- ThreedObjResources.jnew_0()
    }
    invisible(NULL)
}
ThreedObjResources.jstatic_instance <- function() { ThreedObjResources.jclinit(); ThreedObjResources.jcell_instance }
ThreedObjResources.jsetstatic_instance <- function(jvalue) { ThreedObjResources.jclinit(); ThreedObjResources.jcell_instance <<- jvalue; invisible(jvalue) }

ThreedObjResources.jfields <- function(this) {
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    invisible(NULL)
}
ThreedObjResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreedObjResources.jfields(this)
    invisible(this)
}
ThreedObjResources.jnew_0 <- function() { this <- JR.newObject(ThreedObjResources.jclass); ThreedObjResources.jinit_0(this); this }

ThreedObjResources.jm_getInstance_0 <- function() {
        return(ThreedObjResources.jstatic_instance())
}

ThreedObjResources.jvm_get_1 <- function(this, resourceName) {
        resourceName2 <- JR.send(this$hashtable, "jm_get_1", resourceName)
        if (!is.null(resourceName2)) {
            return(resourceName2)
        }
        return(resourceName)
}
JR.defineMethod(ThreedObjResources.jclass, "jm_get_1", ThreedObjResources.jvm_get_1)



