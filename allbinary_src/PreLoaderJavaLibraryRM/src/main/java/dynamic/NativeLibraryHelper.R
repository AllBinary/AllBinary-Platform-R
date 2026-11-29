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
# package dynamic

NativeLibraryHelper.jclass <- JR.newClass("NativeLibraryHelper", function() JObject.jclass, function() list(),
    list(library = NULL), FALSE)
NativeLibraryHelper.jclinitDone <- FALSE
NativeLibraryHelper.jclinit <- function() {
    if (!NativeLibraryHelper.jclinitDone) {
        NativeLibraryHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NativeLibraryHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NativeLibraryHelper.jinit_1 <- function(this, library) {
    JObject.jinit_0(this)
    NativeLibraryHelper.jfields(this)
        this$library <- library
    invisible(this)
}
NativeLibraryHelper.jnew_1 <- function(jp1) { this <- JR.newObject(NativeLibraryHelper.jclass); NativeLibraryHelper.jinit_1(this, jp1); this }

NativeLibraryHelper.jvm_load_0 <- function(this) {
        System.jm_loadLibrary_1(this$library)
}
JR.defineMethod(NativeLibraryHelper.jclass, "jm_load_0", NativeLibraryHelper.jvm_load_0)



