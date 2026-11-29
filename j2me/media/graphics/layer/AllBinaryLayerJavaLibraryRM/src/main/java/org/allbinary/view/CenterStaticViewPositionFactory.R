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

CenterStaticViewPositionFactory.jclass <- JR.newClass("CenterStaticViewPositionFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CenterStaticViewPositionFactory.jclinitDone <- FALSE
CenterStaticViewPositionFactory.jclinit <- function() {
    if (!CenterStaticViewPositionFactory.jclinitDone) {
        CenterStaticViewPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CenterStaticViewPositionFactory.jfields <- function(this) {
    invisible(NULL)
}

CenterStaticViewPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CenterStaticViewPositionFactory.jfields(this)
    invisible(this)
}
CenterStaticViewPositionFactory.jnew_0 <- function() { this <- JR.newObject(CenterStaticViewPositionFactory.jclass); CenterStaticViewPositionFactory.jinit_0(this); this }

CenterStaticViewPositionFactory.jvm_getInstance_1 <- function(this, z) {
        displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
        return(StaticViewPosition.jnew_3((JR.shr(JR.send(displayInfoSingleton, "jm_getLastWidth_0"), 1)), (JR.shr(JR.send(displayInfoSingleton, "jm_getLastHeight_0"), 1)), z))
}
JR.defineMethod(CenterStaticViewPositionFactory.jclass, "jm_getInstance_1", CenterStaticViewPositionFactory.jvm_getInstance_1)



