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

AbFileInputStream.jclass <- JR.newClass("AbFileInputStream", function() FileInputStream.jclass, function() list(),
    list(), FALSE)
AbFileInputStream.jclinitDone <- FALSE
AbFileInputStream.jclinit <- function() {
    if (!AbFileInputStream.jclinitDone) {
        AbFileInputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileInputStream.jfields <- function(this) {
    invisible(NULL)
}

AbFileInputStream.jinit_1 <- function(this, name) {
        FileInputStream.jinit_1(this, name)
        AbFileInputStream.jfields(this)
    invisible(this)
}
AbFileInputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbFileInputStream.jclass); AbFileInputStream.jinit_1(this, jp1); this }

AbFileInputStream.jm_createFromAbFile_1 <- function(file) {
        return(AbFileInputStream.jnew_1(JR.send(AbFileNativeUtil.jm_get_1(file), "jm_getPath_0")))
}

AbFileInputStream.jm_createFromFile_1 <- function(file) {
        return(AbFileInputStream.jnew_1(JR.send(file, "jm_getPath_0")))
}



