# Generated Code Do Not Modify
# package org.allbinary.logic.math

MathUtil.jclass <- JR.newClass("MathUtil", function() JObject.jclass, function() list(),
    list(ACCURACY = 0), FALSE)
MathUtil.jcell_instance <- NULL
MathUtil.jclinitDone <- FALSE
MathUtil.jclinit <- function() {
    if (!MathUtil.jclinitDone) {
        MathUtil.jclinitDone <<- TRUE
        MathUtil.jcell_instance <<- MathUtil.jnew_0()
    }
    invisible(NULL)
}
MathUtil.jstatic_instance <- function() { MathUtil.jclinit(); MathUtil.jcell_instance }
MathUtil.jsetstatic_instance <- function(jvalue) { MathUtil.jclinit(); MathUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MathUtil.jfields <- function(this) {
    this$ACCURACY <- 100
    invisible(NULL)
}
MathUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MathUtil.jfields(this)
    invisible(this)
}
MathUtil.jnew_0 <- function() { this <- JR.newObject(MathUtil.jclass); MathUtil.jinit_0(this); this }

MathUtil.jm_getInstance_0 <- function() {
        return(MathUtil.jstatic_instance())
}

MathUtil.jvm_getTotalDigits_1 <- function(this, digits) {
        total <- 0
        while (digits > 0) {
            digits <- JR.idiv(digits, 10)
            total <- JR.i32(total + 1)
        }
        return(total)
}
JR.defineMethod(MathUtil.jclass, "jm_getTotalDigits_1", MathUtil.jvm_getTotalDigits_1)

MathUtil.jvm_sqrt_1 <- function(this, value) {
        if (value <= 1) {
            return(value)
        }
        accumulated <- JR.shr(value, 1)
        result <- JR.shr((JR.i32(accumulated + (JR.idiv(value, accumulated)))), 1)
        repeat {
            accumulated <- result
            result <- JR.shr((JR.i32(accumulated + (JR.idiv(value, accumulated)))), 1)
            if (!(accumulated > result)) break
        }
        return(accumulated)
}
JR.defineMethod(MathUtil.jclass, "jm_sqrt_1", MathUtil.jvm_sqrt_1)

MathUtil.jvm_sqrtd_1 <- function(this, x) {
        if (x == 0) {
            return(0.0)
        }
        if (x < 0) {
            return((-1.0))
        }
        result <- x
        {
            index <- 0
            while (index < this$ACCURACY) {
            result <- (result + (x / result)) / 2
                index <- JR.i32(index + 1)
            }
        }
        return(result)
}
JR.defineMethod(MathUtil.jclass, "jm_sqrtd_1", MathUtil.jvm_sqrtd_1)

MathUtil.jvm_abs_1 <- function(this, value) {
        return((if ((value < 0)) JR.i32(-value) else value))
}
JR.defineMethod(MathUtil.jclass, "jm_abs_1", MathUtil.jvm_abs_1)

MathUtil.jvm_abslong_1 <- function(this, value) {
        return((if ((value < 0)) JR.i64(-value) else value))
}
JR.defineMethod(MathUtil.jclass, "jm_abslong_1", MathUtil.jvm_abslong_1)

MathUtil.jvm_min_2 <- function(this, value, value2) {
        return((if ((value <= value2)) value else value2))
}
JR.defineMethod(MathUtil.jclass, "jm_min_2", MathUtil.jvm_min_2)

MathUtil.jvm_max_2 <- function(this, value, value2) {
        return((if ((value >= value2)) value else value2))
}
JR.defineMethod(MathUtil.jclass, "jm_max_2", MathUtil.jvm_max_2)



