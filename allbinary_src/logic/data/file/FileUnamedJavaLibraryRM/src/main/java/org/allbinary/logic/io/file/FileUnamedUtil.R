# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

FileUnamedUtil.jclass <- JR.newClass("FileUnamedUtil", function() JObject.jclass, function() list(),
    list(commonSeps = NULL), FALSE)
FileUnamedUtil.jcell_instance <- NULL
FileUnamedUtil.jclinitDone <- FALSE
FileUnamedUtil.jclinit <- function() {
    if (!FileUnamedUtil.jclinitDone) {
        FileUnamedUtil.jclinitDone <<- TRUE
        FileUnamedUtil.jcell_instance <<- FileUnamedUtil.jnew_0()
    }
    invisible(NULL)
}
FileUnamedUtil.jstatic_instance <- function() { FileUnamedUtil.jclinit(); FileUnamedUtil.jcell_instance }
FileUnamedUtil.jsetstatic_instance <- function(jvalue) { FileUnamedUtil.jclinit(); FileUnamedUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FileUnamedUtil.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    invisible(NULL)
}
FileUnamedUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileUnamedUtil.jfields(this)
    invisible(this)
}
FileUnamedUtil.jnew_0 <- function() { this <- JR.newObject(FileUnamedUtil.jclass); FileUnamedUtil.jinit_0(this); this }

FileUnamedUtil.jm_getInstance_0 <- function() {
        return(FileUnamedUtil.jstatic_instance())
}

FileUnamedUtil.jvm_process_1 <- function(this, string) {
        simplifiedString <- JR.toLowerCase(string)
        simplifiedString <- JR.replace(simplifiedString, JR.get(this$commonSeps, "SPACE"), JR.get(this$commonSeps, "UNDERSCORE"))
        simplifiedString <- JR.replace(simplifiedString, JR.get(this$commonSeps, "DASH"), JR.get(this$commonSeps, "UNDERSCORE"))
        return(simplifiedString)
}
JR.defineMethod(FileUnamedUtil.jclass, "jm_process_1", FileUnamedUtil.jvm_process_1)



