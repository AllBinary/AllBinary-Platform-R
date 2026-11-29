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

SecuredNativeLibraryInterface.jclass <- JR.newClass("SecuredNativeLibraryInterface", function() NULL, function() list(),
    list(), TRUE)
SecuredNativeLibraryInterface.jclinitDone <- FALSE
SecuredNativeLibraryInterface.jclinit <- function() {
    if (!SecuredNativeLibraryInterface.jclinitDone) {
        SecuredNativeLibraryInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(SecuredNativeLibraryInterface.jclass, "jm_load_0")
JR.declareMethod(SecuredNativeLibraryInterface.jclass, "jm_unload_0")
JR.declareMethod(SecuredNativeLibraryInterface.jclass, "jm_unlock_1")
JR.declareMethod(SecuredNativeLibraryInterface.jclass, "jm_getLibraryName_0")
JR.declareMethod(SecuredNativeLibraryInterface.jclass, "jm_getName_0")



