#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.business.installer

Portion.jclass <- JR.newClass("Portion", function() JObject.jclass, function() list(),
    list(current = NULL, total = NULL), FALSE)
Portion.jclinitDone <- FALSE
Portion.jclinit <- function() {
    if (!Portion.jclinitDone) {
        Portion.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Portion.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Portion.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    Portion.jfields(this)
        this$current <- JR.send(hashMap, "jm_get_1", "current")
        this$total <- JR.send(hashMap, "jm_get_1", "total")
    invisible(this)
}
Portion.jnew_1 <- function(jp1) { this <- JR.newObject(Portion.jclass); Portion.jinit_1(this, jp1); this }

Portion.jvm_getCurrent_0 <- function(this) {
        return(this$current)
}
JR.defineMethod(Portion.jclass, "jm_getCurrent_0", Portion.jvm_getCurrent_0)

Portion.jvm_getTotal_0 <- function(this) {
        return(this$total)
}
JR.defineMethod(Portion.jclass, "jm_getTotal_0", Portion.jvm_getTotal_0)



