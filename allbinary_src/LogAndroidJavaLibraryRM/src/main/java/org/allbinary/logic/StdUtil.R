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
# package org.allbinary.logic

#ActualPlatform
StdUtil.jclass <- JR.newClass("StdUtil", function() JObject.jclass, function() list(),
    list(EMPTY_VECTOR = NULL, NULL_TABLE = NULL, NULL_MAP = NULL), FALSE)
StdUtil.jcell_instance <- NULL
StdUtil.jclinitDone <- FALSE
StdUtil.jclinit <- function() {
    if (!StdUtil.jclinitDone) {
        StdUtil.jclinitDone <<- TRUE
        StdUtil.jcell_instance <<- StdUtil.jnew_0()
    }
    invisible(NULL)
}
StdUtil.jstatic_instance <- function() { StdUtil.jclinit(); StdUtil.jcell_instance }
StdUtil.jsetstatic_instance <- function(jvalue) { StdUtil.jclinit(); StdUtil.jcell_instance <<- jvalue; invisible(jvalue) }

StdUtil.jfields <- function(this) {
    this$EMPTY_VECTOR <- JR.send(this, "jm_createVector_0")
    this$NULL_TABLE <- JR.send(this, "jm_createHashtable_0")
    this$NULL_MAP <- JR.send(this, "jm_createHashMap_0")
    invisible(NULL)
}
StdUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StdUtil.jfields(this)
    invisible(this)
}
StdUtil.jnew_0 <- function() { this <- JR.newObject(StdUtil.jclass); StdUtil.jinit_0(this); this }

StdUtil.jm_getInstance_0 <- function() {
        return(StdUtil.jstatic_instance())
}

StdUtil.jvm_createStack_0 <- function(this) {
        return(ABStack.jnew_0())
}
JR.defineMethod(StdUtil.jclass, "jm_createStack_0", StdUtil.jvm_createStack_0)

StdUtil.jvm_createVector_0 <- function(this) {
        return(ABVector.jnew_0())
}
JR.defineMethod(StdUtil.jclass, "jm_createVector_0", StdUtil.jvm_createVector_0)

StdUtil.jvm_createHashtable_0 <- function(this) {
        return(ABHashtable.jnew_0())
}
JR.defineMethod(StdUtil.jclass, "jm_createHashtable_0", StdUtil.jvm_createHashtable_0)

StdUtil.jvm_createHashMap_0 <- function(this) {
        return(ABHashMap.jnew_0())
}
JR.defineMethod(StdUtil.jclass, "jm_createHashMap_0", StdUtil.jvm_createHashMap_0)



