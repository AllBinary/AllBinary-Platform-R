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
# package org.allbinary.logic.system.security.crypt

DatabaseEncoder.jclass <- JR.newClass("DatabaseEncoder", function() JObject.jclass, function() list(),
    list(), FALSE)
DatabaseEncoder.jclinitDone <- FALSE
DatabaseEncoder.jclinit <- function() {
    if (!DatabaseEncoder.jclinitDone) {
        DatabaseEncoder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DatabaseEncoder.jfields <- function(this) {
    invisible(NULL)
}

DatabaseEncoder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DatabaseEncoder.jfields(this)
    invisible(this)
}
DatabaseEncoder.jnew_0 <- function() { this <- JR.newObject(DatabaseEncoder.jclass); DatabaseEncoder.jinit_0(this); this }

DatabaseEncoder.jm_encode_1 <- function(value) {
        jcaught1 <- tryCatch({
            array <- value
            stringBuffer <- StringMaker.jnew_0()
            {
                index <- 0
                while (index < JR.alength(array)) {
                JR.send(stringBuffer, "jm_append_1", JR.toString(JR.aget(array, index)))
                if (index < JR.i32(JR.alength(array) - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putOE_4(JR.get(commonStrings, "EXCEPTION"), "DatabaseEncoder", "decode", e)
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            } else JR.throw(jcaught1)
        }
}

DatabaseEncoder.jm_decode_1 <- function(value) {
        jcaught1 <- tryCatch({
            tokenizer <- Tokenizer.jnew_1(JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            vector <- JR.send(tokenizer, "jm_getTokensFromString_2", value, BasicArrayListD.jnew_0())
            size <- JR.send(vector, "jm_size_0")
            decode <- JR.newArray(0, size)
            byteOfData <- NULL
            {
                index <- 0
                while (index < size) {
                byteOfData <- JR.aget(JR.get(vector, "objectArray"), index)
                JR.aset(decode, index, Byte.jm_parseByte_1(byteOfData))
                    index <- JR.i32(index + 1)
                }
            }
            return(decode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            PreLogUtil.jm_putSE_4(JR.get(commonStrings, "EXCEPTION"), "DatabaseEncoder", "decode", e)
            return(JR.get(NullUtil.jm_getInstance_0(), "NULL_BYTE_ARRAY"))
            } else JR.throw(jcaught1)
        }
}



