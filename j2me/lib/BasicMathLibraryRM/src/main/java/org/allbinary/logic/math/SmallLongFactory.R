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

SmallLongFactory.jclass <- JR.newClass("SmallLongFactory", function() JObject.jclass, function() list(),
    list(NEGATIVE_MAX = 0, POSITIVE_MAX = 0, INTEGER_ARRAY = NULL, STRING_ARRAY = NULL, MIN = 0, lastMin = 0, lastNegativeMin = 0), FALSE)
SmallLongFactory.jcell_instance <- NULL
SmallLongFactory.jclinitDone <- FALSE
SmallLongFactory.jclinit <- function() {
    if (!SmallLongFactory.jclinitDone) {
        SmallLongFactory.jclinitDone <<- TRUE
        SmallLongFactory.jcell_instance <<- SmallLongFactory.jnew_0()
    }
    invisible(NULL)
}
SmallLongFactory.jstatic_instance <- function() { SmallLongFactory.jclinit(); SmallLongFactory.jcell_instance }
SmallLongFactory.jsetstatic_instance <- function(jvalue) { SmallLongFactory.jclinit(); SmallLongFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SmallLongFactory.jfields <- function(this) {
    this$NEGATIVE_MAX <- 500
    this$POSITIVE_MAX <- 0x2D1
    this$INTEGER_ARRAY <- JR.newArray(NULL, JR.i32(this$NEGATIVE_MAX + this$POSITIVE_MAX))
    this$STRING_ARRAY <- JR.newArray(NULL, JR.i32(this$NEGATIVE_MAX + this$POSITIVE_MAX))
    this$MIN <- 0
    this$lastMin <- 0
    this$lastNegativeMin <- 0
    invisible(NULL)
}

SmallLongFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SmallLongFactory.jfields(this)
    invisible(this)
}
SmallLongFactory.jnew_0 <- function() { this <- JR.newObject(SmallLongFactory.jclass); SmallLongFactory.jinit_0(this); this }

SmallLongFactory.jm_getInstance_0 <- function() {
        return(SmallLongFactory.jstatic_instance())
}

SmallLongFactory.jvm_initWithRange_2 <- function(this, value, negativeValue) {
        {
            index <- JR.i32(value - 1)
            while (index >= this$lastMin) {
            JR.aset(this$INTEGER_ARRAY, JR.i32(index + this$NEGATIVE_MAX), index)
                index <- JR.i32(index - 1)
            }
        }
        {
            index <- JR.i32(negativeValue - 1)
            while (index >= this$lastNegativeMin) {
            JR.aset(this$INTEGER_ARRAY, index, JR.i32(-index))
                index <- JR.i32(index - 1)
            }
        }
        if (this$lastMin < value) {
            this$lastMin <- value
            this$MIN <- value
        }
        if (this$lastNegativeMin < negativeValue) {
            this$lastNegativeMin <- negativeValue
        }
}
JR.defineMethod(SmallLongFactory.jclass, "jm_initWithRange_2", SmallLongFactory.jvm_initWithRange_2)

SmallLongFactory.jvm_init_0 <- function(this) {
        if (is.null(JR.aget(this$INTEGER_ARRAY, 0))) {
            if (this$lastMin < this$POSITIVE_MAX || this$lastNegativeMin < this$NEGATIVE_MAX) {
                {
                    index <- JR.i32(this$POSITIVE_MAX - 1)
                    while (index >= this$lastMin) {
                    JR.aset(this$INTEGER_ARRAY, JR.i32(index + this$NEGATIVE_MAX), index)
                        index <- JR.i32(index - 1)
                    }
                }
                {
                    index <- JR.i32(this$NEGATIVE_MAX - 1)
                    while (index >= this$lastNegativeMin) {
                    JR.aset(this$INTEGER_ARRAY, index, JR.i32(-index))
                        index <- JR.i32(index - 1)
                    }
                }
                this$lastMin <- this$POSITIVE_MAX
                this$lastNegativeMin <- this$NEGATIVE_MAX
            }
        }
}
JR.defineMethod(SmallLongFactory.jclass, "jm_init_0", SmallLongFactory.jvm_init_0)

SmallLongFactory.jvm_getInstanceNoThrow_1 <- function(this, index) {
        if (JR.i64(index + this$NEGATIVE_MAX) > (JR.i32(JR.alength(this$INTEGER_ARRAY) - 1))) {
            return(JR.aget(this$INTEGER_ARRAY, JR.i32(JR.i32(-1) + this$NEGATIVE_MAX)))
        }
        return(JR.aget(this$INTEGER_ARRAY, JR.i32((JR.i32(index)) + this$NEGATIVE_MAX)))
}
JR.defineMethod(SmallLongFactory.jclass, "jm_getInstanceNoThrow_1", SmallLongFactory.jvm_getInstanceNoThrow_1)

SmallLongFactory.jvm_getString_1 <- function(this, index) {
        i <- JR.i32(index + this$NEGATIVE_MAX)
        if (is.null(JR.aget(this$STRING_ARRAY, i))) {
            JR.aset(this$STRING_ARRAY, i, JR.toString(JR.aget(this$INTEGER_ARRAY, i)))
        }
        return(JR.aget(this$STRING_ARRAY, i))
}
JR.defineMethod(SmallLongFactory.jclass, "jm_getString_1", SmallLongFactory.jvm_getString_1)



