# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic.communication.log

ExceptionFactory.jclass <- JR.newClass("ExceptionFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ExceptionFactory.jclinitDone <- FALSE
ExceptionFactory.jclinit <- function() {
    if (!ExceptionFactory.jclinitDone) {
        ExceptionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ExceptionFactory.jfields <- function(this) {
    invisible(NULL)
}
ExceptionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ExceptionFactory.jfields(this)
    invisible(this)
}
ExceptionFactory.jnew_0 <- function() { this <- JR.newObject(ExceptionFactory.jclass); ExceptionFactory.jinit_0(this); this }

ExceptionFactory.jm_createThrowable_1 <- function(message) {
        return(Throwable.jnew_1(message))
}



