# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

#J2SEForJ2ME
AbFileSystem.jclass <- JR.newClass("AbFileSystem", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
AbFileSystem.jcell_instance <- NULL
AbFileSystem.jclinitDone <- FALSE
AbFileSystem.jclinit <- function() {
    if (!AbFileSystem.jclinitDone) {
        AbFileSystem.jclinitDone <<- TRUE
        AbFileSystem.jcell_instance <<- AbFileSystem.jnew_0()
    }
    invisible(NULL)
}
AbFileSystem.jstatic_instance <- function() { AbFileSystem.jclinit(); AbFileSystem.jcell_instance }
AbFileSystem.jsetstatic_instance <- function(jvalue) { AbFileSystem.jclinit(); AbFileSystem.jcell_instance <<- jvalue; invisible(jvalue) }

AbFileSystem.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
AbFileSystem.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbFileSystem.jfields(this)
    invisible(this)
}
AbFileSystem.jnew_0 <- function() { this <- JR.newObject(AbFileSystem.jclass); AbFileSystem.jinit_0(this); this }

AbFileSystem.jm_getInstance_0 <- function() {
        return(AbFileSystem.jstatic_instance())
}

AbFileSystem.jvm_isDirectoryOrFile_1 <- function(this, path) {
        file <- File.jnew_1(path)
        return(JR.send(file, "jm_isDirectory_0") || JR.send(file, "jm_isFile_0"))
}
JR.defineMethod(AbFileSystem.jclass, "jm_isDirectoryOrFile_1", AbFileSystem.jvm_isDirectoryOrFile_1)

AbFileSystem.jvm_isDirectory_1 <- function(this, path) {
        return(JR.send(File.jnew_1(path), "jm_isDirectory_0"))
}
JR.defineMethod(AbFileSystem.jclass, "jm_isDirectory_1", AbFileSystem.jvm_isDirectory_1)

AbFileSystem.jvm_getFilesAsStringArrayForPath_1 <- function(this, currentDirPath) {
        file <- File.jnew_1(currentDirPath)
        if (JR.send(file, "jm_exists_0")) {
            return(JR.send(file, "jm_list_0"))
        } else {
            return(JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"))
        }
}
JR.defineMethod(AbFileSystem.jclass, "jm_getFilesAsStringArrayForPath_1", AbFileSystem.jvm_getFilesAsStringArrayForPath_1)

AbFileSystem.jvm_readAsString_1 <- function(this, fileName) {
        bytes <- JR.newArray(0, 1000000)
        return(JR.send(this, "jm_readAsString_2", fileName, bytes))
}
JR.defineMethod(AbFileSystem.jclass, "jm_readAsString_1", AbFileSystem.jvm_readAsString_1)

AbFileSystem.jvm_readAsString_2 <- function(this, fileName, bytes) {
        closeable <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
        tryCatch({
            jcaught1 <- tryCatch({
            idFile <- FileInputStream.jnew_1(fileName)
            closeable <- idFile
            size <- JR.send(idFile, "jm_read_1", bytes)
            if (size > 0) {
                return(JR.newString(bytes, 0, size))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "readAsString", e)
            } else JR.throw(jcaught1)
        }
        }, finally = {
            JR.send(this, "jm_close_1", closeable)
        })
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(AbFileSystem.jclass, "jm_readAsString_2", AbFileSystem.jvm_readAsString_2)

AbFileSystem.jvm_close_1 <- function(this, closeable) {
        jcaught1 <- tryCatch({
            if (!is.null(closeable)) {
                inputStream <- (closeable)
                JR.send(inputStream, "jm_close_0")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CLOSE"), e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbFileSystem.jclass, "jm_close_1", AbFileSystem.jvm_close_1)

AbFileSystem.jm_main_1 <- function(args) {
        isDirectory <- JR.send(AbFileSystem.jm_getInstance_0(), "jm_isDirectory_1", "c:")
        JR.println(JR.str(JR.concat("isDirectory: ", JR.boolean(isDirectory))))
}



