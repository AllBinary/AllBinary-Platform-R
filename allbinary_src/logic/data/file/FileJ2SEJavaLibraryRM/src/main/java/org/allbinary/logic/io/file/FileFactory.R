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
# package org.allbinary.logic.io.file

FileFactory.jclass <- JR.newClass("FileFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
FileFactory.jcell_instance <- NULL
FileFactory.jclinitDone <- FALSE
FileFactory.jclinit <- function() {
    if (!FileFactory.jclinitDone) {
        FileFactory.jclinitDone <<- TRUE
        FileFactory.jcell_instance <<- FileFactory.jnew_0()
    }
    invisible(NULL)
}
FileFactory.jstatic_instance <- function() { FileFactory.jclinit(); FileFactory.jcell_instance }
FileFactory.jsetstatic_instance <- function(jvalue) { FileFactory.jclinit(); FileFactory.jcell_instance <<- jvalue; invisible(jvalue) }

FileFactory.jfields <- function(this) {
    invisible(NULL)
}
FileFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileFactory.jfields(this)
    invisible(this)
}
FileFactory.jnew_0 <- function() { this <- JR.newObject(FileFactory.jclass); FileFactory.jinit_0(this); this }

FileFactory.jm_getInstance_0 <- function() {
        return(FileFactory.jstatic_instance())
}

FileFactory.jvm_getInstance_1 <- function(this, filePath) {
        return(AbFile.jm_createAbFileFromRawPath_1(filePath))
}
JR.defineMethod(FileFactory.jclass, "jm_getInstance_1", FileFactory.jvm_getInstance_1)

FileFactory.jvm_getInstance_2 <- function(this, file, childFilePath) {
        return(AbFile.jm_createAbFileWithChild_2(file, childFilePath))
}
JR.defineMethod(FileFactory.jclass, "jm_getInstance_2", FileFactory.jvm_getInstance_2)

FileFactory.jvm_isFile_1 <- function(this, path) {
        file <- AbFile.jm_createAbFile_1(path)
        if (JR.send(file, "jm_exists_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(FileFactory.jclass, "jm_isFile_1", FileFactory.jvm_isFile_1)



