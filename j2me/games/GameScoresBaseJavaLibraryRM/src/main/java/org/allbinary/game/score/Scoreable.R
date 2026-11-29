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
# package org.allbinary.game.score

Scoreable.jclass <- JR.newClass("Scoreable", function() JObject.jclass, function() list(ScoreableInterface.jclass),
    list(points = 0), FALSE)
Scoreable.jcell_ID <- NULL
Scoreable.jclinitDone <- FALSE
Scoreable.jclinit <- function() {
    if (!Scoreable.jclinitDone) {
        Scoreable.jclinitDone <<- TRUE
        Scoreable.jcell_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 3)
    }
    invisible(NULL)
}
Scoreable.jstatic_ID <- function() { Scoreable.jclinit(); Scoreable.jcell_ID }
Scoreable.jsetstatic_ID <- function(jvalue) { Scoreable.jclinit(); Scoreable.jcell_ID <<- jvalue; invisible(jvalue) }

Scoreable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Scoreable.jinit_1 <- function(this, points) {
    JObject.jinit_0(this)
    Scoreable.jfields(this)
        this$points <- points
    invisible(this)
}
Scoreable.jnew_1 <- function(jp1) { this <- JR.newObject(Scoreable.jclass); Scoreable.jinit_1(this, jp1); this }

Scoreable.jvm_addPoints_1 <- function(this, points) {
        this$points <- JR.i32(this$points + (points))
}
JR.defineMethod(Scoreable.jclass, "jm_addPoints_1", Scoreable.jvm_addPoints_1)

Scoreable.jvm_removePoints_1 <- function(this, points) {
        this$points <- JR.i32(this$points - (points))
}
JR.defineMethod(Scoreable.jclass, "jm_removePoints_1", Scoreable.jvm_removePoints_1)

Scoreable.jvm_setPoints_1 <- function(this, points) {
        this$points <- points
}
JR.defineMethod(Scoreable.jclass, "jm_setPoints_1", Scoreable.jvm_setPoints_1)

Scoreable.jvm_getPoints_0 <- function(this) {
        return(this$points)
}
JR.defineMethod(Scoreable.jclass, "jm_getPoints_0", Scoreable.jvm_getPoints_0)



