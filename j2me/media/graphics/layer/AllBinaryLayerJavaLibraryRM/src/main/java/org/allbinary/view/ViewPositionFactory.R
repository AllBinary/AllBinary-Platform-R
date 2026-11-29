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
# package org.allbinary.view

ViewPositionFactory.jclass <- JR.newClass("ViewPositionFactory", function() JObject.jclass, function() list(ViewPositionFactoryInterface.jclass),
    list(), FALSE)
ViewPositionFactory.jclinitDone <- FALSE
ViewPositionFactory.jclinit <- function() {
    if (!ViewPositionFactory.jclinitDone) {
        ViewPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewPositionFactory.jfields <- function(this) {
    invisible(NULL)
}
ViewPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ViewPositionFactory.jfields(this)
    invisible(this)
}
ViewPositionFactory.jnew_0 <- function() { this <- JR.newObject(ViewPositionFactory.jclass); ViewPositionFactory.jinit_0(this); this }

ViewPositionFactory.jvm_getInstance_0 <- function(this) {
        return(ViewPosition.jm_getInstanceD_0())
}
JR.defineMethod(ViewPositionFactory.jclass, "jm_getInstance_0", ViewPositionFactory.jvm_getInstance_0)



