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
# package org.allbinary.game.part

PartInterfaceUtil.jclass <- JR.newClass("PartInterfaceUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PartInterfaceUtil.jcell_SINGLETON <- NULL
PartInterfaceUtil.jclinitDone <- FALSE
PartInterfaceUtil.jclinit <- function() {
    if (!PartInterfaceUtil.jclinitDone) {
        PartInterfaceUtil.jclinitDone <<- TRUE
        PartInterfaceUtil.jcell_SINGLETON <<- JR.newArray(NULL, 0)
    }
    invisible(NULL)
}
PartInterfaceUtil.jstatic_SINGLETON <- function() { PartInterfaceUtil.jclinit(); PartInterfaceUtil.jcell_SINGLETON }
PartInterfaceUtil.jsetstatic_SINGLETON <- function(jvalue) { PartInterfaceUtil.jclinit(); PartInterfaceUtil.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PartInterfaceUtil.jfields <- function(this) {
    invisible(NULL)
}
PartInterfaceUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PartInterfaceUtil.jfields(this)
    invisible(this)
}
PartInterfaceUtil.jnew_0 <- function() { this <- JR.newObject(PartInterfaceUtil.jclass); PartInterfaceUtil.jinit_0(this); this }

PartInterfaceUtil.jm_getZeroArray_0 <- function() {
        return(PartInterfaceUtil.jstatic_SINGLETON())
}



