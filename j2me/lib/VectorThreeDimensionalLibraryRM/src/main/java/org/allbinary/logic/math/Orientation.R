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
# package org.allbinary.logic.math

Orientation.jclass <- JR.newClass("Orientation", function() JObject.jclass, function() list(),
    list(yaw = NULL, pitch = NULL, roll = NULL), FALSE)
Orientation.jcell_NONE <- NULL
Orientation.jcell_SINGLETON <- NULL
Orientation.jclinitDone <- FALSE
Orientation.jclinit <- function() {
    if (!Orientation.jclinitDone) {
        Orientation.jclinitDone <<- TRUE
        Orientation.jcell_NONE <<- Orientation.jnew_3(0, 0, 0)
        Orientation.jcell_SINGLETON <<- Orientation.jnew_3(0, 0, 0)
    }
    invisible(NULL)
}
Orientation.jstatic_NONE <- function() { Orientation.jclinit(); Orientation.jcell_NONE }
Orientation.jsetstatic_NONE <- function(jvalue) { Orientation.jclinit(); Orientation.jcell_NONE <<- jvalue; invisible(jvalue) }
Orientation.jstatic_SINGLETON <- function() { Orientation.jclinit(); Orientation.jcell_SINGLETON }
Orientation.jsetstatic_SINGLETON <- function(jvalue) { Orientation.jclinit(); Orientation.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

Orientation.jfields <- function(this) {
    this$yaw <- BasicDecimal.jnew_1(0)
    this$pitch <- BasicDecimal.jnew_1(0)
    this$roll <- BasicDecimal.jnew_1(0)
    invisible(NULL)
}

Orientation.jinit_3 <- function(this, yaw, pitch, roll) {
    JObject.jinit_0(this)
    Orientation.jfields(this)
        JR.send(this$yaw, "jm_setint_1", yaw)
        JR.send(this$pitch, "jm_setint_1", pitch)
        JR.send(this$roll, "jm_setint_1", roll)
    invisible(this)
}
Orientation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(Orientation.jclass); Orientation.jinit_3(this, jp1, jp2, jp3); this }

Orientation.jm_getInstance_3 <- function(yaw, pitch, roll) {
        JR.send(JR.get(Orientation.jstatic_SINGLETON(), "yaw"), "jm_setint_1", yaw)
        JR.send(JR.get(Orientation.jstatic_SINGLETON(), "pitch"), "jm_setint_1", pitch)
        JR.send(JR.get(Orientation.jstatic_SINGLETON(), "roll"), "jm_setint_1", roll)
        return(Orientation.jstatic_SINGLETON())
}

Orientation.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Y: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$yaw))
        JR.send(stringBuffer, "jm_append_1", " P: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$pitch))
        JR.send(stringBuffer, "jm_append_1", " R: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$roll))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Orientation.jclass, "jm_toString_0", Orientation.jvm_toString_0)



