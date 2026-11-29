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
# package org.allbinary.game.ag.layer.pickup.life

LifeResources.jclass <- JR.newClass("LifeResources", function() JObject.jclass, function() list(),
    list(RESOURCE = NULL), FALSE)
LifeResources.jcell_SINGLETON <- NULL
LifeResources.jclinitDone <- FALSE
LifeResources.jclinit <- function() {
    if (!LifeResources.jclinitDone) {
        LifeResources.jclinitDone <<- TRUE
        LifeResources.jcell_SINGLETON <<- LifeResources.jnew_0()
    }
    invisible(NULL)
}
LifeResources.jstatic_SINGLETON <- function() { LifeResources.jclinit(); LifeResources.jcell_SINGLETON }
LifeResources.jsetstatic_SINGLETON <- function(jvalue) { LifeResources.jclinit(); LifeResources.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

LifeResources.jfields <- function(this) {
    this$RESOURCE <- "life_drop_20_by_20.png"
    invisible(NULL)
}

LifeResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LifeResources.jfields(this)
    invisible(this)
}
LifeResources.jnew_0 <- function() { this <- JR.newObject(LifeResources.jclass); LifeResources.jinit_0(this); this }

LifeResources.jm_getInstance_0 <- function() {
        return(LifeResources.jstatic_SINGLETON())
}



