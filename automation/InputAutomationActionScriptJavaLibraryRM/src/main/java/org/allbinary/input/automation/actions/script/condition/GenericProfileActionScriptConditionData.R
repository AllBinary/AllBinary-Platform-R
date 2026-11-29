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
# package org.allbinary.input.automation.actions.script.condition

GenericProfileActionScriptConditionData.jclass <- JR.newClass("GenericProfileActionScriptConditionData", function() JObject.jclass, function() list(),
    list(), FALSE)
GenericProfileActionScriptConditionData.jcell_NAME <- NULL
GenericProfileActionScriptConditionData.jclinitDone <- FALSE
GenericProfileActionScriptConditionData.jclinit <- function() {
    if (!GenericProfileActionScriptConditionData.jclinitDone) {
        GenericProfileActionScriptConditionData.jclinitDone <<- TRUE
        GenericProfileActionScriptConditionData.jcell_NAME <<- "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"
    }
    invisible(NULL)
}
GenericProfileActionScriptConditionData.jstatic_NAME <- function() { GenericProfileActionScriptConditionData.jclinit(); GenericProfileActionScriptConditionData.jcell_NAME }
GenericProfileActionScriptConditionData.jsetstatic_NAME <- function(jvalue) { GenericProfileActionScriptConditionData.jclinit(); GenericProfileActionScriptConditionData.jcell_NAME <<- jvalue; invisible(jvalue) }

GenericProfileActionScriptConditionData.jfields <- function(this) {
    invisible(NULL)
}

GenericProfileActionScriptConditionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GenericProfileActionScriptConditionData.jfields(this)
    invisible(this)
}
GenericProfileActionScriptConditionData.jnew_0 <- function() { this <- JR.newObject(GenericProfileActionScriptConditionData.jclass); GenericProfileActionScriptConditionData.jinit_0(this); this }



