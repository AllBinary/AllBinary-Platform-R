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
# package org.allbinary.input.automation.actions.script.condition.processors

GenericProfileActionScriptProcessorData.jclass <- JR.newClass("GenericProfileActionScriptProcessorData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionScriptProcessorData.jcell_NAME <- NULL
GenericProfileActionScriptProcessorData.jclinitDone <- FALSE
GenericProfileActionScriptProcessorData.jclinit <- function() {
    if (!GenericProfileActionScriptProcessorData.jclinitDone) {
        GenericProfileActionScriptProcessorData.jclinitDone <<- TRUE
        GenericProfileActionScriptProcessorData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"
    }
    invisible(NULL)
}
GenericProfileActionScriptProcessorData.jstatic_NAME <- function() { GenericProfileActionScriptProcessorData.jclinit(); GenericProfileActionScriptProcessorData.jcell_NAME }
GenericProfileActionScriptProcessorData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionScriptProcessorData.jclinit(); GenericProfileActionScriptProcessorData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileActionScriptProcessorData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionScriptProcessorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionScriptProcessorData.jfields(this)
    invisible(this)
}
GenericProfileActionScriptProcessorData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionScriptProcessorData.jclass); GenericProfileActionScriptProcessorData.jinit_0(this); this }



