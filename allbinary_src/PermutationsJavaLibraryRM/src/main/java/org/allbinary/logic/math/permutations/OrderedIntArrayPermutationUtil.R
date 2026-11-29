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

OrderedIntArrayPermutationUtil.jclass <- JR.newClass("OrderedIntArrayPermutationUtil", function() JObject.jclass, function() list(),
    list(TOTAL_ITERATIONS_TABLE = NULL, FINISHED = NULL), FALSE)
OrderedIntArrayPermutationUtil.jcell_instance <- NULL
OrderedIntArrayPermutationUtil.jclinitDone <- FALSE
OrderedIntArrayPermutationUtil.jclinit <- function() {
    if (!OrderedIntArrayPermutationUtil.jclinitDone) {
        OrderedIntArrayPermutationUtil.jclinitDone <<- TRUE
        OrderedIntArrayPermutationUtil.jcell_instance <<- OrderedIntArrayPermutationUtil.jnew_0()
    }
    invisible(NULL)
}
OrderedIntArrayPermutationUtil.jstatic_instance <- function() { OrderedIntArrayPermutationUtil.jclinit(); OrderedIntArrayPermutationUtil.jcell_instance }
OrderedIntArrayPermutationUtil.jsetstatic_instance <- function(jvalue) { OrderedIntArrayPermutationUtil.jclinit(); OrderedIntArrayPermutationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OrderedIntArrayPermutationUtil.jfields <- function(this) {
    this$TOTAL_ITERATIONS_TABLE <- "Total Iterations: "
    this$FINISHED <- "\nFINISHED"
    invisible(NULL)
}

OrderedIntArrayPermutationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderedIntArrayPermutationUtil.jfields(this)
    invisible(this)
}
OrderedIntArrayPermutationUtil.jnew_0 <- function() { this <- JR.newObject(OrderedIntArrayPermutationUtil.jclass); OrderedIntArrayPermutationUtil.jinit_0(this); this }

OrderedIntArrayPermutationUtil.jm_getInstance_0 <- function() {
        return(OrderedIntArrayPermutationUtil.jstatic_instance())
}

OrderedIntArrayPermutationUtil.jvm_getNext_1 <- function(this, data) {
        length <- JR.alength(data)
        i <- JR.i32(length - 1)
        while (JR.aget(data, JR.i32(i - 1)) >= JR.aget(data, i)) {
            i <- JR.i32(i - 1)
        }
        j <- length
        while (JR.aget(data, JR.i32(j - 1)) <= JR.aget(data, JR.i32(i - 1))) {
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
JR.defineMethod(OrderedIntArrayPermutationUtil.jclass, "jm_getNext_1", OrderedIntArrayPermutationUtil.jvm_getNext_1)

OrderedIntArrayPermutationUtil.jvm_swap_3 <- function(this, data, a, b) {
        temp <- JR.aget(data, a)
        JR.aset(data, a, JR.aget(data, b))
        JR.aset(data, b, temp)
}
JR.defineMethod(OrderedIntArrayPermutationUtil.jclass, "jm_swap_3", OrderedIntArrayPermutationUtil.jvm_swap_3)

OrderedIntArrayPermutationUtil.jvm_factorial_1 <- function(this, dataLength) {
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
JR.defineMethod(OrderedIntArrayPermutationUtil.jclass, "jm_factorial_1", OrderedIntArrayPermutationUtil.jvm_factorial_1)

OrderedIntArrayPermutationUtil.jvm_generate_2 <- function(this, data, visitor) {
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
JR.defineMethod(OrderedIntArrayPermutationUtil.jclass, "jm_generate_2", OrderedIntArrayPermutationUtil.jvm_generate_2)

OrderedIntArrayPermutationUtil.jm_main_1 <- function(args) {
        TOTAL <- 3
        data <- JR.newArray(0, TOTAL)
        {
            i <- 0
            while (i < TOTAL) {
            JR.aset(data, i, i)
                i <- JR.i32(i + 1)
            }
        }
        permutationVisitor <- IntPermutationVisitor.jnew_1(data)
        ORIGINAL_DATA_LABEL <- "Original Data: "
        JR.print(JR.str(ORIGINAL_DATA_LABEL))
        JR.send(permutationVisitor, "jm_print_2", data, StringMaker.jnew_0())
        JR.send(OrderedIntArrayPermutationUtil.jm_getInstance_0(), "jm_generate_2", data, permutationVisitor)
}



