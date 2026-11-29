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
# package org.allbinary.view

StaticViewPosition.jclass <- JR.newClass("StaticViewPosition", function() ViewPosition.jclass, function() list(),
    list(), FALSE)
StaticViewPosition.jclinitDone <- FALSE
StaticViewPosition.jclinit <- function() {
    if (!StaticViewPosition.jclinitDone) {
        StaticViewPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticViewPosition.jfields <- function(this) {
    invisible(NULL)
}

StaticViewPosition.jinit_3 <- function(this, x, y, z) {
        ViewPosition.jinit_3(this, x, y, z)
        StaticViewPosition.jfields(this)
    invisible(this)
}
StaticViewPosition.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(StaticViewPosition.jclass); StaticViewPosition.jinit_3(this, jp1, jp2, jp3); this }

StaticViewPosition.jvm_getX_0 <- function(this) {
        return(JR.send(this, "jm_getRawX_0"))
}
JR.defineMethod(StaticViewPosition.jclass, "jm_getX_0", StaticViewPosition.jvm_getX_0)

StaticViewPosition.jvm_getY_0 <- function(this) {
        return(JR.send(this, "jm_getRawY_0"))
}
JR.defineMethod(StaticViewPosition.jclass, "jm_getY_0", StaticViewPosition.jvm_getY_0)

StaticViewPosition.jvm_getZ_0 <- function(this) {
        return(JR.send(this, "jm_getRawZ_0"))
}
JR.defineMethod(StaticViewPosition.jclass, "jm_getZ_0", StaticViewPosition.jvm_getZ_0)



