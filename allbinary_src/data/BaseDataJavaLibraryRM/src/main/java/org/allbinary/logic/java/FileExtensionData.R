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
# package org.allbinary.logic.java

FileExtensionData.jclass <- JR.newClass("FileExtensionData", function() JObject.jclass, function() list(),
    list(DOT_JAVA_SOURCE = NULL, JAVA_SOURCE = NULL), FALSE)
FileExtensionData.jcell_instance <- NULL
FileExtensionData.jclinitDone <- FALSE
FileExtensionData.jclinit <- function() {
    if (!FileExtensionData.jclinitDone) {
        FileExtensionData.jclinitDone <<- TRUE
        FileExtensionData.jcell_instance <<- FileExtensionData.jnew_0()
    }
    invisible(NULL)
}
FileExtensionData.jstatic_instance <- function() { FileExtensionData.jclinit(); FileExtensionData.jcell_instance }
FileExtensionData.jsetstatic_instance <- function(jvalue) { FileExtensionData.jclinit(); FileExtensionData.jcell_instance <<- jvalue; invisible(jvalue) }

FileExtensionData.jfields <- function(this) {
    this$DOT_JAVA_SOURCE <- ".java"
    this$JAVA_SOURCE <- "java"
    invisible(NULL)
}

FileExtensionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileExtensionData.jfields(this)
    invisible(this)
}
FileExtensionData.jnew_0 <- function() { this <- JR.newObject(FileExtensionData.jclass); FileExtensionData.jinit_0(this); this }

FileExtensionData.jm_getInstance_0 <- function() {
        return(FileExtensionData.jstatic_instance())
}



