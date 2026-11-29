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
# package org.allbinary.game.rand

#Do not use in client code for money related things.
MyRandomFactory.jclass <- JR.newClass("MyRandomFactory", function() JObject.jclass, function() list(),
    list(mathUtil = NULL, rand = NULL), FALSE)
MyRandomFactory.jcell_instance <- NULL
MyRandomFactory.jclinitDone <- FALSE
MyRandomFactory.jclinit <- function() {
    if (!MyRandomFactory.jclinitDone) {
        MyRandomFactory.jclinitDone <<- TRUE
        MyRandomFactory.jcell_instance <<- MyRandomFactory.jnew_0()
    }
    invisible(NULL)
}
MyRandomFactory.jstatic_instance <- function() { MyRandomFactory.jclinit(); MyRandomFactory.jcell_instance }
MyRandomFactory.jsetstatic_instance <- function(jvalue) { MyRandomFactory.jclinit(); MyRandomFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MyRandomFactory.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

MyRandomFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MyRandomFactory.jfields(this)
        this$rand <- Random.jnew_1(System.jm_currentTimeMillis_0())
    invisible(this)
}
MyRandomFactory.jnew_0 <- function() { this <- JR.newObject(MyRandomFactory.jclass); MyRandomFactory.jinit_0(this); this }

MyRandomFactory.jm_getInstance_0 <- function() {
        return(MyRandomFactory.jstatic_instance())
}

MyRandomFactory.jvm_setSeed_1 <- function(this, seed) {
        this$rand <- Random.jnew_1(seed)
}
JR.defineMethod(MyRandomFactory.jclass, "jm_setSeed_1", MyRandomFactory.jvm_setSeed_1)

MyRandomFactory.jvm_getNextInt_1 <- function(this, range) {
        div <- JR.i32((JR.idiv(Integer.jstatic_MAX_VALUE(), range)) + 1)
        return((JR.idiv(JR.send(this$rand, "jm_nextInt_0"), div)))
}
JR.defineMethod(MyRandomFactory.jclass, "jm_getNextInt_1", MyRandomFactory.jvm_getNextInt_1)

MyRandomFactory.jvm_getAbsoluteNextInt_1 <- function(this, range) {
        return(JR.send(this$mathUtil, "jm_abs_1", JR.send(this, "jm_getNextInt_1", range)))
}
JR.defineMethod(MyRandomFactory.jclass, "jm_getAbsoluteNextInt_1", MyRandomFactory.jvm_getAbsoluteNextInt_1)

MyRandomFactory.jvm_getAbsoluteNextIntAllowZero_1 <- function(this, range) {
        if (range == 0) {
            return(0)
        } else {
            return(JR.send(this$mathUtil, "jm_abs_1", JR.send(this, "jm_getNextInt_1", range)))
        }
}
JR.defineMethod(MyRandomFactory.jclass, "jm_getAbsoluteNextIntAllowZero_1", MyRandomFactory.jvm_getAbsoluteNextIntAllowZero_1)

MyRandomFactory.jvm_shuffle_1 <- function(this, intArray) {
        JR.send(this, "jm_shuffleTotal_2", intArray, JR.imul(JR.alength(intArray), 7))
}
JR.defineMethod(MyRandomFactory.jclass, "jm_shuffle_1", MyRandomFactory.jvm_shuffle_1)

MyRandomFactory.jvm_shuffleTotal_2 <- function(this, intArray, shuffleTotal) {
        size <- JR.alength(intArray)
        randomIndex <- 0
        randomIndex2 <- 0
        value <- 0
        {
            index <- 0
            while (index < shuffleTotal) {
            randomIndex <- JR.send(this, "jm_getAbsoluteNextIntAllowZero_1", size)
            randomIndex2 <- JR.send(this, "jm_getAbsoluteNextIntAllowZero_1", size)
            value <- JR.aget(intArray, randomIndex)
            JR.aset(intArray, randomIndex, JR.aget(intArray, randomIndex2))
            JR.aset(intArray, randomIndex2, value)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(MyRandomFactory.jclass, "jm_shuffleTotal_2", MyRandomFactory.jvm_shuffleTotal_2)

MyRandomFactory.jvm_shuffle2_2 <- function(this, intArray, intArray2) {
        JR.send(this, "jm_shuffle2Total_3", intArray, intArray2, JR.imul(JR.alength(intArray), 7))
}
JR.defineMethod(MyRandomFactory.jclass, "jm_shuffle2_2", MyRandomFactory.jvm_shuffle2_2)

MyRandomFactory.jvm_shuffle2Total_3 <- function(this, intArray, intArray2, shuffleTotal) {
        size <- JR.alength(intArray)
        randomIndex <- 0
        randomIndex2 <- 0
        value <- 0
        value2 <- 0
        {
            index <- 0
            while (index < shuffleTotal) {
            randomIndex <- JR.send(this, "jm_getAbsoluteNextIntAllowZero_1", size)
            randomIndex2 <- JR.send(this, "jm_getAbsoluteNextIntAllowZero_1", size)
            value <- JR.aget(intArray, randomIndex)
            value2 <- JR.aget(intArray2, randomIndex)
            JR.aset(intArray, randomIndex, JR.aget(intArray, randomIndex2))
            JR.aset(intArray, randomIndex2, value)
            JR.aset(intArray2, randomIndex, JR.aget(intArray2, randomIndex2))
            JR.aset(intArray2, randomIndex2, value2)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(MyRandomFactory.jclass, "jm_shuffle2Total_3", MyRandomFactory.jvm_shuffle2Total_3)

MyRandomFactory.jm_main_1 <- function(args) {
        randomFactory <- MyRandomFactory.jm_getInstance_0()
        stringBuilder <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        size2 <- 100
        {
            index <- 0
            while (index < size2) {
            JR.send(JR.send(stringBuilder, "jm_appendint_1", JR.send(randomFactory, "jm_getAbsoluteNextInt_1", 3)), "jm_append_1", JR.get(commonSeps, "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
        JR.send(stringBuilder, "jm_delete_2", 0, JR.send(stringBuilder, "jm_length_0"))
        intArray <- JR.newArray(0, 52)
        intArray2 <- JR.newArray(0, 52)
        size <- JR.alength(intArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(intArray, index, index)
            JR.aset(intArray2, index, index)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(randomFactory, "jm_shuffle2_2", intArray, intArray2)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.send(stringBuilder, "jm_appendint_1", JR.aget(intArray, index)), "jm_append_1", JR.get(commonSeps, "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
        JR.send(stringBuilder, "jm_delete_2", 0, JR.send(stringBuilder, "jm_length_0"))
        {
            index <- 0
            while (index < size) {
            JR.send(JR.send(stringBuilder, "jm_appendint_1", JR.aget(intArray2, index)), "jm_append_1", JR.get(commonSeps, "COMMA"))
                index <- JR.i32(index + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
        found <- FALSE
        {
            index <- 0
            while (index < size) {
            found <- FALSE
            {
                index2 <- 0
                while (index2 < size) {
                if (JR.aget(intArray, index2) == index) {
                    found <- TRUE
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
            if (!found) {
                JR.throw(RuntimeException.jnew_0())
            }
                index <- JR.i32(index + 1)
            }
        }
}



