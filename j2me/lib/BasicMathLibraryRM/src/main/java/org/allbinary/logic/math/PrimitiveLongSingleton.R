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

PrimitiveLongSingleton.jclass <- JR.newClass("PrimitiveLongSingleton", function() JObject.jclass, function() list(),
    list(UNK = NULL, NUMBER_ARRAY = NULL, NUMBER_CHAR_ARRAY = NULL, NUMBER_CHAR_ARRAYS = NULL, ZERO = NULL), FALSE)
PrimitiveLongSingleton.jcell_instance <- NULL
PrimitiveLongSingleton.jclinitDone <- FALSE
PrimitiveLongSingleton.jclinit <- function() {
    if (!PrimitiveLongSingleton.jclinitDone) {
        PrimitiveLongSingleton.jclinitDone <<- TRUE
        PrimitiveLongSingleton.jcell_instance <<- PrimitiveLongSingleton.jnew_0()
    }
    invisible(NULL)
}
PrimitiveLongSingleton.jstatic_instance <- function() { PrimitiveLongSingleton.jclinit(); PrimitiveLongSingleton.jcell_instance }
PrimitiveLongSingleton.jsetstatic_instance <- function(jvalue) { PrimitiveLongSingleton.jclinit(); PrimitiveLongSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

PrimitiveLongSingleton.jfields <- function(this) {
    this$UNK <- JR.arrayOf(numeric(0), utf8ToInt("U"), utf8ToInt("n"), utf8ToInt("k"))
    this$NUMBER_ARRAY <- JR.arrayOf(numeric(0), 0, 1, 2, 3, 4, 5, 6, 7, 8, 9)
    this$NUMBER_CHAR_ARRAY <- JR.arrayOf(numeric(0), utf8ToInt("0"), utf8ToInt("1"), utf8ToInt("2"), utf8ToInt("3"), utf8ToInt("4"), utf8ToInt("5"), utf8ToInt("6"), utf8ToInt("7"), utf8ToInt("8"), utf8ToInt("9"))
    this$NUMBER_CHAR_ARRAYS <- JR.arrayOf(list(), JR.arrayOf(numeric(0), utf8ToInt("0")), JR.arrayOf(numeric(0), utf8ToInt("1")), JR.arrayOf(numeric(0), utf8ToInt("2")), JR.arrayOf(numeric(0), utf8ToInt("3")), JR.arrayOf(numeric(0), utf8ToInt("4")), JR.arrayOf(numeric(0), utf8ToInt("5")), JR.arrayOf(numeric(0), utf8ToInt("6")), JR.arrayOf(numeric(0), utf8ToInt("7")), JR.arrayOf(numeric(0), utf8ToInt("8")), JR.arrayOf(numeric(0), utf8ToInt("9")))
    this$ZERO <- JR.arrayOf(numeric(0), JR.aget(this$NUMBER_CHAR_ARRAY, 0))
    invisible(NULL)
}
PrimitiveLongSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PrimitiveLongSingleton.jfields(this)
    invisible(this)
}
PrimitiveLongSingleton.jnew_0 <- function() { this <- JR.newObject(PrimitiveLongSingleton.jclass); PrimitiveLongSingleton.jinit_0(this); this }

PrimitiveLongSingleton.jm_getInstance_0 <- function() {
        return(PrimitiveLongSingleton.jstatic_instance())
}

PrimitiveLongSingleton.jvm_getNumberFromChar_1 <- function(this, numberAsChar) {
        size <- JR.alength(this$NUMBER_CHAR_ARRAY)
        {
            index <- 0
            while (index < size) {
            if (JR.aget(this$NUMBER_CHAR_ARRAY, index) == numberAsChar) {
                return(JR.aget(this$NUMBER_ARRAY, index))
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "numberAsChar was not in array: "), "jm_appendchar_1", numberAsChar))))
}
JR.defineMethod(PrimitiveLongSingleton.jclass, "jm_getNumberFromChar_1", PrimitiveLongSingleton.jvm_getNumberFromChar_1)



