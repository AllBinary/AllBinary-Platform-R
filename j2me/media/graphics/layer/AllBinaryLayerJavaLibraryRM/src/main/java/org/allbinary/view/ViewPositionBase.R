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

ViewPositionBase.jclass <- JR.newClass("ViewPositionBase", function() GPoint.jclass, function() list(),
    list(), FALSE)
ViewPositionBase.jcell_NULL_VIEW_POSITION <- NULL
ViewPositionBase.jclinitDone <- FALSE
ViewPositionBase.jclinit <- function() {
    if (!ViewPositionBase.jclinitDone) {
        ViewPositionBase.jclinitDone <<- TRUE
        ViewPositionBase.jcell_NULL_VIEW_POSITION <<- ViewPositionBase.jnew_3(0, 0, 0)
    }
    invisible(NULL)
}
ViewPositionBase.jstatic_NULL_VIEW_POSITION <- function() { ViewPositionBase.jclinit(); ViewPositionBase.jcell_NULL_VIEW_POSITION }
ViewPositionBase.jsetstatic_NULL_VIEW_POSITION <- function(jvalue) { ViewPositionBase.jclinit(); ViewPositionBase.jcell_NULL_VIEW_POSITION <<- jvalue; invisible(jvalue) }

ViewPositionBase.jfields <- function(this) {
    invisible(NULL)
}

ViewPositionBase.jinit_3 <- function(this, x, y, z) {
        GPoint.jinit_3(this, x, y, z)
        ViewPositionBase.jfields(this)
    invisible(this)
}
ViewPositionBase.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ViewPositionBase.jclass); ViewPositionBase.jinit_3(this, jp1, jp2, jp3); this }

ViewPositionBase.jvm_getX2_0 <- function(this) {
        return(JR.send(this, "jm_getX_0"))
}
JR.defineMethod(ViewPositionBase.jclass, "jm_getX2_0", ViewPositionBase.jvm_getX2_0)

ViewPositionBase.jvm_getY2_0 <- function(this) {
        return(JR.send(this, "jm_getY_0"))
}
JR.defineMethod(ViewPositionBase.jclass, "jm_getY2_0", ViewPositionBase.jvm_getY2_0)

ViewPositionBase.jvm_getZ2_0 <- function(this) {
        return(JR.send(this, "jm_getZ_0"))
}
JR.defineMethod(ViewPositionBase.jclass, "jm_getZ2_0", ViewPositionBase.jvm_getZ2_0)

ViewPositionBase.jvm_setAllbinaryLayer_1 <- function(this, allbinaryLayer) {
}
JR.defineMethod(ViewPositionBase.jclass, "jm_setAllbinaryLayer_1", ViewPositionBase.jvm_setAllbinaryLayer_1)



