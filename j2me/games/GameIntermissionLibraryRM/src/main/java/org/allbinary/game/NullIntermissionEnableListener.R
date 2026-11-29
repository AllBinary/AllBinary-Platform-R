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
# package org.allbinary.game

NullIntermissionEnableListener.jclass <- JR.newClass("NullIntermissionEnableListener", function() JObject.jclass, function() list(IntermissionEnableListenerInterface.jclass),
    list(), FALSE)
NullIntermissionEnableListener.jcell_SINGLETON <- NULL
NullIntermissionEnableListener.jclinitDone <- FALSE
NullIntermissionEnableListener.jclinit <- function() {
    if (!NullIntermissionEnableListener.jclinitDone) {
        NullIntermissionEnableListener.jclinitDone <<- TRUE
        NullIntermissionEnableListener.jcell_SINGLETON <<- NullIntermissionEnableListener.jnew_0()
    }
    invisible(NULL)
}
NullIntermissionEnableListener.jstatic_SINGLETON <- function() { NullIntermissionEnableListener.jclinit(); NullIntermissionEnableListener.jcell_SINGLETON }
NullIntermissionEnableListener.jsetstatic_SINGLETON <- function(jvalue) { NullIntermissionEnableListener.jclinit(); NullIntermissionEnableListener.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NullIntermissionEnableListener.jfields <- function(this) {
    invisible(NULL)
}

NullIntermissionEnableListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullIntermissionEnableListener.jfields(this)
    invisible(this)
}
NullIntermissionEnableListener.jnew_0 <- function() { this <- JR.newObject(NullIntermissionEnableListener.jclass); NullIntermissionEnableListener.jinit_0(this); this }

NullIntermissionEnableListener.jm_getInstance_0 <- function() {
        return(NullIntermissionEnableListener.jstatic_SINGLETON())
}

NullIntermissionEnableListener.jvm_notifyIntermission_1 <- function(this, enable) {
}
JR.defineMethod(NullIntermissionEnableListener.jclass, "jm_notifyIntermission_1", NullIntermissionEnableListener.jvm_notifyIntermission_1)



