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
# package org.allbinary.business.init

InitException.jclass <- JR.newClass("InitException", function() Exception.jclass, function() list(),
    list(), FALSE)
InitException.jclinitDone <- FALSE
InitException.jclinit <- function() {
    if (!InitException.jclinitDone) {
        InitException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitException.jfields <- function(this) {
    invisible(NULL)
}

InitException.jinit_0 <- function(this) {
    Exception.jinit_0(this)
    InitException.jfields(this)
    invisible(this)
}
InitException.jnew_0 <- function() { this <- JR.newObject(InitException.jclass); InitException.jinit_0(this); this }

InitException.jinit_1 <- function(this, msg) {
        Exception.jinit_1(this, msg)
        InitException.jfields(this)
    invisible(this)
}
InitException.jnew_1 <- function(jp1) { this <- JR.newObject(InitException.jclass); InitException.jinit_1(this, jp1); this }



