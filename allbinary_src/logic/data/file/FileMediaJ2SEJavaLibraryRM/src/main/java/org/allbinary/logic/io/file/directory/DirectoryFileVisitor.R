# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.logic.io.file.directory

DirectoryFileVisitor.jclass <- JR.newClass("DirectoryFileVisitor", function() JObject.jclass, function() list(VisitorInterface.jclass, FileFilter.jclass),
    list(), FALSE)
DirectoryFileVisitor.jclinitDone <- FALSE
DirectoryFileVisitor.jclinit <- function() {
    if (!DirectoryFileVisitor.jclinitDone) {
        DirectoryFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectoryFileVisitor.jfields <- function(this) {
    invisible(NULL)
}

DirectoryFileVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DirectoryFileVisitor.jfields(this)
    invisible(this)
}
DirectoryFileVisitor.jnew_0 <- function() { this <- JR.newObject(DirectoryFileVisitor.jclass); DirectoryFileVisitor.jinit_0(this); this }

DirectoryFileVisitor.jvm_accept_1 <- function(this, arg0) {
        return(JR.send((JR.send(this, "jm_visit_1", arg0)), "jm_booleanValue_0"))
}
JR.defineMethod(DirectoryFileVisitor.jclass, "jm_accept_1", DirectoryFileVisitor.jvm_accept_1)

DirectoryFileVisitor.jvm_visit_1 <- function(this, anyType) {
        file <- anyType
        index <- 1
        aFile <- JR.send(file, "jm_getParentFile_0")
        while (!is.null(({ jvalue <- JR.send(aFile, "jm_getParentFile_0"); aFile <- jvalue; jvalue }))) {
            index <- JR.i32(index + 1)
        }
        if (JR.send(file, "jm_isDirectory_0") && index < 5) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(DirectoryFileVisitor.jclass, "jm_visit_1", DirectoryFileVisitor.jvm_visit_1)



