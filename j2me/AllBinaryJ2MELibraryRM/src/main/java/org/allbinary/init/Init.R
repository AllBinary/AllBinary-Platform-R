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
# package org.allbinary.init

Init.jclass <- JR.newClass("Init", function() JObject.jclass, function() list(InitInterface.jclass),
    list(commonStrings = NULL), FALSE)
Init.jclinitDone <- FALSE
Init.jclinit <- function() {
    if (!Init.jclinitDone) {
        Init.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Init.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
Init.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Init.jfields(this)
    invisible(this)
}
Init.jnew_0 <- function() { this <- JR.newObject(Init.jclass); Init.jinit_0(this); this }

Init.jvm_init_0 <- function(this) {
}
JR.defineMethod(Init.jclass, "jm_init_0", Init.jvm_init_0)



