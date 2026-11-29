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

LockableFeatureFactory.jclass <- JR.newClass("LockableFeatureFactory", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
LockableFeatureFactory.jcell_instance <- NULL
LockableFeatureFactory.jclinitDone <- FALSE
LockableFeatureFactory.jclinit <- function() {
    if (!LockableFeatureFactory.jclinitDone) {
        LockableFeatureFactory.jclinitDone <<- TRUE
        LockableFeatureFactory.jcell_instance <<- LockableFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
LockableFeatureFactory.jstatic_instance <- function() { LockableFeatureFactory.jclinit(); LockableFeatureFactory.jcell_instance }
LockableFeatureFactory.jsetstatic_instance <- function(jvalue) { LockableFeatureFactory.jclinit(); LockableFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LockableFeatureFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
LockableFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LockableFeatureFactory.jfields(this)
    invisible(this)
}
LockableFeatureFactory.jnew_0 <- function() { this <- JR.newObject(LockableFeatureFactory.jclass); LockableFeatureFactory.jinit_0(this); this }

LockableFeatureFactory.jm_getInstance_0 <- function() {
        return(LockableFeatureFactory.jstatic_instance())
}

LockableFeatureFactory.jvm_getList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(LockableFeatureFactory.jclass, "jm_getList_0", LockableFeatureFactory.jvm_getList_0)



