# Generated Code Do Not Modify
# package org.allbinary.util

ArrayUtil.jclass <- JR.newClass("ArrayUtil", function() JObject.jclass, function() list(),
    list(mathUtil = NULL), FALSE)
ArrayUtil.jcell_instance <- NULL
ArrayUtil.jclinitDone <- FALSE
ArrayUtil.jclinit <- function() {
    if (!ArrayUtil.jclinitDone) {
        ArrayUtil.jclinitDone <<- TRUE
        ArrayUtil.jcell_instance <<- ArrayUtil.jnew_0()
    }
    invisible(NULL)
}
ArrayUtil.jstatic_instance <- function() { ArrayUtil.jclinit(); ArrayUtil.jcell_instance }
ArrayUtil.jsetstatic_instance <- function(jvalue) { ArrayUtil.jclinit(); ArrayUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ArrayUtil.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    invisible(NULL)
}
ArrayUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ArrayUtil.jfields(this)
    invisible(this)
}
ArrayUtil.jnew_0 <- function() { this <- JR.newObject(ArrayUtil.jclass); ArrayUtil.jinit_0(this); this }

ArrayUtil.jm_getInstance_0 <- function() {
        return(ArrayUtil.jstatic_instance())
}

ArrayUtil.jvm_copyOf_2 <- function(this, original, newLength) {
        return(JR.send(this, "jm_copyOfType_3", original, newLength, JR.className(original)))
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOf_2", ArrayUtil.jvm_copyOf_2)

ArrayUtil.jvm_copyOfType_3 <- function(this, original, newLength, newType) {
        copy <- JR.newArray(NULL, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfType_3", ArrayUtil.jvm_copyOfType_3)

ArrayUtil.jvm_copyOfbyte_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfbyte_2", ArrayUtil.jvm_copyOfbyte_2)

ArrayUtil.jvm_copyOfshort_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfshort_2", ArrayUtil.jvm_copyOfshort_2)

ArrayUtil.jvm_copyOfint_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfint_2", ArrayUtil.jvm_copyOfint_2)

ArrayUtil.jvm_copyOflong_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOflong_2", ArrayUtil.jvm_copyOflong_2)

ArrayUtil.jvm_copyOfchar_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfchar_2", ArrayUtil.jvm_copyOfchar_2)

ArrayUtil.jvm_copyOffloat_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOffloat_2", ArrayUtil.jvm_copyOffloat_2)

ArrayUtil.jvm_copyOfdouble_2 <- function(this, original, newLength) {
        copy <- JR.newArray(0, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfdouble_2", ArrayUtil.jvm_copyOfdouble_2)

ArrayUtil.jvm_copyOfboolean_2 <- function(this, original, newLength) {
        copy <- JR.newArray(FALSE, newLength)
        System.jm_arraycopy_5(original, 0, copy, 0, JR.send(this$mathUtil, "jm_min_2", JR.alength(original), newLength))
        return(copy)
}
JR.defineMethod(ArrayUtil.jclass, "jm_copyOfboolean_2", ArrayUtil.jvm_copyOfboolean_2)

ArrayUtil.jvm_reverse_1 <- function(this, intArray) {
        length <- JR.i32(JR.alength(intArray) - 1)
        temp <- 0
        size <- JR.idiv(length, 2)
        {
            index <- 0
            while (index <= size) {
            temp <- JR.aget(intArray, index)
            JR.aset(intArray, index, JR.aget(intArray, JR.i32(length - index)))
            JR.aset(intArray, JR.i32(length - index), temp)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ArrayUtil.jclass, "jm_reverse_1", ArrayUtil.jvm_reverse_1)

ArrayUtil.jvm_flip_3 <- function(this, intArray, width, height) {
        length <- JR.i32(height - 1)
        temp <- 0
        index <- 0
        rowIndex <- 0
        {
            y <- 0
            while (y <= JR.idiv(length, 2)) {
            {
                x <- 0
                while (x < width) {
                rowIndex <- (JR.imul((JR.i32(length - y)), width))
                index <- JR.i32(x + (JR.imul(y, width)))
                temp <- JR.aget(intArray, index)
                JR.aset(intArray, index, JR.aget(intArray, JR.i32(rowIndex + x)))
                JR.aset(intArray, JR.i32(rowIndex + x), temp)
                    x <- JR.i32(x + 1)
                }
            }
                y <- JR.i32(y + 1)
            }
        }
}
JR.defineMethod(ArrayUtil.jclass, "jm_flip_3", ArrayUtil.jvm_flip_3)

ArrayUtil.jvm_toStringFromTwoDimensionaArray_1 <- function(this, twoDimensionalIntArray) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        endIndex <- JR.alength(twoDimensionalIntArray)
        endIndex2 <- JR.alength(JR.aget(twoDimensionalIntArray, 0))
        {
            index <- 0
            while (index < endIndex) {
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "BRACE_OPEN"))
            {
                index2 <- 0
                while (index2 < endIndex2) {
                JR.send(stringBuffer, "jm_appendint_1", JR.aget(JR.aget(twoDimensionalIntArray, index), index2))
                JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
                    index2 <- JR.i32(index2 + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "BRACE_CLOSE"))
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "NEW_LINE"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ArrayUtil.jclass, "jm_toStringFromTwoDimensionaArray_1", ArrayUtil.jvm_toStringFromTwoDimensionaArray_1)

ArrayUtil.jvm_toStringFromObjectArray_1 <- function(this, objectArray) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(objectArray)) {
            JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.aget(objectArray, index)))
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ArrayUtil.jclass, "jm_toStringFromObjectArray_1", ArrayUtil.jvm_toStringFromObjectArray_1)

ArrayUtil.jvm_toStringFromByteArray_1 <- function(this, byteArray) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(byteArray)) {
            JR.send(stringBuffer, "jm_appendbyte_1", JR.aget(byteArray, index))
            JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(ArrayUtil.jclass, "jm_toStringFromByteArray_1", ArrayUtil.jvm_toStringFromByteArray_1)



