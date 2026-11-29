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
# package org.allbinary.util

BasicArrayListUtil.jclass <- JR.newClass("BasicArrayListUtil", function() JObject.jclass, function() list(),
    list(NULL_ARRAY_OF_ARRAY = NULL, myRandomFactory = NULL, immutableInstance = NULL), FALSE)
BasicArrayListUtil.jcell_instance <- NULL
BasicArrayListUtil.jclinitDone <- FALSE
BasicArrayListUtil.jclinit <- function() {
    if (!BasicArrayListUtil.jclinitDone) {
        BasicArrayListUtil.jclinitDone <<- TRUE
        BasicArrayListUtil.jcell_instance <<- BasicArrayListUtil.jnew_0()
    }
    invisible(NULL)
}
BasicArrayListUtil.jstatic_instance <- function() { BasicArrayListUtil.jclinit(); BasicArrayListUtil.jcell_instance }
BasicArrayListUtil.jsetstatic_instance <- function(jvalue) { BasicArrayListUtil.jclinit(); BasicArrayListUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicArrayListUtil.jfields <- function(this) {
    this$NULL_ARRAY_OF_ARRAY <- JR.newArray(NULL, 0, 0)
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    this$immutableInstance <- ImmutableBasicArrayList.jnew_2("Immutable", 0)
    invisible(NULL)
}
BasicArrayListUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicArrayListUtil.jfields(this)
    invisible(this)
}
BasicArrayListUtil.jnew_0 <- function() { this <- JR.newObject(BasicArrayListUtil.jclass); BasicArrayListUtil.jinit_0(this); this }

BasicArrayListUtil.jm_getInstance_0 <- function() {
        return(BasicArrayListUtil.jstatic_instance())
}

BasicArrayListUtil.jvm_getRandom_1 <- function(this, list) {
        i_random <- JR.send(this, "jm_getRandomIndex_1", list)
        return(JR.aget(JR.get(list, "objectArray"), i_random))
}
JR.defineMethod(BasicArrayListUtil.jclass, "jm_getRandom_1", BasicArrayListUtil.jvm_getRandom_1)

BasicArrayListUtil.jvm_getRandomIndex_1 <- function(this, list) {
        return(JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", JR.send(list, "jm_size_0")))
}
JR.defineMethod(BasicArrayListUtil.jclass, "jm_getRandomIndex_1", BasicArrayListUtil.jvm_getRandomIndex_1)

BasicArrayListUtil.jvm_reverse_1 <- function(this, list) {
        lastMinusOneIndex <- JR.i32(JR.send(list, "jm_size_0") - 2)
        temp <- NULL
        size <- JR.idiv(lastMinusOneIndex, 2)
        secondSwapIndex <- 0
        {
            index <- 0
            while (index <= size) {
            secondSwapIndex <- JR.i32(lastMinusOneIndex - index)
            temp <- JR.send(list, "jm_removeAt_1", index)
            JR.send(list, "jm_addAt_2", index, JR.send(list, "jm_removeAt_1", secondSwapIndex))
            JR.send(list, "jm_addAt_2", JR.i32(secondSwapIndex + 1), temp)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasicArrayListUtil.jclass, "jm_reverse_1", BasicArrayListUtil.jvm_reverse_1)

BasicArrayListUtil.jvm_log_1 <- function(this, list) {
        S_LABEL <- " s: "
        size <- JR.send(list, "jm_size_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", size)
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            usedList <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(stringBuffer, "jm_append_1", S_LABEL)
            JR.send(stringBuffer, "jm_appendint_1", JR.send(usedList, "jm_size_0"))
                index <- JR.i32(index - 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicArrayListUtil.jclass, "jm_log_1", BasicArrayListUtil.jvm_log_1)

BasicArrayListUtil.jvm_getImmutableInstance_0 <- function(this) {
        return(this$immutableInstance)
}
JR.defineMethod(BasicArrayListUtil.jclass, "jm_getImmutableInstance_0", BasicArrayListUtil.jvm_getImmutableInstance_0)

BasicArrayListUtil.jm_main_1 <- function(args) {
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        list <- BasicArrayListD.jnew_0()
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "ONE"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "TWO"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "THREE"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "FOUR"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "FIVE"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "SIX"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "SEVEN"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "EIGHT"))
        JR.send(list, "jm_add_1", JR.get(commonPhoneStrings, "NINE"))
        JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_reverse_1", list)
        JR.println(JR.str(JR.toString(list)))
}



