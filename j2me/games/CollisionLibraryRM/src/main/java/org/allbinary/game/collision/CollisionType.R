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
# package org.allbinary.game.collision

CollisionType.jclass <- JR.newClass("CollisionType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
CollisionType.jclinitDone <- FALSE
CollisionType.jclinit <- function() {
    if (!CollisionType.jclinitDone) {
        CollisionType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollisionType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CollisionType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    CollisionType.jfields(this)
        this$name <- name
    invisible(this)
}
CollisionType.jnew_1 <- function(jp1) { this <- JR.newObject(CollisionType.jclass); CollisionType.jinit_1(this, jp1); this }

CollisionType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(CollisionType.jclass, "jm_toString_0", CollisionType.jvm_toString_0)



