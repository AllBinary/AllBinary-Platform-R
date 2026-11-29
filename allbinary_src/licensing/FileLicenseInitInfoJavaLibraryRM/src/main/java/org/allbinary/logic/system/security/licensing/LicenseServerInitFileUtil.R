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
# package org.allbinary.logic.system.security.licensing

LicenseServerInitFileUtil.jclass <- JR.newClass("LicenseServerInitFileUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, NULL_OUTPUT_STREAM = NULL), FALSE)
LicenseServerInitFileUtil.jclinitDone <- FALSE
LicenseServerInitFileUtil.jclinit <- function() {
    if (!LicenseServerInitFileUtil.jclinitDone) {
        LicenseServerInitFileUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseServerInitFileUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$NULL_OUTPUT_STREAM <- SimpleFileUtil.jm_nullOutputStream_0()
    invisible(NULL)
}
LicenseServerInitFileUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseServerInitFileUtil.jfields(this)
    invisible(this)
}
LicenseServerInitFileUtil.jnew_0 <- function() { this <- JR.newObject(LicenseServerInitFileUtil.jclass); LicenseServerInitFileUtil.jinit_0(this); this }

LicenseServerInitFileUtil.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            filePath <- JR.get(LicenseInitInfoUtil.jm_getInstance_0(), "INITFILENAME")
            JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_setFilePath_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", filePath)) {
                JR.send(this$logUtil, "jm_putF_3", "Using Existing License File", this, JR.get(this$commonStrings, "INIT"))
            } else {
                JR.send(this, "jm_write_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LicenseServerInitFileUtil.jclass, "jm_init_0", LicenseServerInitFileUtil.jvm_init_0)

LicenseServerInitFileUtil.jvm_write_0 <- function(this) {
        fileOutputStream <- this$NULL_OUTPUT_STREAM
        tryCatch({
            jcaught1 <- tryCatch({
            resourceUtil <- ResourceUtil.jm_getInstance_0()
            filePath <- JR.get(LicenseInitInfoUtil.jm_getInstance_0(), "INITFILENAME")
            inputStream <- JR.send(resourceUtil, "jm_getResourceAsStream_1", filePath)
            JR.send(this$logUtil, "jm_putF_3", "Writing Default License File", this, JR.get(this$commonStrings, "INIT"))
            fileStreamFactory <- FileStreamFactory.jm_getInstance_0()
            fileOutputStream <- JR.send(fileStreamFactory, "jm_getFileOutputStreamInstance_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), filePath)
            b <- 0
            index <- 0
            while (TRUE) {
                b <- JR.send(inputStream, "jm_read_0")
                if (b == JR.i32(-1)) {
                    break
                }
                JR.send(fileOutputStream, "jm_write_1", b)
                index <- JR.i32(index + 1)
            }
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Wrote Bytes: ", JR.str(index)), this, JR.get(this$commonStrings, "INIT"))
            JR.send(fileOutputStream, "jm_flush_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", fileOutputStream)
        })
}
JR.defineMethod(LicenseServerInitFileUtil.jclass, "jm_write_0", LicenseServerInitFileUtil.jvm_write_0)



