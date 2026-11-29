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
# package org.allbinary.input.automation.actions.script.condition.processors.input

GenericProfileActionScriptInputData.jclass <- JR.newClass("GenericProfileActionScriptInputData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionScriptInputData.jcell_NAME <- NULL
GenericProfileActionScriptInputData.jcell_TYPE <- NULL
GenericProfileActionScriptInputData.jcell_DELAY <- NULL
GenericProfileActionScriptInputData.jclinitDone <- FALSE
GenericProfileActionScriptInputData.jclinit <- function() {
    if (!GenericProfileActionScriptInputData.jclinitDone) {
        GenericProfileActionScriptInputData.jclinitDone <<- TRUE
        GenericProfileActionScriptInputData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"
        GenericProfileActionScriptInputData.jcell_TYPE <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"
        GenericProfileActionScriptInputData.jcell_DELAY <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"
    }
    invisible(NULL)
}
GenericProfileActionScriptInputData.jstatic_NAME <- function() { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_NAME }
GenericProfileActionScriptInputData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_NAME <<- jvalue; invisible(jvalue) }
GenericProfileActionScriptInputData.jstatic_TYPE <- function() { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_TYPE }
GenericProfileActionScriptInputData.jsetstatic_TYPE <- function(jvalue) { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_TYPE <<- jvalue; invisible(jvalue) }
GenericProfileActionScriptInputData.jstatic_DELAY <- function() { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_DELAY }
GenericProfileActionScriptInputData.jsetstatic_DELAY <- function(jvalue) { GenericProfileActionScriptInputData.jclinit(); GenericProfileActionScriptInputData.jcell_DELAY <<- jvalue; invisible(jvalue) }

GenericProfileActionScriptInputData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionScriptInputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionScriptInputData.jfields(this)
    invisible(this)
}
GenericProfileActionScriptInputData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionScriptInputData.jclass); GenericProfileActionScriptInputData.jinit_0(this); this }



