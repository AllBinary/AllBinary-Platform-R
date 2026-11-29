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
# package org.allbinary.logic.io.file.directory

DirectoryBooleanFileVisitor.jclass <- JR.newClass("DirectoryBooleanFileVisitor", function() JObject.jclass, function() list(VisitorInterface.jclass),
    list(), FALSE)
DirectoryBooleanFileVisitor.jclinitDone <- FALSE
DirectoryBooleanFileVisitor.jclinit <- function() {
    if (!DirectoryBooleanFileVisitor.jclinitDone) {
        DirectoryBooleanFileVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DirectoryBooleanFileVisitor.jfields <- function(this) {
    invisible(NULL)
}

DirectoryBooleanFileVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DirectoryBooleanFileVisitor.jfields(this)
    invisible(this)
}
DirectoryBooleanFileVisitor.jnew_0 <- function() { this <- JR.newObject(DirectoryBooleanFileVisitor.jclass); DirectoryBooleanFileVisitor.jinit_0(this); this }

DirectoryBooleanFileVisitor.jvm_visit_1 <- function(this, jp1) {
}
JR.defineMethod(DirectoryBooleanFileVisitor.jclass, "jm_visit_1", DirectoryBooleanFileVisitor.jvm_visit_1)



