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
# package org.allbinary.logic.io.file.zip

ZipFileUtil.jclass <- JR.newClass("ZipFileUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
ZipFileUtil.jcell_instance <- NULL
ZipFileUtil.jclinitDone <- FALSE
ZipFileUtil.jclinit <- function() {
    if (!ZipFileUtil.jclinitDone) {
        ZipFileUtil.jclinitDone <<- TRUE
        ZipFileUtil.jcell_instance <<- ZipFileUtil.jnew_0()
    }
    invisible(NULL)
}
ZipFileUtil.jstatic_instance <- function() { ZipFileUtil.jclinit(); ZipFileUtil.jcell_instance }
ZipFileUtil.jsetstatic_instance <- function(jvalue) { ZipFileUtil.jclinit(); ZipFileUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ZipFileUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
ZipFileUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ZipFileUtil.jfields(this)
    invisible(this)
}
ZipFileUtil.jnew_0 <- function() { this <- JR.newObject(ZipFileUtil.jclass); ZipFileUtil.jinit_0(this); this }

ZipFileUtil.jm_getInstance_0 <- function() {
        return(ZipFileUtil.jstatic_instance())
}

ZipFileUtil.jvm_create_2 <- function(this, outFilename, fileBasicArrayList) {
        jcaught1 <- tryCatch({
            zipFile <- AbFile.jm_createAbFile_1(outFilename)
            if (JR.send(zipFile, "jm_exists_0")) {
                JR.send(zipFile, "jm_delete_0")
            }
            JR.send(zipFile, "jm_createNewFile_0")
            outputStream <- ZipOutputStream.jnew_1(AbFileOutputStream.jm_createFromAbFile_1(zipFile))
            streamUtil <- StreamUtil.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            byteArray <- JR.newArray(0, 16384)
            fileInputStream <- NULL
            size <- JR.send(fileBasicArrayList, "jm_size_0")
            current <- 0
            {
                i <- 0
                while (i < size) {
                file <- JR.send(fileBasicArrayList, "jm_get_1", i)
                if (JR.send(file, "jm_isDirectory_0")) {
                    invisible(NULL)
                } else if (JR.send(file, "jm_isFile_0")) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_appendint_1", current)
                    JR.send(stringBuffer, "jm_append_1", " Creating Zip File Entry: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(file, "jm_getPath_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "create()")
                    jcaught2 <- tryCatch({
                        fileInputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
                        JR.send(outputStream, "jm_putNextEntry_1", ZipEntry.jnew_1(JR.send(file, "jm_getPath_0")))
                        JR.send(streamUtil, "jm_get_3", fileInputStream, outputStream, byteArray)
                        JR.send(outputStream, "jm_closeEntry_0")
                        JR.send(streamUtil, "jm_close_1", fileInputStream)
                        NULL
                    }, error = function(jerror) JR.caught(jerror))
                    if (!is.null(jcaught2)) {
                        if (JR.instanceOf(jcaught2, Exception.jclass)) {
                            e <- jcaught2
                        JR.send(this$logUtil, "jm_putF_3", JR.concat("Skipping File (Probably Local): ", JR.str(JR.send(file, "jm_getPath_0"))), this, "create()")
                        } else JR.throw(jcaught2)
                    }
                }
                current <- JR.i32(current + 1)
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(streamUtil, "jm_close_1", outputStream)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ZipFileUtil.jclass, "jm_create_2", ZipFileUtil.jvm_create_2)

ZipFileUtil.jvm_unzip_3 <- function(this, path, zipFile, fileName) {
        buffer <- JR.newArray(0, 16384)
        inputStream <- NULL
        tryCatch({
            {
            inputStream <- ZipInputStream.jnew_1(AbFileInputStream.jm_createFromAbFile_1(zipFile))
            zipEntry <- NULL
            stringBuffer <- StringMaker.jnew_0()
            fileUtil <- FileUtil.jm_getInstance_0()
            while (!is.null(({ jvalue <- JR.send(inputStream, "jm_getNextEntry_0"); zipEntry <- jvalue; jvalue }))) {
                entryName <- JR.send(zipEntry, "jm_getName_0")
                if (JR.send(zipEntry, "jm_isDirectory_0")) {
                    invisible(NULL)
                } else {
                    entryFile <- AbFile.jm_createAbFile_1(JR.concat(JR.str(path), JR.str(entryName)))
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", "ZipEntry Name: ")
                    JR.send(stringBuffer, "jm_append_1", entryName)
                    JR.send(stringBuffer, "jm_append_1", " isFile: ")
                    JR.send(stringBuffer, "jm_appendboolean_1", JR.send(entryFile, "jm_isFile_0"))
                    JR.send(stringBuffer, "jm_append_1", " isDirectory: ")
                    JR.send(stringBuffer, "jm_appendboolean_1", JR.send(entryFile, "jm_isDirectory_0"))
                    JR.send(stringBuffer, "jm_append_1", " getParent: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(entryFile, "jm_getParent_0"))
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "unzip")
                    dataOutputStream <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", entryFile)
                    JR.send(fileUtil, "jm_write_3", inputStream, dataOutputStream, buffer)
                }
                JR.send(inputStream, "jm_closeEntry_0")
            }
        }
        }, finally = {
            JR.send(StreamUtil.jm_getInstance_0(), "jm_close_1", inputStream)
        })
}
JR.defineMethod(ZipFileUtil.jclass, "jm_unzip_3", ZipFileUtil.jvm_unzip_3)



