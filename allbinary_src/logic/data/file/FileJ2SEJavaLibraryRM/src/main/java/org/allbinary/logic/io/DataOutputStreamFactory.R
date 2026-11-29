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

DataOutputStreamFactory.jclass <- JR.newClass("DataOutputStreamFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
DataOutputStreamFactory.jcell_instance <- NULL
DataOutputStreamFactory.jclinitDone <- FALSE
DataOutputStreamFactory.jclinit <- function() {
    if (!DataOutputStreamFactory.jclinitDone) {
        DataOutputStreamFactory.jclinitDone <<- TRUE
        DataOutputStreamFactory.jcell_instance <<- DataOutputStreamFactory.jnew_0()
    }
    invisible(NULL)
}
DataOutputStreamFactory.jstatic_instance <- function() { DataOutputStreamFactory.jclinit(); DataOutputStreamFactory.jcell_instance }
DataOutputStreamFactory.jsetstatic_instance <- function(jvalue) { DataOutputStreamFactory.jclinit(); DataOutputStreamFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DataOutputStreamFactory.jfields <- function(this) {
    invisible(NULL)
}
DataOutputStreamFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DataOutputStreamFactory.jfields(this)
    invisible(this)
}
DataOutputStreamFactory.jnew_0 <- function() { this <- JR.newObject(DataOutputStreamFactory.jclass); DataOutputStreamFactory.jinit_0(this); this }

DataOutputStreamFactory.jm_getInstance_0 <- function() {
        return(DataOutputStreamFactory.jstatic_instance())
}

DataOutputStreamFactory.jvm_getInstanceForAbFile_1 <- function(this, file) {
        idFileOutputStream <- AbFileOutputStream.jm_createFromAbFile_1(file)
        idOutData <- AbDataOutputStream.jnew_1(idFileOutputStream)
        return(idOutData)
}
JR.defineMethod(DataOutputStreamFactory.jclass, "jm_getInstanceForAbFile_1", DataOutputStreamFactory.jvm_getInstanceForAbFile_1)

DataOutputStreamFactory.jvm_getInstance_2 <- function(this, filePath, fileName) {
        fileStreamFactory <- FileStreamFactory.jm_getInstance_0()
        fileOutputStream <- JR.send(fileStreamFactory, "jm_getFileOutputStreamInstance_2", filePath, fileName)
        idOutData <- AbDataOutputStream.jnew_1(fileOutputStream)
        return(idOutData)
}
JR.defineMethod(DataOutputStreamFactory.jclass, "jm_getInstance_2", DataOutputStreamFactory.jvm_getInstance_2)



