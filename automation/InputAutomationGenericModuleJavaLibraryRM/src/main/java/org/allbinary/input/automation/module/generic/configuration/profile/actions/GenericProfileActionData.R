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

GenericProfileActionData.jclass <- JR.newClass("GenericProfileActionData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionData.jcell_NAME <- NULL
GenericProfileActionData.jcell_SCRIPT <- NULL
GenericProfileActionData.jclinitDone <- FALSE
GenericProfileActionData.jclinit <- function() {
    if (!GenericProfileActionData.jclinitDone) {
        GenericProfileActionData.jclinitDone <<- TRUE
        GenericProfileActionData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
        GenericProfileActionData.jcell_SCRIPT <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
    }
    invisible(NULL)
}
GenericProfileActionData.jstatic_NAME <- function() { GenericProfileActionData.jclinit(); GenericProfileActionData.jcell_NAME }
GenericProfileActionData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionData.jclinit(); GenericProfileActionData.jcell_NAME <<- jvalue; invisible(jvalue) }
GenericProfileActionData.jstatic_SCRIPT <- function() { GenericProfileActionData.jclinit(); GenericProfileActionData.jcell_SCRIPT }
GenericProfileActionData.jsetstatic_SCRIPT <- function(jvalue) { GenericProfileActionData.jclinit(); GenericProfileActionData.jcell_SCRIPT <<- jvalue; invisible(jvalue) }

GenericProfileActionData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionData.jfields(this)
    invisible(this)
}
GenericProfileActionData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionData.jclass); GenericProfileActionData.jinit_0(this); this }



