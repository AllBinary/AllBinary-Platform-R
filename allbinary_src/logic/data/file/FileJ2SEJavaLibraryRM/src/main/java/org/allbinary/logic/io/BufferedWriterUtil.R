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

BufferedWriterUtil.jclass <- JR.newClass("BufferedWriterUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, commonLabels = NULL, REMOVING_OLD = NULL), FALSE)
BufferedWriterUtil.jcell_instance <- NULL
BufferedWriterUtil.jclinitDone <- FALSE
BufferedWriterUtil.jclinit <- function() {
    if (!BufferedWriterUtil.jclinitDone) {
        BufferedWriterUtil.jclinitDone <<- TRUE
        BufferedWriterUtil.jcell_instance <<- BufferedWriterUtil.jnew_0()
    }
    invisible(NULL)
}
BufferedWriterUtil.jstatic_instance <- function() { BufferedWriterUtil.jclinit(); BufferedWriterUtil.jcell_instance }
BufferedWriterUtil.jsetstatic_instance <- function(jvalue) { BufferedWriterUtil.jclinit(); BufferedWriterUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BufferedWriterUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonLabels <- CommonLabels.jm_getInstance_0()
    this$REMOVING_OLD <- "Remove old for overwriting: "
    invisible(NULL)
}
BufferedWriterUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BufferedWriterUtil.jfields(this)
    invisible(this)
}
BufferedWriterUtil.jnew_0 <- function() { this <- JR.newObject(BufferedWriterUtil.jclass); BufferedWriterUtil.jinit_0(this); this }

BufferedWriterUtil.jm_getInstance_0 <- function() {
        return(BufferedWriterUtil.jstatic_instance())
}

BufferedWriterUtil.jvm_overwrite_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(BufferedWriterUtil.jclass, "jm_overwrite_2", BufferedWriterUtil.jvm_overwrite_2)

BufferedWriterUtil.jvm_write_2 <- function(this, abFile, data) {
        fileOut <- BufferedWriter.jnew_1(FileWriter.jnew_1(AbFileNativeUtil.jm_get_1(abFile)))
        JR.send(fileOut, "jm_write_3", data, 0, JR.length(data))
        JR.send(fileOut, "jm_newLine_0")
        JR.send(fileOut, "jm_flush_0")
}
JR.defineMethod(BufferedWriterUtil.jclass, "jm_write_2", BufferedWriterUtil.jvm_write_2)



