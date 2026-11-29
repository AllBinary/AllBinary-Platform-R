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
# package org.allbinary.logic.math

J2SEMath.jclass <- JR.newClass("J2SEMath", function() JObject.jclass, function() list(),
    list(), FALSE)
J2SEMath.jcell_instance <- NULL
J2SEMath.jclinitDone <- FALSE
J2SEMath.jclinit <- function() {
    if (!J2SEMath.jclinitDone) {
        J2SEMath.jclinitDone <<- TRUE
        J2SEMath.jcell_instance <<- J2SEMath.jnew_0()
    }
    invisible(NULL)
}
J2SEMath.jstatic_instance <- function() { J2SEMath.jclinit(); J2SEMath.jcell_instance }
J2SEMath.jsetstatic_instance <- function(jvalue) { J2SEMath.jclinit(); J2SEMath.jcell_instance <<- jvalue; invisible(jvalue) }

J2SEMath.jfields <- function(this) {
    invisible(NULL)
}
J2SEMath.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    J2SEMath.jfields(this)
    invisible(this)
}
J2SEMath.jnew_0 <- function() { this <- JR.newObject(J2SEMath.jclass); J2SEMath.jinit_0(this); this }

J2SEMath.jm_getInstance_0 <- function() {
        return(J2SEMath.jstatic_instance())
}

J2SEMath.jvm_round_1 <- function(this, value) {
        return(Math.jm_round_1(value))
}
JR.defineMethod(J2SEMath.jclass, "jm_round_1", J2SEMath.jvm_round_1)

J2SEMath.jvm_abs_1 <- function(this, value) {
        return((if ((value < 0)) -value else value))
}
JR.defineMethod(J2SEMath.jclass, "jm_abs_1", J2SEMath.jvm_abs_1)

J2SEMath.jvm_absdouble_1 <- function(this, value) {
        return((if ((value < 0)) -value else value))
}
JR.defineMethod(J2SEMath.jclass, "jm_absdouble_1", J2SEMath.jvm_absdouble_1)



