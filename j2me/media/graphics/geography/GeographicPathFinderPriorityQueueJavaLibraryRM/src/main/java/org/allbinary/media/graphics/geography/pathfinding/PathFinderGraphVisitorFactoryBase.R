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
# package org.allbinary.media.graphics.geography.pathfinding

PathFinderGraphVisitorFactoryBase.jclass <- JR.newClass("PathFinderGraphVisitorFactoryBase", function() JObject.jclass, function() list(),
    list(), FALSE)
PathFinderGraphVisitorFactoryBase.jclinitDone <- FALSE
PathFinderGraphVisitorFactoryBase.jclinit <- function() {
    if (!PathFinderGraphVisitorFactoryBase.jclinitDone) {
        PathFinderGraphVisitorFactoryBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinderGraphVisitorFactoryBase.jfields <- function(this) {
    invisible(NULL)
}
PathFinderGraphVisitorFactoryBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathFinderGraphVisitorFactoryBase.jfields(this)
    invisible(this)
}
PathFinderGraphVisitorFactoryBase.jnew_0 <- function() { this <- JR.newObject(PathFinderGraphVisitorFactoryBase.jclass); PathFinderGraphVisitorFactoryBase.jinit_0(this); this }

PathFinderGraphVisitorFactoryBase.jvm_getInstance_1 <- function(this, geographicMapInterface) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinderGraphVisitorFactoryBase.jclass, "jm_getInstance_1", PathFinderGraphVisitorFactoryBase.jvm_getInstance_1)



