# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

GeologicalResource.jclass <- JR.newClass("GeologicalResource", function() JObject.jclass, function() list(),
    list(total = 0, initTotal = 0), FALSE)
GeologicalResource.jclinitDone <- FALSE
GeologicalResource.jclinit <- function() {
    if (!GeologicalResource.jclinitDone) {
        GeologicalResource.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeologicalResource.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GeologicalResource.jinit_1 <- function(this, initTotal) {
    JObject.jinit_0(this)
    GeologicalResource.jfields(this)
        this$initTotal <- initTotal
        JR.send(this, "jm_init_0")
    invisible(this)
}
GeologicalResource.jnew_1 <- function(jp1) { this <- JR.newObject(GeologicalResource.jclass); GeologicalResource.jinit_1(this, jp1); this }

GeologicalResource.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setTotal_1", this$initTotal)
}
JR.defineMethod(GeologicalResource.jclass, "jm_init_0", GeologicalResource.jvm_init_0)

GeologicalResource.jvm_add_1 <- function(this, value) {
        max <- Integer.jstatic_MAX_VALUE()
        if (JR.i32(JR.send(this, "jm_getTotal_0") + value) > max) {
            JR.send(this, "jm_setTotal_1", max)
        } else {
            JR.send(this, "jm_setTotal_1", JR.i32(JR.send(this, "jm_getTotal_0") + value))
        }
}
JR.defineMethod(GeologicalResource.jclass, "jm_add_1", GeologicalResource.jvm_add_1)

GeologicalResource.jvm_remove_1 <- function(this, value) {
        if (JR.i32(JR.send(this, "jm_getTotal_0") - value) < 0) {
            JR.send(this, "jm_setTotal_1", 0)
        } else {
            JR.send(this, "jm_setTotal_1", JR.i32(JR.send(this, "jm_getTotal_0") - value))
        }
}
JR.defineMethod(GeologicalResource.jclass, "jm_remove_1", GeologicalResource.jvm_remove_1)

GeologicalResource.jvm_getTotal_0 <- function(this) {
        return(this$total)
}
JR.defineMethod(GeologicalResource.jclass, "jm_getTotal_0", GeologicalResource.jvm_getTotal_0)

GeologicalResource.jvm_setTotal_1 <- function(this, total) {
        this$total <- total
}
JR.defineMethod(GeologicalResource.jclass, "jm_setTotal_1", GeologicalResource.jvm_setTotal_1)



