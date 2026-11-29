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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

GenericProfileActionsData.jclass <- JR.newClass("GenericProfileActionsData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionsData.jcell_NAME <- NULL
GenericProfileActionsData.jclinitDone <- FALSE
GenericProfileActionsData.jclinit <- function() {
    if (!GenericProfileActionsData.jclinitDone) {
        GenericProfileActionsData.jclinitDone <<- TRUE
        GenericProfileActionsData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"
    }
    invisible(NULL)
}
GenericProfileActionsData.jstatic_NAME <- function() { GenericProfileActionsData.jclinit(); GenericProfileActionsData.jcell_NAME }
GenericProfileActionsData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionsData.jclinit(); GenericProfileActionsData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileActionsData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionsData.jfields(this)
    invisible(this)
}
GenericProfileActionsData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionsData.jclass); GenericProfileActionsData.jinit_0(this); this }



