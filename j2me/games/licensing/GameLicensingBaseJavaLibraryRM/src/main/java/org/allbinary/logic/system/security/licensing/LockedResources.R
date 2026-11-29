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
# package org.allbinary.logic.system.security.licensing

LockedResources.jclass <- JR.newClass("LockedResources", function() JObject.jclass, function() list(),
    list(LOCKED_DEMO_GAME_FEATURE_RESOURCE = NULL), FALSE)
LockedResources.jcell_instance <- NULL
LockedResources.jclinitDone <- FALSE
LockedResources.jclinit <- function() {
    if (!LockedResources.jclinitDone) {
        LockedResources.jclinitDone <<- TRUE
        LockedResources.jcell_instance <<- LockedResources.jnew_0()
    }
    invisible(NULL)
}
LockedResources.jstatic_instance <- function() { LockedResources.jclinit(); LockedResources.jcell_instance }
LockedResources.jsetstatic_instance <- function(jvalue) { LockedResources.jclinit(); LockedResources.jcell_instance <<- jvalue; invisible(jvalue) }

LockedResources.jfields <- function(this) {
    this$LOCKED_DEMO_GAME_FEATURE_RESOURCE <- "/locked_demo_game_feature_64_by_64.png"
    invisible(NULL)
}
LockedResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LockedResources.jfields(this)
    invisible(this)
}
LockedResources.jnew_0 <- function() { this <- JR.newObject(LockedResources.jclass); LockedResources.jinit_0(this); this }

LockedResources.jm_getInstance_0 <- function() {
        return(LockedResources.jstatic_instance())
}



