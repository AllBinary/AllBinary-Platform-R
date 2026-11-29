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

AbFileOutputStream.jclass <- JR.newClass("AbFileOutputStream", function() FileOutputStream.jclass, function() list(),
    list(), FALSE)
AbFileOutputStream.jclinitDone <- FALSE
AbFileOutputStream.jclinit <- function() {
    if (!AbFileOutputStream.jclinitDone) {
        AbFileOutputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileOutputStream.jfields <- function(this) {
    invisible(NULL)
}

AbFileOutputStream.jinit_2 <- function(this, name, append) {
        FileOutputStream.jinit_2(this, name, append)
        AbFileOutputStream.jfields(this)
    invisible(this)
}
AbFileOutputStream.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AbFileOutputStream.jclass); AbFileOutputStream.jinit_2(this, jp1, jp2); this }

AbFileOutputStream.jm_createFromAbFile_1 <- function(file) {
        return(AbFileOutputStream.jnew_2(JR.send(file, "jm_getPath_0"), FALSE))
}

AbFileOutputStream.jm_createFromAbFileAppend_2 <- function(file, append) {
        return(AbFileOutputStream.jnew_2(JR.send(file, "jm_getPath_0"), append))
}

AbFileOutputStream.jm_createFromFilePath_1 <- function(name) {
        return(AbFileOutputStream.jnew_2(name, FALSE))
}

AbFileOutputStream.jm_createFromFilePathAppend_2 <- function(name, append) {
        return(AbFileOutputStream.jnew_2(name, append))
}



