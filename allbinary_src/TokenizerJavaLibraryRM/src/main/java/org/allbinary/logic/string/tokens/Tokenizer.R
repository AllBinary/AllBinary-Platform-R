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
# package org.allbinary.logic.string.tokens

Tokenizer.jclass <- JR.newClass("Tokenizer", function() JObject.jclass, function() list(),
    list(sep = NULL, endSep = NULL), FALSE)
Tokenizer.jclinitDone <- FALSE
Tokenizer.jclinit <- function() {
    if (!Tokenizer.jclinitDone) {
        Tokenizer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Tokenizer.jfields <- function(this) {
    invisible(NULL)
    this$endSep <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

Tokenizer.jinit_1 <- function(this, sep) {
    JObject.jinit_0(this)
    Tokenizer.jfields(this)
        if (JR.send(TsUtil.jm_getInstance_0(), "jm_compareTo_2", sep, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) == 0) {
            JR.throw(Exception.jnew_1("Sep provided is not valid"))
        }
        this$sep <- sep
    invisible(this)
}
Tokenizer.jnew_1 <- function(jp1) { this <- JR.newObject(Tokenizer.jclass); Tokenizer.jinit_1(this, jp1); this }

Tokenizer.jvm_setSep_1 <- function(this, sep) {
        this$sep <- sep
}
JR.defineMethod(Tokenizer.jclass, "jm_setSep_1", Tokenizer.jvm_setSep_1)

Tokenizer.jvm_setEndSep_1 <- function(this, endSep) {
        this$endSep <- endSep
}
JR.defineMethod(Tokenizer.jclass, "jm_setEndSep_1", Tokenizer.jvm_setEndSep_1)

Tokenizer.jvm_getInsideSep_1 <- function(this, string) {
        tokenList <- BasicArrayListD.jnew_0()
        index <- 0
        size <- JR.length(string)
        while (index < size) {
            index <- JR.indexOf(string, this$sep, index)
            if (index != JR.i32(-1)) {
                end <- JR.indexOf(string, this$endSep, JR.i32(index + JR.length(this$sep)))
                if (end != JR.i32(-1)) {
                    JR.send(tokenList, "jm_add_1", JR.substring(string, JR.i32(index + JR.length(this$sep)), JR.i32(end - (JR.i32(JR.length(this$endSep) - 1)))))
                    index <- JR.i32(end + JR.length(this$endSep))
                } else {
                    invisible(NULL)
                }
            } else {
                break
            }
        }
        return(tokenList)
}
JR.defineMethod(Tokenizer.jclass, "jm_getInsideSep_1", Tokenizer.jvm_getInsideSep_1)

Tokenizer.jvm_getTokensFromString_2 <- function(this, string, tokenVector) {
        index <- 0
        end <- 0
        while (index < JR.length(string)) {
            end <- JR.indexOf(string, this$sep, index)
            if (end != JR.i32(-1)) {
                JR.send(tokenVector, "jm_add_1", JR.substring(string, index, end))
                index <- JR.i32(end + JR.length(this$sep))
            } else {
                JR.send(tokenVector, "jm_add_1", JR.substring(string, index, JR.length(string)))
                break
            }
        }
        return(tokenVector)
}
JR.defineMethod(Tokenizer.jclass, "jm_getTokensFromString_2", Tokenizer.jvm_getTokensFromString_2)

Tokenizer.jvm_getTokens_1 <- function(this, stringVector) {
        tokenHashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        string <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        end <- 0
        size <- JR.send(stringVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            string <- JR.aget(JR.get(stringVector, "objectArray"), index)
            end <- JR.indexOf(string, this$sep)
            if (end >= 0) {
                JR.send(tokenHashtable, "jm_put_2", JR.substring(string, 0, end), JR.substring(string, JR.i32(end + 1), JR.length(string)))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(tokenHashtable)
}
JR.defineMethod(Tokenizer.jclass, "jm_getTokens_1", Tokenizer.jvm_getTokens_1)



