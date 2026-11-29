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
# package org.allbinary.math

Angle.jclass <- JR.newClass("Angle", function() JObject.jclass, function() list(),
    list(value = 0), FALSE)
Angle.jclinitDone <- FALSE
Angle.jclinit <- function() {
    if (!Angle.jclinitDone) {
        Angle.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Angle.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Angle.jinit_1 <- function(this, angle) {
    JObject.jinit_0(this)
    Angle.jfields(this)
        this$value <- angle
    invisible(this)
}
Angle.jnew_1 <- function(jp1) { this <- JR.newObject(Angle.jclass); Angle.jinit_1(this, jp1); this }

Angle.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(Angle.jclass, "jm_getValue_0", Angle.jvm_getValue_0)



