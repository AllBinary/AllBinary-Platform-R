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
# package org.allbinary.logic.java.byteutil

ByteUtil.jclass <- JR.newClass("ByteUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ByteUtil.jcell_instance <- NULL
ByteUtil.jclinitDone <- FALSE
ByteUtil.jclinit <- function() {
    if (!ByteUtil.jclinitDone) {
        ByteUtil.jclinitDone <<- TRUE
        ByteUtil.jcell_instance <<- ByteUtil.jnew_0()
    }
    invisible(NULL)
}
ByteUtil.jstatic_instance <- function() { ByteUtil.jclinit(); ByteUtil.jcell_instance }
ByteUtil.jsetstatic_instance <- function(jvalue) { ByteUtil.jclinit(); ByteUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ByteUtil.jfields <- function(this) {
    invisible(NULL)
}

ByteUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ByteUtil.jfields(this)
    invisible(this)
}
ByteUtil.jnew_0 <- function() { this <- JR.newObject(ByteUtil.jclass); ByteUtil.jinit_0(this); this }

ByteUtil.jm_getInstance_0 <- function() {
        return(ByteUtil.jstatic_instance())
}

ByteUtil.jvm_xor_2 <- function(this, array, mask) {
        bytes <- JR.newArray(0, JR.alength(array))
        size <- JR.alength(array)
        index <- 0
        currentByte <- 0
        while (index < size) {
            currentByte <- JR.aget(array, index)
            JR.aset(bytes, index, JR.i8((JR.bxor(currentByte, mask))))
            index <- JR.i32(index + 1)
        }
        return(bytes)
}
JR.defineMethod(ByteUtil.jclass, "jm_xor_2", ByteUtil.jvm_xor_2)

ByteUtil.jvm_not_1 <- function(this, array) {
        bytes <- JR.newArray(0, JR.alength(array))
        size <- JR.alength(array)
        index <- 0
        while (index < size) {
            JR.aset(bytes, index, JR.i8(JR.bnot(JR.aget(array, index))))
            index <- JR.i32(index + 1)
        }
        return(bytes)
}
JR.defineMethod(ByteUtil.jclass, "jm_not_1", ByteUtil.jvm_not_1)

ByteUtil.jvm_xorByte_2 <- function(this, array, index) {
        mask <- 0
        if (index == 0) {
            mask <- 1
        }
        if (index == 1) {
            mask <- 2
        }
        if (index == 2) {
            mask <- 4
        }
        if (index == 3) {
            mask <- 8
        }
        if (index == 4) {
            mask <- 16
        }
        if (index == 5) {
            mask <- 32
        }
        if (index == 6) {
            mask <- 64
        }
        if (index == 7) {
            mask <- JR.i8(JR.i32(-127))
        }
        return(JR.send(this, "jm_xor_2", array, mask))
}
JR.defineMethod(ByteUtil.jclass, "jm_xorByte_2", ByteUtil.jvm_xorByte_2)

ByteUtil.jvm_compare_2 <- function(this, newByteArray, oldByteArray) {
        if (JR.alength(newByteArray) != JR.alength(oldByteArray)) {
            return(FALSE)
        } else {
            invisible(NULL)
        }
        size <- JR.alength(newByteArray)
        {
            index <- 0
            while (index < size) {
            if (JR.aget(newByteArray, index) != JR.aget(oldByteArray, index)) {
                return(FALSE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(ByteUtil.jclass, "jm_compare_2", ByteUtil.jvm_compare_2)

ByteUtil.jvm_compareWithStats_4 <- function(this, newByteArray, newSize, oldByteArray, stats) {
        if (newSize != JR.alength(oldByteArray)) {
            JR.aset(stats, 0, JR.i32(-1))
            JR.aset(stats, 2, newSize)
            JR.aset(stats, 3, JR.alength(oldByteArray))
            return(FALSE)
        } else {
            JR.aset(stats, 0, newSize)
        }
        JR.aset(stats, 1, 0)
        size <- newSize
        {
            index <- 0
            while (index < size) {
            if (JR.aget(newByteArray, index) != JR.aget(oldByteArray, index)) {
                return(FALSE)
            }
            JR.aset(stats, 1, JR.i32(JR.aget(stats, 1) + 1))
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(ByteUtil.jclass, "jm_compareWithStats_4", ByteUtil.jvm_compareWithStats_4)



