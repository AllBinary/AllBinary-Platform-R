# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.io.file

SimpleFileUtil.jclass <- JR.newClass("SimpleFileUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, NULL_WRITER = NULL, NULL_READER = NULL, commonStrings = NULL, nullUtil = NULL, streamUtil = NULL), FALSE)
SimpleFileUtil.jcell_instance <- NULL
SimpleFileUtil.jclinitDone <- FALSE
SimpleFileUtil.jclinit <- function() {
    if (!SimpleFileUtil.jclinitDone) {
        SimpleFileUtil.jclinitDone <<- TRUE
        SimpleFileUtil.jcell_instance <<- SimpleFileUtil.jnew_0()
    }
    invisible(NULL)
}
SimpleFileUtil.jstatic_instance <- function() { SimpleFileUtil.jclinit(); SimpleFileUtil.jcell_instance }
SimpleFileUtil.jsetstatic_instance <- function(jvalue) { SimpleFileUtil.jclinit(); SimpleFileUtil.jcell_instance <<- jvalue; invisible(jvalue) }

SimpleFileUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NULL_WRITER <- SimpleFileUtil.jm_nullWriter_0()
    this$NULL_READER <- SimpleFileUtil.jm_nullReader_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$nullUtil <- NullUtil.jm_getInstance_0()
    this$streamUtil <- StreamUtil.jm_getInstance_0()
    invisible(NULL)
}
SimpleFileUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SimpleFileUtil.jfields(this)
    invisible(this)
}
SimpleFileUtil.jnew_0 <- function() { this <- JR.newObject(SimpleFileUtil.jclass); SimpleFileUtil.jinit_0(this); this }

SimpleFileUtil.jm_getInstance_0 <- function() {
        return(SimpleFileUtil.jstatic_instance())
}

SimpleFileUtil.jm_nullOutputStream_0 <- function() {
        return(NullOutputStream.jstatic_NULL_OUTPUT_STREAM())
}

SimpleFileUtil.jm_nullWriter_0 <- function() {
        return(NullWriter.jstatic_NULL_WRITER())
}

SimpleFileUtil.jm_nullReader_0 <- function() {
        return(NullReader.jstatic_NULL_READER())
}

SimpleFileUtil.jvm_loadFileAsList_3 <- function(this, inputStream, max, byteArray1) {
        return(JR.send(this, "jm_loadFileAsListReturnLine_4", inputStream, max, byteArray1, 0))
}
JR.defineMethod(SimpleFileUtil.jclass, "jm_loadFileAsList_3", SimpleFileUtil.jvm_loadFileAsList_3)

SimpleFileUtil.jvm_loadFileAsListReturnLine_4 <- function(this, inputStream, max, byteArray1, includeReturnLine) {
        stringList <- BasicArrayListD.jnew_0()
        if (is.null(inputStream)) {
            return(stringList)
        }
        byteArray <- JR.get(this$nullUtil, "NULL_BYTE_ARRAY")
        jcaught1 <- tryCatch({
            outputStream2 <- ByteArrayOutputStream.jnew_1(max)
            byteArray <- JR.send(this$streamUtil, "jm_getByteArray_3", inputStream, outputStream2, byteArray1)
            JR.send(this$streamUtil, "jm_close_1", inputStream)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$streamUtil, "jm_close_1", inputStream)
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            } else JR.throw(jcaught1)
        }
        if (is.null(byteArray)) {
            return(stringList)
        }
        size <- JR.alength(byteArray)
        index <- 0
        startIndex <- 0
        returnLine <- 0
        while (index < size) {
            startIndex <- index
            while (index < JR.i32(size - 1) && JR.aget(byteArray, index) != JR.i8(10)) {
                index <- JR.i32(index + 1)
            }
            if (includeReturnLine == 0) {
                if (index > 0 && JR.aget(byteArray, JR.i32(index - 1)) == JR.i8(13)) {
                    returnLine <- 1
                } else {
                    returnLine <- 0
                }
            }
            s <- JR.newString(byteArray, startIndex, (JR.i32(JR.i32(JR.i32(index + includeReturnLine) - returnLine) - startIndex)))
            JR.send(stringList, "jm_add_1", s)
            index <- JR.i32(index + 1)
        }
        return(stringList)
}
JR.defineMethod(SimpleFileUtil.jclass, "jm_loadFileAsListReturnLine_4", SimpleFileUtil.jvm_loadFileAsListReturnLine_4)

SimpleFileUtil.jvm_createStringFromArrayOfStrings_1 <- function(this, stringArray) {
        stringMaker <- StringMaker.jnew_0()
        size <- JR.alength(stringArray)
        {
            index <- 0
            while (index < size) {
            JR.send(stringMaker, "jm_append_1", JR.aget(stringArray, index))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringMaker))
}
JR.defineMethod(SimpleFileUtil.jclass, "jm_createStringFromArrayOfStrings_1", SimpleFileUtil.jvm_createStringFromArrayOfStrings_1)



