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

SecuredNativeLibraryHelperWrapper.jclass <- JR.newClass("SecuredNativeLibraryHelperWrapper", function() NativeLibraryHelperWrapper.jclass, function() list(),
    list(securedNativeLibraryInterface = NULL), FALSE)
SecuredNativeLibraryHelperWrapper.jclinitDone <- FALSE
SecuredNativeLibraryHelperWrapper.jclinit <- function() {
    if (!SecuredNativeLibraryHelperWrapper.jclinitDone) {
        SecuredNativeLibraryHelperWrapper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SecuredNativeLibraryHelperWrapper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SecuredNativeLibraryHelperWrapper.jinit_1 <- function(this, securedNativeLibraryInterface) {
        NativeLibraryHelperWrapper.jinit_1(this, JR.send(securedNativeLibraryInterface, "jm_getLibraryName_0"))
        SecuredNativeLibraryHelperWrapper.jfields(this)
        this$securedNativeLibraryInterface <- securedNativeLibraryInterface
    invisible(this)
}
SecuredNativeLibraryHelperWrapper.jnew_1 <- function(jp1) { this <- JR.newObject(SecuredNativeLibraryHelperWrapper.jclass); SecuredNativeLibraryHelperWrapper.jinit_1(this, jp1); this }

SecuredNativeLibraryHelperWrapper.jvm_unlock_1 <- function(this, abeClientInformation) {
        return(JR.send(this$securedNativeLibraryInterface, "jm_unlock_1", JR.send(AbKeys.jm_getInstance_0(), "jm_getKey_2", abeClientInformation, JR.send(this$securedNativeLibraryInterface, "jm_getName_0"))))
}
JR.defineMethod(SecuredNativeLibraryHelperWrapper.jclass, "jm_unlock_1", SecuredNativeLibraryHelperWrapper.jvm_unlock_1)



