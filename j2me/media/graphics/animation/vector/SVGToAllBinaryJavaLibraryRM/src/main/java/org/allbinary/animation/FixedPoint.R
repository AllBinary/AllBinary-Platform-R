# Generated Code Do Not Modify
# package org.allbinary.animation

FixedPoint.jclass <- JR.newClass("FixedPoint", function() JObject.jclass, function() list(),
    list(ONE = 0), FALSE)
FixedPoint.jcell_instance <- NULL
FixedPoint.jclinitDone <- FALSE
FixedPoint.jclinit <- function() {
    if (!FixedPoint.jclinitDone) {
        FixedPoint.jclinitDone <<- TRUE
        FixedPoint.jcell_instance <<- FixedPoint.jnew_0()
    }
    invisible(NULL)
}
FixedPoint.jstatic_instance <- function() { FixedPoint.jclinit(); FixedPoint.jcell_instance }
FixedPoint.jsetstatic_instance <- function(jvalue) { FixedPoint.jclinit(); FixedPoint.jcell_instance <<- jvalue; invisible(jvalue) }

FixedPoint.jfields <- function(this) {
    this$ONE <- JR.shl(1, 16)
    invisible(NULL)
}
FixedPoint.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FixedPoint.jfields(this)
    invisible(this)
}
FixedPoint.jnew_0 <- function() { this <- JR.newObject(FixedPoint.jclass); FixedPoint.jinit_0(this); this }

FixedPoint.jm_getInstance_0 <- function() {
        return(FixedPoint.jstatic_instance())
}

FixedPoint.jvm_toFixed_1 <- function(this, jp1) {
}
JR.defineMethod(FixedPoint.jclass, "jm_toFixed_1", FixedPoint.jvm_toFixed_1)

FixedPoint.jvm_mul_2 <- function(this, a, b) {
        return(JR.i32((JR.lshr((JR.i64(a * b)), 16))))
}
JR.defineMethod(FixedPoint.jclass, "jm_mul_2", FixedPoint.jvm_mul_2)

FixedPoint.jvm_div_2 <- function(this, a, b) {
        return(JR.i32((JR.ldiv((JR.lshl((a), 16)), b))))
}
JR.defineMethod(FixedPoint.jclass, "jm_div_2", FixedPoint.jvm_div_2)

FixedPoint.jvm_toInt_1 <- function(this, fixed) {
        return(JR.shr(fixed, 16))
}
JR.defineMethod(FixedPoint.jclass, "jm_toInt_1", FixedPoint.jvm_toInt_1)



