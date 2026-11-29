# Generated Code Do Not Modify
# package org.allbinary.animation

PGUtil.jclass <- JR.newClass("PGUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PGUtil.jcell_instance <- NULL
PGUtil.jclinitDone <- FALSE
PGUtil.jclinit <- function() {
    if (!PGUtil.jclinitDone) {
        PGUtil.jclinitDone <<- TRUE
        PGUtil.jcell_instance <<- PGUtil.jnew_0()
    }
    invisible(NULL)
}
PGUtil.jstatic_instance <- function() { PGUtil.jclinit(); PGUtil.jcell_instance }
PGUtil.jsetstatic_instance <- function(jvalue) { PGUtil.jclinit(); PGUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PGUtil.jfields <- function(this) {
    invisible(NULL)
}
PGUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PGUtil.jfields(this)
    invisible(this)
}
PGUtil.jnew_0 <- function() { this <- JR.newObject(PGUtil.jclass); PGUtil.jinit_0(this); this }

PGUtil.jm_getInstance_0 <- function() {
        return(PGUtil.jstatic_instance())
}

PGUtil.jvm_flattenCubicBezier_12 <- function(this, x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints) {
        fixedPoint <- FixedPoint.jm_getInstance_0()
        steps <- 10
        {
            i <- 1
            while (i <= steps) {
            t <- JR.send(fixedPoint, "jm_div_2", JR.send(fixedPoint, "jm_toFixed_1", i), JR.send(fixedPoint, "jm_toFixed_1", steps))
            mt <- JR.i32(JR.get(fixedPoint, "ONE") - t)
            mt3 <- JR.send(fixedPoint, "jm_mul_2", JR.send(fixedPoint, "jm_mul_2", mt, mt), mt)
            mt2t3 <- JR.imul(3, JR.send(fixedPoint, "jm_mul_2", JR.send(fixedPoint, "jm_mul_2", mt, mt), t))
            mtt23 <- JR.imul(3, JR.send(fixedPoint, "jm_mul_2", JR.send(fixedPoint, "jm_mul_2", mt, t), t))
            t3 <- JR.send(fixedPoint, "jm_mul_2", JR.send(fixedPoint, "jm_mul_2", t, t), t)
            x <- JR.i32(JR.i32(JR.i32(JR.send(fixedPoint, "jm_mul_2", mt3, x0) + JR.send(fixedPoint, "jm_mul_2", mt2t3, x1)) + JR.send(fixedPoint, "jm_mul_2", mtt23, x2)) + JR.send(fixedPoint, "jm_mul_2", t3, x3))
            y <- JR.i32(JR.i32(JR.i32(JR.send(fixedPoint, "jm_mul_2", mt3, y0) + JR.send(fixedPoint, "jm_mul_2", mt2t3, y1)) + JR.send(fixedPoint, "jm_mul_2", mtt23, y2)) + JR.send(fixedPoint, "jm_mul_2", t3, y3))
            if (JR.aget(count, 0) < maxPoints) {
                JR.aset(outX, JR.aget(count, 0), x)
                JR.aset(outY, JR.aget(count, 0), y)
                JR.aset(count, 0, JR.i32(JR.aget(count, 0) + 1))
            }
                i <- JR.i32(i + 1)
            }
        }
}
JR.defineMethod(PGUtil.jclass, "jm_flattenCubicBezier_12", PGUtil.jvm_flattenCubicBezier_12)



