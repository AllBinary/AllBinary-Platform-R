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

CenterViewPositionFactory.jclass <- JR.newClass("CenterViewPositionFactory", function() CenterStaticViewPositionFactory.jclass, function() list(),
    list(), FALSE)
CenterViewPositionFactory.jclinitDone <- FALSE
CenterViewPositionFactory.jclinit <- function() {
    if (!CenterViewPositionFactory.jclinitDone) {
        CenterViewPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CenterViewPositionFactory.jfields <- function(this) {
    invisible(NULL)
}
CenterViewPositionFactory.jinit_0 <- function(this) {
    CenterStaticViewPositionFactory.jinit_0(this)
    CenterViewPositionFactory.jfields(this)
    invisible(this)
}
CenterViewPositionFactory.jnew_0 <- function() { this <- JR.newObject(CenterViewPositionFactory.jclass); CenterViewPositionFactory.jinit_0(this); this }



