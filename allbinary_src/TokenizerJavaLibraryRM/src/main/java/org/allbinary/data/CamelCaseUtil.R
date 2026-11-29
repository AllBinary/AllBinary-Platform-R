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
# package org.allbinary.data

CamelCaseUtil.jclass <- JR.newClass("CamelCaseUtil", function() JObject.jclass, function() list(),
    list(commonSeps = NULL), FALSE)
CamelCaseUtil.jcell_instance <- NULL
CamelCaseUtil.jclinitDone <- FALSE
CamelCaseUtil.jclinit <- function() {
    if (!CamelCaseUtil.jclinitDone) {
        CamelCaseUtil.jclinitDone <<- TRUE
        CamelCaseUtil.jcell_instance <<- CamelCaseUtil.jnew_0()
    }
    invisible(NULL)
}
CamelCaseUtil.jstatic_instance <- function() { CamelCaseUtil.jclinit(); CamelCaseUtil.jcell_instance }
CamelCaseUtil.jsetstatic_instance <- function(jvalue) { CamelCaseUtil.jclinit(); CamelCaseUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CamelCaseUtil.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    invisible(NULL)
}
CamelCaseUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CamelCaseUtil.jfields(this)
    invisible(this)
}
CamelCaseUtil.jnew_0 <- function() { this <- JR.newObject(CamelCaseUtil.jclass); CamelCaseUtil.jinit_0(this); this }

CamelCaseUtil.jm_getInstance_0 <- function() {
        return(CamelCaseUtil.jstatic_instance())
}

CamelCaseUtil.jvm_getAsCamelCase_2 <- function(this, string, stringBuilder) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        JR.send(stringBuilder, "jm_delete_2", 0, JR.send(stringBuilder, "jm_length_0"))
        list <- BasicArrayListD.jnew_0()
        tokenizer <- Tokenizer.jnew_1(JR.get(this$commonSeps, "UNDERSCORE"))
        JR.send(tokenizer, "jm_getTokensFromString_2", string, list)
        size <- JR.send(list, "jm_size_0")
        word <- NULL
        {
            i <- 0
            while (i < size) {
            word <- JR.send(list, "jm_get_1", i)
            word <- (if (JR.send(stringValidationUtil, "jm_isEmpty_1", word)) word else JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_appendchar_1", Character.jm_toUpperCase_1(JR.charAt(word, 0))), "jm_append_1", JR.toLowerCase(JR.substring(word, 1)))))
            JR.send(stringBuilder, "jm_append_1", word)
                i <- JR.i32(i + 1)
            }
        }
        return(JR.toString(stringBuilder))
}
JR.defineMethod(CamelCaseUtil.jclass, "jm_getAsCamelCase_2", CamelCaseUtil.jvm_getAsCamelCase_2)



