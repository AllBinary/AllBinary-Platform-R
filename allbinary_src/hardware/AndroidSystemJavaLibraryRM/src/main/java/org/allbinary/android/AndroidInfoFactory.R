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
# package org.allbinary.android

AndroidInfoFactory.jclass <- JR.newClass("AndroidInfoFactory", function() JObject.jclass, function() list(),
    list(version = 0), FALSE)
AndroidInfoFactory.jcell_instance <- NULL
AndroidInfoFactory.jclinitDone <- FALSE
AndroidInfoFactory.jclinit <- function() {
    if (!AndroidInfoFactory.jclinitDone) {
        AndroidInfoFactory.jclinitDone <<- TRUE
        AndroidInfoFactory.jcell_instance <<- AndroidInfoFactory.jnew_0()
    }
    invisible(NULL)
}
AndroidInfoFactory.jstatic_instance <- function() { AndroidInfoFactory.jclinit(); AndroidInfoFactory.jcell_instance }
AndroidInfoFactory.jsetstatic_instance <- function(jvalue) { AndroidInfoFactory.jclinit(); AndroidInfoFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AndroidInfoFactory.jfields <- function(this) {
    this$version <- Integer.jm_parseInt_1(JR.get(Build.jstatic_VERSION(), "SDK"))
    invisible(NULL)
}
AndroidInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidInfoFactory.jfields(this)
    invisible(this)
}
AndroidInfoFactory.jnew_0 <- function() { this <- JR.newObject(AndroidInfoFactory.jclass); AndroidInfoFactory.jinit_0(this); this }

AndroidInfoFactory.jm_getInstance_0 <- function() {
        return(AndroidInfoFactory.jstatic_instance())
}

AndroidInfoFactory.jvm_getVersion_0 <- function(this) {
        return(this$version)
}
JR.defineMethod(AndroidInfoFactory.jclass, "jm_getVersion_0", AndroidInfoFactory.jvm_getVersion_0)



