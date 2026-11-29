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
# package org.allbinary.game.ag.layer.pickup.health

HealthResources.jclass <- JR.newClass("HealthResources", function() JObject.jclass, function() list(),
    list(RESOURCE = NULL), FALSE)
HealthResources.jcell_SINGLETON <- NULL
HealthResources.jclinitDone <- FALSE
HealthResources.jclinit <- function() {
    if (!HealthResources.jclinitDone) {
        HealthResources.jclinitDone <<- TRUE
        HealthResources.jcell_SINGLETON <<- HealthResources.jnew_0()
    }
    invisible(NULL)
}
HealthResources.jstatic_SINGLETON <- function() { HealthResources.jclinit(); HealthResources.jcell_SINGLETON }
HealthResources.jsetstatic_SINGLETON <- function(jvalue) { HealthResources.jclinit(); HealthResources.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

HealthResources.jfields <- function(this) {
    this$RESOURCE <- "health_drop_20_by_20.png"
    invisible(NULL)
}

HealthResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HealthResources.jfields(this)
    invisible(this)
}
HealthResources.jnew_0 <- function() { this <- JR.newObject(HealthResources.jclass); HealthResources.jinit_0(this); this }

HealthResources.jm_getInstance_0 <- function() {
        return(HealthResources.jstatic_SINGLETON())
}



