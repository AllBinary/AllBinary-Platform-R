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

StreamUtil.jclass <- JR.newClass("StreamUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StreamUtil.jcell_instance <- NULL
StreamUtil.jclinitDone <- FALSE
StreamUtil.jclinit <- function() {
    if (!StreamUtil.jclinitDone) {
        StreamUtil.jclinitDone <<- TRUE
        StreamUtil.jcell_instance <<- StreamUtil.jnew_0()
    }
    invisible(NULL)
}
StreamUtil.jstatic_instance <- function() { StreamUtil.jclinit(); StreamUtil.jcell_instance }
StreamUtil.jsetstatic_instance <- function(jvalue) { StreamUtil.jclinit(); StreamUtil.jcell_instance <<- jvalue; invisible(jvalue) }

StreamUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StreamUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StreamUtil.jfields(this)
    invisible(this)
}
StreamUtil.jnew_0 <- function() { this <- JR.newObject(StreamUtil.jclass); StreamUtil.jinit_0(this); this }

StreamUtil.jm_getInstance_0 <- function() {
        return(StreamUtil.jstatic_instance())
}

StreamUtil.jvm_get_3 <- function(this, inputStream, outputStream, buffer) {
        len <- 0
        while (TRUE) {
            len <- JR.send(inputStream, "jm_read_3", buffer, 0, JR.alength(buffer))
            if (len != JR.i32(-1)) {
                invisible(NULL)
            } else {
                break
            }
            JR.send(outputStream, "jm_write_3", buffer, 0, len)
        }
        return(outputStream)
}
JR.defineMethod(StreamUtil.jclass, "jm_get_3", StreamUtil.jvm_get_3)

StreamUtil.jvm_getByteArray_3 <- function(this, inputStream, outputStream2, byteArray) {
        outputStream <- outputStream2
        tryCatch({
            jcaught1 <- tryCatch({
            JR.send(this, "jm_get_3", inputStream, outputStream, byteArray)
            return(JR.send(outputStream, "jm_toByteArray_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(this, "jm_close_1", outputStream)
        })
}
JR.defineMethod(StreamUtil.jclass, "jm_getByteArray_3", StreamUtil.jvm_getByteArray_3)

StreamUtil.jvm_close_1 <- function(this, closeable) {
        jcaught1 <- tryCatch({
            if (!is.null(closeable)) {
                JR.send(closeable, "jm_close_0")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CLOSE"), e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreamUtil.jclass, "jm_close_1", StreamUtil.jvm_close_1)



