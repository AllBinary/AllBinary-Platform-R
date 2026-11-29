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
# package org.allbinary.logic.system.security.licensing

LockableFeature.jclass <- JR.newClass("LockableFeature", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
LockableFeature.jclinitDone <- FALSE
LockableFeature.jclinit <- function() {
    if (!LockableFeature.jclinitDone) {
        LockableFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LockableFeature.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LockableFeature.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    LockableFeature.jfields(this)
        this$name <- name
    invisible(this)
}
LockableFeature.jnew_1 <- function(jp1) { this <- JR.newObject(LockableFeature.jclass); LockableFeature.jinit_1(this, jp1); this }

LockableFeature.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(LockableFeature.jclass, "jm_getName_0", LockableFeature.jvm_getName_0)



