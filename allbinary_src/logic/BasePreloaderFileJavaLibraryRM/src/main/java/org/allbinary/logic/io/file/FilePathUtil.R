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

#Used to correct user input for paths
FilePathUtil.jclass <- JR.newClass("FilePathUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
FilePathUtil.jclinitDone <- FALSE
FilePathUtil.jclinit <- function() {
    if (!FilePathUtil.jclinitDone) {
        FilePathUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FilePathUtil.jfields <- function(this) {
    invisible(NULL)
}

FilePathUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FilePathUtil.jfields(this)
    invisible(this)
}
FilePathUtil.jnew_0 <- function() { this <- JR.newObject(FilePathUtil.jclass); FilePathUtil.jinit_0(this); this }

FilePathUtil.jm_adjust_1 <- function(path) {
        abPathData <- AbPathData.jm_getInstance_0()
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        filePathData <- FilePathData.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", path)) {
            return(JR.get(filePathData, "PATH_START"))
        }
        path <- JR.replace(path, JR.get(abPathData, "SEPARATORCHAR"), JR.get(filePathData, "SEPARATORCHAR"))
        return(path)
}



