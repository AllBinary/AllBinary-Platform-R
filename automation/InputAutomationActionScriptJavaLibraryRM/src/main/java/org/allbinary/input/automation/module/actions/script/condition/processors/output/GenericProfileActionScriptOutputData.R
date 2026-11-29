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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

GenericProfileActionScriptOutputData.jclass <- JR.newClass("GenericProfileActionScriptOutputData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionScriptOutputData.jcell_NAME <- NULL
GenericProfileActionScriptOutputData.jcell_TYPE <- NULL
GenericProfileActionScriptOutputData.jclinitDone <- FALSE
GenericProfileActionScriptOutputData.jclinit <- function() {
    if (!GenericProfileActionScriptOutputData.jclinitDone) {
        GenericProfileActionScriptOutputData.jclinitDone <<- TRUE
        GenericProfileActionScriptOutputData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"
        GenericProfileActionScriptOutputData.jcell_TYPE <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"
    }
    invisible(NULL)
}
GenericProfileActionScriptOutputData.jstatic_NAME <- function() { GenericProfileActionScriptOutputData.jclinit(); GenericProfileActionScriptOutputData.jcell_NAME }
GenericProfileActionScriptOutputData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionScriptOutputData.jclinit(); GenericProfileActionScriptOutputData.jcell_NAME <<- jvalue; invisible(jvalue) }
GenericProfileActionScriptOutputData.jstatic_TYPE <- function() { GenericProfileActionScriptOutputData.jclinit(); GenericProfileActionScriptOutputData.jcell_TYPE }
GenericProfileActionScriptOutputData.jsetstatic_TYPE <- function(jvalue) { GenericProfileActionScriptOutputData.jclinit(); GenericProfileActionScriptOutputData.jcell_TYPE <<- jvalue; invisible(jvalue) }

GenericProfileActionScriptOutputData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionScriptOutputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionScriptOutputData.jfields(this)
    invisible(this)
}
GenericProfileActionScriptOutputData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionScriptOutputData.jclass); GenericProfileActionScriptOutputData.jinit_0(this); this }



