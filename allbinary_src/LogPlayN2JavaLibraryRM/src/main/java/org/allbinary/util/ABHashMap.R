# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

ABHashMap.jclass <- JR.newClass("ABHashMap", function() HashMap.jclass, function() list(),
    list(), FALSE)
ABHashMap.jclinitDone <- FALSE
ABHashMap.jclinit <- function() {
    if (!ABHashMap.jclinitDone) {
        ABHashMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABHashMap.jfields <- function(this) {
    invisible(NULL)
}
ABHashMap.jinit_0 <- function(this) {
    HashMap.jinit_0(this)
    ABHashMap.jfields(this)
    invisible(this)
}
ABHashMap.jnew_0 <- function() { this <- JR.newObject(ABHashMap.jclass); ABHashMap.jinit_0(this); this }

ABHashMap.jvm_size_0 <- function(this) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_size_0"))
}
JR.defineMethod(ABHashMap.jclass, "jm_size_0", ABHashMap.jvm_size_0)

ABHashMap.jvm_isEmpty_0 <- function(this) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_isEmpty_0"))
}
JR.defineMethod(ABHashMap.jclass, "jm_isEmpty_0", ABHashMap.jvm_isEmpty_0)

ABHashMap.jvm_get_1 <- function(this, key) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_get_1", key))
}
JR.defineMethod(ABHashMap.jclass, "jm_get_1", ABHashMap.jvm_get_1)

ABHashMap.jvm_containsKey_1 <- function(this, key) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_containsKey_1", key))
}
JR.defineMethod(ABHashMap.jclass, "jm_containsKey_1", ABHashMap.jvm_containsKey_1)

ABHashMap.jvm_put_2 <- function(this, key, value) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_put_2", key, value))
}
JR.defineMethod(ABHashMap.jclass, "jm_put_2", ABHashMap.jvm_put_2)

ABHashMap.jvm_putAll_1 <- function(this, map) {
        JR.sendSuper(ABHashMap.jclass, this, "jm_putAll_1", map)
}
JR.defineMethod(ABHashMap.jclass, "jm_putAll_1", ABHashMap.jvm_putAll_1)

ABHashMap.jvm_remove_1 <- function(this, key) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_remove_1", key))
}
JR.defineMethod(ABHashMap.jclass, "jm_remove_1", ABHashMap.jvm_remove_1)

ABHashMap.jvm_clear_0 <- function(this) {
        JR.sendSuper(ABHashMap.jclass, this, "jm_clear_0")
}
JR.defineMethod(ABHashMap.jclass, "jm_clear_0", ABHashMap.jvm_clear_0)

ABHashMap.jvm_containsValue_1 <- function(this, value) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_containsValue_1", value))
}
JR.defineMethod(ABHashMap.jclass, "jm_containsValue_1", ABHashMap.jvm_containsValue_1)

ABHashMap.jvm_keySet_0 <- function(this) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_keySet_0"))
}
JR.defineMethod(ABHashMap.jclass, "jm_keySet_0", ABHashMap.jvm_keySet_0)

ABHashMap.jvm_entrySet_0 <- function(this) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_entrySet_0"))
}
JR.defineMethod(ABHashMap.jclass, "jm_entrySet_0", ABHashMap.jvm_entrySet_0)

ABHashMap.jvm_getOrDefault_2 <- function(this, key, defaultValue) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_getOrDefault_2", key, defaultValue))
}
JR.defineMethod(ABHashMap.jclass, "jm_getOrDefault_2", ABHashMap.jvm_getOrDefault_2)

ABHashMap.jvm_putIfAbsent_2 <- function(this, key, value) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_putIfAbsent_2", key, value))
}
JR.defineMethod(ABHashMap.jclass, "jm_putIfAbsent_2", ABHashMap.jvm_putIfAbsent_2)

ABHashMap.jvm_clone_0 <- function(this) {
        return(JR.sendSuper(ABHashMap.jclass, this, "jm_clone_0"))
}
JR.defineMethod(ABHashMap.jclass, "jm_clone_0", ABHashMap.jvm_clone_0)



