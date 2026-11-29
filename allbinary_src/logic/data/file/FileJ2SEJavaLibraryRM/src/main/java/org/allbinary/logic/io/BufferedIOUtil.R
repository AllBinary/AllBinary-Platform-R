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

BufferedIOUtil.jclass <- JR.newClass("BufferedIOUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
BufferedIOUtil.jclinitDone <- FALSE
BufferedIOUtil.jclinit <- function() {
    if (!BufferedIOUtil.jclinitDone) {
        BufferedIOUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedIOUtil.jfields <- function(this) {
    invisible(NULL)
}
BufferedIOUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedIOUtil.jfields(this)
    invisible(this)
}
BufferedIOUtil.jnew_0 <- function() { this <- JR.newObject(BufferedIOUtil.jclass); BufferedIOUtil.jinit_0(this); this }

BufferedIOUtil.jm_copy_2 <- function(backupFile, backupFileBak) {
        line <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        tmpOut <- BufferedWriter.jnew_1(FileWriter.jnew_1(AbFileNativeUtil.jm_get_1(backupFileBak)))
        tmpIn <- BufferedReader.jnew_1(FileReader.jnew_1(AbFileNativeUtil.jm_get_1(backupFile)))
        while (JR.send(tmpIn, "jm_ready_0")) {
            line <- JR.send(tmpIn, "jm_readLine_0")
            JR.send(tmpOut, "jm_write_3", line, 0, JR.length(line))
            JR.send(tmpOut, "jm_newLine_0")
        }
        JR.send(tmpOut, "jm_flush_0")
}



