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
# package org.allbinary.logic.io

LineReader.jclass <- JR.newClass("LineReader", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, fileName = NULL, string = NULL, index = 0, idFile = NULL, idData = NULL), FALSE)
LineReader.jclinitDone <- FALSE
LineReader.jclinit <- function() {
    if (!LineReader.jclinitDone) {
        LineReader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LineReader.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$index <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LineReader.jinit_1 <- function(this, fileName) {
    JObject.jinit_0(this)
    LineReader.jfields(this)
        jcaught1 <- tryCatch({
            bytes <- JR.newArray(0, 100000)
            this$fileName <- fileName
            this$idFile <- AbFileInputStream.jnew_1(fileName)
            JR.send(this$idFile, "jm_read_1", bytes)
            this$string <- JR.newString(bytes)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat("File: ", JR.str(fileName)), this, "LineReader", e)
            {
                invisible(NULL)
            }
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
LineReader.jnew_1 <- function(jp1) { this <- JR.newObject(LineReader.jclass); LineReader.jinit_1(this, jp1); this }

LineReader.jvm_hasNext_0 <- function(this) {
        jcaught1 <- tryCatch({
            nextIndex <- JR.indexOf(this$string, JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"), this$index)
            if (nextIndex == JR.i32(-1)) {
                return(FALSE)
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "hasNext", e)
            {
                invisible(NULL)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LineReader.jclass, "jm_hasNext_0", LineReader.jvm_hasNext_0)

LineReader.jvm_next_0 <- function(this) {
        jcaught1 <- tryCatch({
            nextIndex <- JR.indexOf(this$string, JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"), this$index)
            if (nextIndex == JR.i32(-1)) {
                JR.throw(Exception.jnew_1("next() should have been called first"))
            }
            temp <- JR.substring(this$string, this$index, nextIndex)
            this$index <- JR.i32(nextIndex + 1)
            return(temp)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "next", e)
            {
                invisible(NULL)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LineReader.jclass, "jm_next_0", LineReader.jvm_next_0)



