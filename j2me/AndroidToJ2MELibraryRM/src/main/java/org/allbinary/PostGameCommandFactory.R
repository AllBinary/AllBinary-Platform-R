# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary

PostGameCommandFactory.jclass <- JR.newClass("PostGameCommandFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PostGameCommandFactory.jcell_instance <- NULL
PostGameCommandFactory.jclinitDone <- FALSE
PostGameCommandFactory.jclinit <- function() {
    if (!PostGameCommandFactory.jclinitDone) {
        PostGameCommandFactory.jclinitDone <<- TRUE
        PostGameCommandFactory.jcell_instance <<- PostGameCommandFactory.jnew_0()
    }
    invisible(NULL)
}
PostGameCommandFactory.jstatic_instance <- function() { PostGameCommandFactory.jclinit(); PostGameCommandFactory.jcell_instance }
PostGameCommandFactory.jsetstatic_instance <- function(jvalue) { PostGameCommandFactory.jclinit(); PostGameCommandFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PostGameCommandFactory.jfields <- function(this) {
    invisible(NULL)
}
PostGameCommandFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PostGameCommandFactory.jfields(this)
    invisible(this)
}
PostGameCommandFactory.jnew_0 <- function() { this <- JR.newObject(PostGameCommandFactory.jclass); PostGameCommandFactory.jinit_0(this); this }

PostGameCommandFactory.jm_getInstance_0 <- function() {
        return(PostGameCommandFactory.jstatic_instance())
}

PostGameCommandFactory.jvm_addCommands_1 <- function(this, canvas) {
        operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
        gameCommandsFactory <- GameCommandsFactory.jm_getInstance_0()
        if (!JR.send(operatingSystemInterface, "jm_isOverScan_0")) {
            JR.send(canvas, "jm_addCommand_1", JR.get(gameCommandsFactory, "TOGGLE_KEYBOARD"))
        }
        JR.send(MultiPlayerGameFeatureFactory.jm_getInstance_0(), "jm_addCommands_1", canvas)
}
JR.defineMethod(PostGameCommandFactory.jclass, "jm_addCommands_1", PostGameCommandFactory.jvm_addCommands_1)



