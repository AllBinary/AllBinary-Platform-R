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

#HTMLForJ2ME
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
        return(FALSE)
}
JR.defineMethod(AbFileSystem.jclass, "jm_isDirectoryOrFile_1", AbFileSystem.jvm_isDirectoryOrFile_1)

AbFileSystem.jvm_isDirectory_1 <- function(this, path) {
        return(FALSE)
}
JR.defineMethod(AbFileSystem.jclass, "jm_isDirectory_1", AbFileSystem.jvm_isDirectory_1)

AbFileSystem.jvm_getFilesAsStringArrayForPath_1 <- function(this, currentDirPath) {
        return(JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"))
}
JR.defineMethod(AbFileSystem.jclass, "jm_getFilesAsStringArrayForPath_1", AbFileSystem.jvm_getFilesAsStringArrayForPath_1)

AbFileSystem.jvm_readAsString_1 <- function(this, fileName) {
        bytes <- JR.newArray(0, 1000000)
        return(JR.send(this, "jm_readAsString_2", fileName, bytes))
}
JR.defineMethod(AbFileSystem.jclass, "jm_readAsString_1", AbFileSystem.jvm_readAsString_1)

AbFileSystem.jvm_readAsString_2 <- function(this, fileName, bytes) {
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



