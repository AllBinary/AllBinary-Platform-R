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

LockedUtil.jclass <- JR.newClass("LockedUtil", function() JObject.jclass, function() list(LockedUtilInterface.jclass),
    list(), FALSE)
LockedUtil.jcell_instance <- NULL
LockedUtil.jclinitDone <- FALSE
LockedUtil.jclinit <- function() {
    if (!LockedUtil.jclinitDone) {
        LockedUtil.jclinitDone <<- TRUE
        LockedUtil.jcell_instance <<- LockedUtil.jnew_0()
    }
    invisible(NULL)
}
LockedUtil.jstatic_instance <- function() { LockedUtil.jclinit(); LockedUtil.jcell_instance }
LockedUtil.jsetstatic_instance <- function(jvalue) { LockedUtil.jclinit(); LockedUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LockedUtil.jfields <- function(this) {
    invisible(NULL)
}
LockedUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LockedUtil.jfields(this)
    invisible(this)
}
LockedUtil.jnew_0 <- function() { this <- JR.newObject(LockedUtil.jclass); LockedUtil.jinit_0(this); this }

LockedUtil.jm_getInstance_0 <- function() {
        return(LockedUtil.jstatic_instance())
}

LockedUtil.jvm_isLocked_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(LockedUtil.jclass, "jm_isLocked_0", LockedUtil.jvm_isLocked_0)

LockedUtil.jvm_isLockedFeature_1 <- function(this, lockableFeatrue) {
        return(FALSE)
}
JR.defineMethod(LockedUtil.jclass, "jm_isLockedFeature_1", LockedUtil.jvm_isLockedFeature_1)



