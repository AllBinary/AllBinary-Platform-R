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
# package org.allbinary.logic.math.permutations

OrderedObjectArrayPermutationUtil.jclass <- JR.newClass("OrderedObjectArrayPermutationUtil", function() JObject.jclass, function() list(),
    list(TOTAL_ITERATIONS_TABLE = NULL, FINISHED = NULL), FALSE)
OrderedObjectArrayPermutationUtil.jcell_instance <- NULL
OrderedObjectArrayPermutationUtil.jclinitDone <- FALSE
OrderedObjectArrayPermutationUtil.jclinit <- function() {
    if (!OrderedObjectArrayPermutationUtil.jclinitDone) {
        OrderedObjectArrayPermutationUtil.jclinitDone <<- TRUE
        OrderedObjectArrayPermutationUtil.jcell_instance <<- OrderedObjectArrayPermutationUtil.jnew_0()
    }
    invisible(NULL)
}
OrderedObjectArrayPermutationUtil.jstatic_instance <- function() { OrderedObjectArrayPermutationUtil.jclinit(); OrderedObjectArrayPermutationUtil.jcell_instance }
OrderedObjectArrayPermutationUtil.jsetstatic_instance <- function(jvalue) { OrderedObjectArrayPermutationUtil.jclinit(); OrderedObjectArrayPermutationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OrderedObjectArrayPermutationUtil.jfields <- function(this) {
    this$TOTAL_ITERATIONS_TABLE <- "Total Iterations: "
    this$FINISHED <- "\nFINISHED"
    invisible(NULL)
}

OrderedObjectArrayPermutationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderedObjectArrayPermutationUtil.jfields(this)
    invisible(this)
}
OrderedObjectArrayPermutationUtil.jnew_0 <- function() { this <- JR.newObject(OrderedObjectArrayPermutationUtil.jclass); OrderedObjectArrayPermutationUtil.jinit_0(this); this }

OrderedObjectArrayPermutationUtil.jm_getInstance_0 <- function() {
        return(OrderedObjectArrayPermutationUtil.jstatic_instance())
}

OrderedObjectArrayPermutationUtil.jvm_getNext_1 <- function(this, data) {
        length <- JR.alength(data)
        i <- JR.i32(length - 1)
        tsUtil <- TsUtil.jm_getInstance_0()
        while (JR.send(tsUtil, "jm_hashCode_1", JR.aget(data, JR.i32(i - 1))) >= JR.send(tsUtil, "jm_hashCode_1", JR.aget(data, i))) {
            i <- JR.i32(i - 1)
        }
        j <- length
        while (JR.send(tsUtil, "jm_hashCode_1", JR.aget(data, JR.i32(j - 1))) <= JR.send(tsUtil, "jm_hashCode_1", JR.aget(data, JR.i32(i - 1)))) {
            j <- JR.i32(j - 1)
        }
        JR.send(this, "jm_swap_3", data, JR.i32(i - 1), JR.i32(j - 1))
        i <- JR.i32(i + 1)
        j <- length
        while (i < j) {
            JR.send(this, "jm_swap_3", data, JR.i32(i - 1), JR.i32(j - 1))
            i <- JR.i32(i + 1)
            j <- JR.i32(j - 1)
        }
}
JR.defineMethod(OrderedObjectArrayPermutationUtil.jclass, "jm_getNext_1", OrderedObjectArrayPermutationUtil.jvm_getNext_1)

OrderedObjectArrayPermutationUtil.jvm_swap_3 <- function(this, data, a, b) {
        temp <- JR.aget(data, a)
        JR.aset(data, a, JR.aget(data, b))
        JR.aset(data, b, temp)
}
JR.defineMethod(OrderedObjectArrayPermutationUtil.jclass, "jm_swap_3", OrderedObjectArrayPermutationUtil.jvm_swap_3)

OrderedObjectArrayPermutationUtil.jvm_factorial_1 <- function(this, dataLength) {
        temp <- 1
        if (dataLength > 1) {
            {
                i <- 1
                while (i <= dataLength) {
                temp <- JR.i64(temp * (i))
                    i <- JR.i32(i + 1)
                }
            }
        }
        return(temp)
}
JR.defineMethod(OrderedObjectArrayPermutationUtil.jclass, "jm_factorial_1", OrderedObjectArrayPermutationUtil.jvm_factorial_1)

OrderedObjectArrayPermutationUtil.jvm_generate_2 <- function(this, data, visitor) {
        iterations <- JR.send(this, "jm_factorial_1", JR.alength(data))
        JR.print(JR.str(this$TOTAL_ITERATIONS_TABLE))
        JR.println(JR.str(iterations))
        {
            count <- 0
            while (count < JR.i64(iterations - 1)) {
            JR.send(this, "jm_getNext_1", data)
            JR.send(visitor, "jm_visit_1", this)
                count <- JR.i64(count + 1)
            }
        }
        JR.println(JR.str(this$FINISHED))
}
JR.defineMethod(OrderedObjectArrayPermutationUtil.jclass, "jm_generate_2", OrderedObjectArrayPermutationUtil.jvm_generate_2)

OrderedObjectArrayPermutationUtil.jm_main_1 <- function(args) {
        TOTAL <- 7
        data <- JR.newArray(NULL, TOTAL)
        {
            i <- 0
            while (i < TOTAL) {
            JR.aset(data, i, ComparableObject.jnew_0())
                i <- JR.i32(i + 1)
            }
        }
        Arrays.jm_sort_1(data)
        permutationVisitor <- ObjectPermutationVisitor.jnew_1(data)
        ORIGINAL_DATA_LABEL <- "Original Data: "
        JR.print(JR.str(ORIGINAL_DATA_LABEL))
        JR.send(permutationVisitor, "jm_visit_1", data)
        JR.send(OrderedObjectArrayPermutationUtil.jm_getInstance_0(), "jm_generate_2", data, permutationVisitor)
}



