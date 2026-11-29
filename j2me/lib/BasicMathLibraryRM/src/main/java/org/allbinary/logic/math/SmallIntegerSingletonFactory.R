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

SmallIntegerSingletonFactory.jclass <- JR.newClass("SmallIntegerSingletonFactory", function() JObject.jclass, function() list(),
    list(NEGATIVE_MAX = 0, POSITIVE_MAX = 0, INTEGER_ARRAY = NULL, STRING_ARRAY = NULL, MIN = 0, lastMin = 0, lastNegativeMin = 0), FALSE)
SmallIntegerSingletonFactory.jcell_instance <- NULL
SmallIntegerSingletonFactory.jclinitDone <- FALSE
SmallIntegerSingletonFactory.jclinit <- function() {
    if (!SmallIntegerSingletonFactory.jclinitDone) {
        SmallIntegerSingletonFactory.jclinitDone <<- TRUE
        SmallIntegerSingletonFactory.jcell_instance <<- SmallIntegerSingletonFactory.jnew_0()
    }
    invisible(NULL)
}
SmallIntegerSingletonFactory.jstatic_instance <- function() { SmallIntegerSingletonFactory.jclinit(); SmallIntegerSingletonFactory.jcell_instance }
SmallIntegerSingletonFactory.jsetstatic_instance <- function(jvalue) { SmallIntegerSingletonFactory.jclinit(); SmallIntegerSingletonFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SmallIntegerSingletonFactory.jfields <- function(this) {
    this$NEGATIVE_MAX <- 500
    this$POSITIVE_MAX <- 0x2D1
    this$INTEGER_ARRAY <- JR.newArray(NULL, JR.i32(this$NEGATIVE_MAX + this$POSITIVE_MAX))
    this$STRING_ARRAY <- JR.newArray(NULL, JR.i32(this$NEGATIVE_MAX + this$POSITIVE_MAX))
    this$MIN <- 0
    this$lastMin <- 0
    this$lastNegativeMin <- 0
    invisible(NULL)
}

SmallIntegerSingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SmallIntegerSingletonFactory.jfields(this)
        JR.send(this, "jm_initWithRange_2", 23, 0)
    invisible(this)
}
SmallIntegerSingletonFactory.jnew_0 <- function() { this <- JR.newObject(SmallIntegerSingletonFactory.jclass); SmallIntegerSingletonFactory.jinit_0(this); this }

SmallIntegerSingletonFactory.jm_getInstance_0 <- function() {
        return(SmallIntegerSingletonFactory.jstatic_instance())
}

SmallIntegerSingletonFactory.jvm_getMin_0 <- function(this) {
        minAllowed <- JR.send(this, "jm_getMinAllowed_0")
        if (this$MIN <= minAllowed) {
            if (J2MEUtil.jm_isJ2ME_0()) {
                invisible(NULL)
            } else if (AndroidUtil.jm_isAndroid_0()) {
                logUtil <- LogUtil.jm_getInstance_0()
                JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Android InputFactory was initialized before GameMidlet: "), "jm_appendint_1", this$MIN)), this, "getMin")
                JR.send(this, "jm_initWithRange_2", 0x291, 6)
            } else {
                logUtil <- LogUtil.jm_getInstance_0()
                JR.send(logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: "), "jm_appendint_1", this$MIN)), this, "getMin")
                JR.send(this, "jm_initWithRange_2", 0x2D0, 6)
            }
        }
        if (this$MIN <= minAllowed) {
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", "This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", Exception.jnew_0())
        }
        return(this$MIN)
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_getMin_0", SmallIntegerSingletonFactory.jvm_getMin_0)

SmallIntegerSingletonFactory.jvm_getMinAllowed_0 <- function(this) {
        if (J2MEUtil.jm_isJ2ME_0()) {
            return(0)
        } else {
            if (AndroidUtil.jm_isAndroid_0()) {
                return(0x101)
            } else {
                return(23)
            }
        }
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_getMinAllowed_0", SmallIntegerSingletonFactory.jvm_getMinAllowed_0)

SmallIntegerSingletonFactory.jvm_initWithRange_2 <- function(this, value, negativeValue) {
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
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_initWithRange_2", SmallIntegerSingletonFactory.jvm_initWithRange_2)

SmallIntegerSingletonFactory.jvm_init_0 <- function(this) {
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
            this$MIN <- this$lastMin
            this$lastNegativeMin <- this$NEGATIVE_MAX
        }
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_init_0", SmallIntegerSingletonFactory.jvm_init_0)

SmallIntegerSingletonFactory.jvm_getAt_1 <- function(this, index) {
        return(JR.aget(this$INTEGER_ARRAY, JR.i32(index + this$NEGATIVE_MAX)))
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_getAt_1", SmallIntegerSingletonFactory.jvm_getAt_1)

SmallIntegerSingletonFactory.jvm_getAtNoThrow_1 <- function(this, index) {
        if (JR.i32(index + this$NEGATIVE_MAX) > JR.i32(JR.alength(this$INTEGER_ARRAY) - 1)) {
            return(JR.aget(this$INTEGER_ARRAY, JR.i32(JR.i32(-1) + this$NEGATIVE_MAX)))
        }
        return(JR.aget(this$INTEGER_ARRAY, JR.i32(index + this$NEGATIVE_MAX)))
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_getAtNoThrow_1", SmallIntegerSingletonFactory.jvm_getAtNoThrow_1)

SmallIntegerSingletonFactory.jvm_createInstance_1 <- function(this, index) {
        integer <- JR.send(this, "jm_getAt_1", index)
        if (is.null(integer)) {
            integer <- index
        }
        return(integer)
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_createInstance_1", SmallIntegerSingletonFactory.jvm_createInstance_1)

SmallIntegerSingletonFactory.jvm_getString_1 <- function(this, index) {
        i <- JR.i32(index + this$NEGATIVE_MAX)
        if (is.null(JR.aget(this$STRING_ARRAY, i))) {
            JR.aset(this$STRING_ARRAY, i, JR.toString(JR.aget(this$INTEGER_ARRAY, i)))
        }
        return(JR.aget(this$STRING_ARRAY, i))
}
JR.defineMethod(SmallIntegerSingletonFactory.jclass, "jm_getString_1", SmallIntegerSingletonFactory.jvm_getString_1)



