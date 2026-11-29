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

NoScoreable.jclass <- JR.newClass("NoScoreable", function() Scoreable.jclass, function() list(),
    list(), FALSE)
NoScoreable.jcell_SINGLETON <- NULL
NoScoreable.jclinitDone <- FALSE
NoScoreable.jclinit <- function() {
    if (!NoScoreable.jclinitDone) {
        NoScoreable.jclinitDone <<- TRUE
        NoScoreable.jcell_SINGLETON <<- NoScoreable.jnew_0()
    }
    invisible(NULL)
}
NoScoreable.jstatic_SINGLETON <- function() { NoScoreable.jclinit(); NoScoreable.jcell_SINGLETON }
NoScoreable.jsetstatic_SINGLETON <- function(jvalue) { NoScoreable.jclinit(); NoScoreable.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoScoreable.jfields <- function(this) {
    invisible(NULL)
}

NoScoreable.jinit_0 <- function(this) {
        Scoreable.jinit_1(this, 0)
        NoScoreable.jfields(this)
    invisible(this)
}
NoScoreable.jnew_0 <- function() { this <- JR.newObject(NoScoreable.jclass); NoScoreable.jinit_0(this); this }

NoScoreable.jm_getInstance_0 <- function() {
        return(NoScoreable.jstatic_SINGLETON())
}

NoScoreable.jvm_addPoints_1 <- function(this, points) {
}
JR.defineMethod(NoScoreable.jclass, "jm_addPoints_1", NoScoreable.jvm_addPoints_1)

NoScoreable.jvm_removePoints_1 <- function(this, points) {
}
JR.defineMethod(NoScoreable.jclass, "jm_removePoints_1", NoScoreable.jvm_removePoints_1)



