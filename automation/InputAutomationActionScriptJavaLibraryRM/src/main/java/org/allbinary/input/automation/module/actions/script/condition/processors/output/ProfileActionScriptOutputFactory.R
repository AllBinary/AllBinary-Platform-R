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

ProfileActionScriptOutputFactory.jclass <- JR.newClass("ProfileActionScriptOutputFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProfileActionScriptOutputFactory.jclinitDone <- FALSE
ProfileActionScriptOutputFactory.jclinit <- function() {
    if (!ProfileActionScriptOutputFactory.jclinitDone) {
        ProfileActionScriptOutputFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProfileActionScriptOutputFactory.jfields <- function(this) {
    invisible(NULL)
}

ProfileActionScriptOutputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProfileActionScriptOutputFactory.jfields(this)
    invisible(this)
}
ProfileActionScriptOutputFactory.jnew_0 <- function() { this <- JR.newObject(ProfileActionScriptOutputFactory.jclass); ProfileActionScriptOutputFactory.jinit_0(this); this }

ProfileActionScriptOutputFactory.jm_getInstance_1 <- function(node) {
        profileActionScriptOutputInterface <- NULL
        if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(ImageActionScriptOutputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptOutputInterface <- ImageActionScriptOutput.jnew_1(node)
        } else {
            JR.throw(Exception.jnew_1("No Such ActionScript Output"))
        }
        return(profileActionScriptOutputInterface)
}



