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

PointFactory.jclass <- JR.newClass("PointFactory", function() JObject.jclass, function() list(),
    list(ZERO_ZERO = NULL), FALSE)
PointFactory.jcell_instance <- NULL
PointFactory.jclinitDone <- FALSE
PointFactory.jclinit <- function() {
    if (!PointFactory.jclinitDone) {
        PointFactory.jclinitDone <<- TRUE
        PointFactory.jcell_instance <<- PointFactory.jnew_0()
    }
    invisible(NULL)
}
PointFactory.jstatic_instance <- function() { PointFactory.jclinit(); PointFactory.jcell_instance }
PointFactory.jsetstatic_instance <- function(jvalue) { PointFactory.jclinit(); PointFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PointFactory.jfields <- function(this) {
    this$ZERO_ZERO <- JR.send(this, "jm_createXYZ_3", 0, 0, 0)
    invisible(NULL)
}

PointFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointFactory.jfields(this)
    invisible(this)
}
PointFactory.jnew_0 <- function() { this <- JR.newObject(PointFactory.jclass); PointFactory.jinit_0(this); this }

PointFactory.jm_getInstance_0 <- function() {
        return(PointFactory.jstatic_instance())
}

PointFactory.jvm_init_0 <- function(this) {
}
JR.defineMethod(PointFactory.jclass, "jm_init_0", PointFactory.jvm_init_0)

PointFactory.jvm_createXY_2 <- function(this, x, y) {
        return(GPoint.jnew_3(x, y, 0))
}
JR.defineMethod(PointFactory.jclass, "jm_createXY_2", PointFactory.jvm_createXY_2)

PointFactory.jvm_createXYZ_3 <- function(this, x, y, z) {
        return(GPoint.jnew_3(x, y, z))
}
JR.defineMethod(PointFactory.jclass, "jm_createXYZ_3", PointFactory.jvm_createXYZ_3)



