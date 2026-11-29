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
# package org.allbinary.logic.system.loader

NativeLibraryClassLoader.jclass <- JR.newClass("NativeLibraryClassLoader", function() ClassLoader.jclass, function() list(),
    list(message = NULL), FALSE)
NativeLibraryClassLoader.jclinitDone <- FALSE
NativeLibraryClassLoader.jclinit <- function() {
    if (!NativeLibraryClassLoader.jclinitDone) {
        NativeLibraryClassLoader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NativeLibraryClassLoader.jfields <- function(this) {
    this$message <- "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
    invisible(NULL)
}

NativeLibraryClassLoader.jinit_1 <- function(this, parent) {
        ClassLoader.jinit_1(this, parent)
        NativeLibraryClassLoader.jfields(this)
    invisible(this)
}
NativeLibraryClassLoader.jnew_1 <- function(jp1) { this <- JR.newObject(NativeLibraryClassLoader.jclass); NativeLibraryClassLoader.jinit_1(this, jp1); this }



