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
# package org.allbinary.graphics.displayable.screen

AboutCommandProcessor.jclass <- JR.newClass("AboutCommandProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
AboutCommandProcessor.jcell_instance <- NULL
AboutCommandProcessor.jclinitDone <- FALSE
AboutCommandProcessor.jclinit <- function() {
    if (!AboutCommandProcessor.jclinitDone) {
        AboutCommandProcessor.jclinitDone <<- TRUE
        AboutCommandProcessor.jcell_instance <<- AboutCommandProcessor.jnew_0()
    }
    invisible(NULL)
}
AboutCommandProcessor.jstatic_instance <- function() { AboutCommandProcessor.jclinit(); AboutCommandProcessor.jcell_instance }
AboutCommandProcessor.jsetstatic_instance <- function(jvalue) { AboutCommandProcessor.jclinit(); AboutCommandProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

AboutCommandProcessor.jfields <- function(this) {
    invisible(NULL)
}
AboutCommandProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AboutCommandProcessor.jfields(this)
    invisible(this)
}
AboutCommandProcessor.jnew_0 <- function() { this <- JR.newObject(AboutCommandProcessor.jclass); AboutCommandProcessor.jinit_0(this); this }

AboutCommandProcessor.jm_getInstance_0 <- function() {
        return(AboutCommandProcessor.jstatic_instance())
}

AboutCommandProcessor.jvm_process_3 <- function(this, midletCommandListener, command, canvas) {
        JR.send(midletCommandListener, "jm_commandAction_2", command, canvas)
}
JR.defineMethod(AboutCommandProcessor.jclass, "jm_process_3", AboutCommandProcessor.jvm_process_3)



