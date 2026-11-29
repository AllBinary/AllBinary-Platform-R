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
# package org.allbinary.graphics.j2me.workarea.tools

Points.jclass <- JR.newClass("Points", function() JObject.jclass, function() list(PointsInterface.jclass),
    list(pointVector = NULL), FALSE)
Points.jclinitDone <- FALSE
Points.jclinit <- function() {
    if (!Points.jclinitDone) {
        Points.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Points.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Points.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Points.jfields(this)
        this$pointVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
Points.jnew_0 <- function() { this <- JR.newObject(Points.jclass); Points.jinit_0(this); this }

Points.jvm_init_0 <- function(this) {
        JR.send(this$pointVector, "jm_clear_0")
}
JR.defineMethod(Points.jclass, "jm_init_0", Points.jvm_init_0)

Points.jvm_getPoints_0 <- function(this) {
        return(this$pointVector)
}
JR.defineMethod(Points.jclass, "jm_getPoints_0", Points.jvm_getPoints_0)

Points.jvm_addPoints_1 <- function(this, vector) {
        JR.send(this$pointVector, "jm_addAll2_1", vector)
}
JR.defineMethod(Points.jclass, "jm_addPoints_1", Points.jvm_addPoints_1)

Points.jvm_isValid_0 <- function(this) {
        if (JR.send(this$pointVector, "jm_size_0") > 1) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(Points.jclass, "jm_isValid_0", Points.jvm_isValid_0)

Points.jvm_getSize_0 <- function(this) {
        return(JR.send(this$pointVector, "jm_size_0"))
}
JR.defineMethod(Points.jclass, "jm_getSize_0", Points.jvm_getSize_0)



