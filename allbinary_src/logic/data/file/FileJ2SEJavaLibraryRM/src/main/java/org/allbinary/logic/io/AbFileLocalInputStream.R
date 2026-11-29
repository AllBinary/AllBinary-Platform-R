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

AbFileLocalInputStream.jclass <- JR.newClass("AbFileLocalInputStream", function() AbFileInputStream.jclass, function() list(),
    list(), FALSE)
AbFileLocalInputStream.jclinitDone <- FALSE
AbFileLocalInputStream.jclinit <- function() {
    if (!AbFileLocalInputStream.jclinitDone) {
        AbFileLocalInputStream.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileLocalInputStream.jfields <- function(this) {
    invisible(NULL)
}

AbFileLocalInputStream.jinit_1 <- function(this, file) {
        AbFileInputStream.jinit_1(this, JR.send(AbFileNativeUtil.jm_get_1(file), "jm_getPath_0"))
        AbFileLocalInputStream.jfields(this)
    invisible(this)
}
AbFileLocalInputStream.jnew_1 <- function(jp1) { this <- JR.newObject(AbFileLocalInputStream.jclass); AbFileLocalInputStream.jinit_1(this, jp1); this }



