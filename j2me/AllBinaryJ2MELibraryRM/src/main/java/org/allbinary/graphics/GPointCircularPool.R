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
# package org.allbinary.graphics

GPointCircularPool.jclass <- JR.newClass("GPointCircularPool", function() BaseCircularPool.jclass, function() list(),
    list(), FALSE)
GPointCircularPool.jclinitDone <- FALSE
GPointCircularPool.jclinit <- function() {
    if (!GPointCircularPool.jclinitDone) {
        GPointCircularPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GPointCircularPool.jfields <- function(this) {
    invisible(NULL)
}

GPointCircularPool.jinit_1 <- function(this, size) {
    BaseCircularPool.jinit_0(this)
    GPointCircularPool.jfields(this)
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(size)
        this$OBJECT_ARRAY <- JR.newArray(NULL, size)
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            JR.aset(this$OBJECT_ARRAY, index, CustomGPoint.jm_getInstance3_2(0, 0))
                index <- JR.i32(index - 1)
            }
        }
    invisible(this)
}
GPointCircularPool.jnew_1 <- function(jp1) { this <- JR.newObject(GPointCircularPool.jclass); GPointCircularPool.jinit_1(this, jp1); this }



