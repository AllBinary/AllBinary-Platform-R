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

AbFileNativeUtil.jclass <- JR.newClass("AbFileNativeUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AbFileNativeUtil.jclinitDone <- FALSE
AbFileNativeUtil.jclinit <- function() {
    if (!AbFileNativeUtil.jclinitDone) {
        AbFileNativeUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileNativeUtil.jfields <- function(this) {
    invisible(NULL)
}
AbFileNativeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbFileNativeUtil.jfields(this)
    invisible(this)
}
AbFileNativeUtil.jnew_0 <- function() { this <- JR.newObject(AbFileNativeUtil.jclass); AbFileNativeUtil.jinit_0(this); this }

AbFileNativeUtil.jm_get_1 <- function(file) {
        return(JR.send(file, "jm_getFile_0"))
}



