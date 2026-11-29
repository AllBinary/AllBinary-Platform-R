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

NativeLibraryHelperWrapper.jclass <- JR.newClass("NativeLibraryHelperWrapper", function() JObject.jclass, function() list(),
    list(libraryName = NULL, loader = NULL, anyType = NULL), FALSE)
NativeLibraryHelperWrapper.jclinitDone <- FALSE
NativeLibraryHelperWrapper.jclinit <- function() {
    if (!NativeLibraryHelperWrapper.jclinitDone) {
        NativeLibraryHelperWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NativeLibraryHelperWrapper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NativeLibraryHelperWrapper.jinit_1 <- function(this, libraryName) {
    JObject.jinit_0(this)
    NativeLibraryHelperWrapper.jfields(this)
        JR.send(this, "jm_setLibraryName_1", libraryName)
    invisible(this)
}
NativeLibraryHelperWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(NativeLibraryHelperWrapper.jclass); NativeLibraryHelperWrapper.jinit_1(this, jp1); this }

NativeLibraryHelperWrapper.jvm_load_0 <- function(this) {
        params <- JR.newArray(NULL, 1)
        JR.aset(params, 0, JR.send(this, "jm_getLibraryName_0"))
        classes <- JR.newArray(NULL, 1)
        JR.aset(classes, 0, JR.className(JR.send(this, "jm_getLibraryName_0")))
        this$loader <- NativeLibraryClassLoader.jnew_1(JR.send(JR.className(this), "jm_getClassLoader_0"))
        myClass <- JR.send(this$loader, "jm_loadClass_1", "dynamic.NativeLibraryHelper")
        constructor <- JR.send(myClass, "jm_getConstructor_1", classes)
        this$anyType <- JR.send(constructor, "jm_newInstance_1", params)
        commonStrings <- CommonStrings.jm_getInstance_0()
        method <- JR.send(JR.className(this$anyType), "jm_getMethod_2", JR.get(commonStrings, "LOAD"), NULL)
        JR.send(method, "jm_invoke_2", this$anyType, NULL)
}
JR.defineMethod(NativeLibraryHelperWrapper.jclass, "jm_load_0", NativeLibraryHelperWrapper.jvm_load_0)

NativeLibraryHelperWrapper.jvm_unload_0 <- function(this) {
        this$anyType <- NULL
        this$loader <- NULL
        System.jm_gc_0()
        System.jm_gc_0()
}
JR.defineMethod(NativeLibraryHelperWrapper.jclass, "jm_unload_0", NativeLibraryHelperWrapper.jvm_unload_0)

NativeLibraryHelperWrapper.jvm_toString_0 <- function(this) {
        return(JR.concat("Library: ", JR.str(JR.send(this, "jm_getLibraryName_0"))))
}
JR.defineMethod(NativeLibraryHelperWrapper.jclass, "jm_toString_0", NativeLibraryHelperWrapper.jvm_toString_0)

NativeLibraryHelperWrapper.jvm_getLibraryName_0 <- function(this) {
        return(this$libraryName)
}
JR.defineMethod(NativeLibraryHelperWrapper.jclass, "jm_getLibraryName_0", NativeLibraryHelperWrapper.jvm_getLibraryName_0)

NativeLibraryHelperWrapper.jvm_setLibraryName_1 <- function(this, libraryName) {
        this$libraryName <- libraryName
}
JR.defineMethod(NativeLibraryHelperWrapper.jclass, "jm_setLibraryName_1", NativeLibraryHelperWrapper.jvm_setLibraryName_1)



