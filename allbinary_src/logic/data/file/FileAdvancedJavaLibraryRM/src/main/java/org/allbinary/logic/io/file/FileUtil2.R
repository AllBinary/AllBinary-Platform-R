# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

FileUtil2.jclass <- JR.newClass("FileUtil2", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, streamUtil = NULL), FALSE)
FileUtil2.jcell_instance <- NULL
FileUtil2.jclinitDone <- FALSE
FileUtil2.jclinit <- function() {
    if (!FileUtil2.jclinitDone) {
        FileUtil2.jclinitDone <<- TRUE
        FileUtil2.jcell_instance <<- FileUtil2.jnew_0()
    }
    invisible(NULL)
}
FileUtil2.jstatic_instance <- function() { FileUtil2.jclinit(); FileUtil2.jcell_instance }
FileUtil2.jsetstatic_instance <- function(jvalue) { FileUtil2.jclinit(); FileUtil2.jcell_instance <<- jvalue; invisible(jvalue) }

FileUtil2.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$streamUtil <- StreamUtil.jm_getInstance_0()
    invisible(NULL)
}

FileUtil2.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileUtil2.jfields(this)
    invisible(this)
}
FileUtil2.jnew_0 <- function() { this <- JR.newObject(FileUtil2.jclass); FileUtil2.jinit_0(this); this }

FileUtil2.jm_getInstance_0 <- function() {
        return(FileUtil2.jstatic_instance())
}

FileUtil2.jvm_loadFileAsList_3 <- function(this, file, max, byteArray1) {
        inputStream <- NULL
        jcaught1 <- tryCatch({
            inputStream <- AbFileInputStream.jm_createFromAbFile_1(file)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "ADD"), e)
            } else JR.throw(jcaught1)
        }
        return(JR.send(SimpleFileUtil.jm_getInstance_0(), "jm_loadFileAsList_3", inputStream, max, byteArray1))
}
JR.defineMethod(FileUtil2.jclass, "jm_loadFileAsList_3", FileUtil2.jvm_loadFileAsList_3)



