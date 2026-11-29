# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

MultipassState.jclass <- JR.newClass("MultipassState", function() JObject.jclass, function() list(),
    list(step = 0, iteration = 0, iteration2 = 0), FALSE)
MultipassState.jclinitDone <- FALSE
MultipassState.jclinit <- function() {
    if (!MultipassState.jclinitDone) {
        MultipassState.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassState.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}
MultipassState.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MultipassState.jfields(this)
    invisible(this)
}
MultipassState.jnew_0 <- function() { this <- JR.newObject(MultipassState.jclass); MultipassState.jinit_0(this); this }



