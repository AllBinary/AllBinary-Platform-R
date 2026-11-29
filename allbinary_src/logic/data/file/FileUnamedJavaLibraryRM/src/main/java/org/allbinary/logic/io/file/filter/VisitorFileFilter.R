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
# package org.allbinary.logic.io.file.filter

VisitorFileFilter.jclass <- JR.newClass("VisitorFileFilter", function() JObject.jclass, function() list(FileFilter.jclass),
    list(booleanVisitorInterface = NULL), FALSE)
VisitorFileFilter.jclinitDone <- FALSE
VisitorFileFilter.jclinit <- function() {
    if (!VisitorFileFilter.jclinitDone) {
        VisitorFileFilter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VisitorFileFilter.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

VisitorFileFilter.jinit_1 <- function(this, booleanVisitorInterface) {
    JObject.jinit_0(this)
    VisitorFileFilter.jfields(this)
        this$booleanVisitorInterface <- booleanVisitorInterface
    invisible(this)
}
VisitorFileFilter.jnew_1 <- function(jp1) { this <- JR.newObject(VisitorFileFilter.jclass); VisitorFileFilter.jinit_1(this, jp1); this }

VisitorFileFilter.jvm_accept_1 <- function(this, jp1) {
}
JR.defineMethod(VisitorFileFilter.jclass, "jm_accept_1", VisitorFileFilter.jvm_accept_1)



