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
# package org.allbinary.graphics.displayable.screen

ScreenRepaintProcessorFactory.jclass <- JR.newClass("ScreenRepaintProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ScreenRepaintProcessorFactory.jcell_instance <- NULL
ScreenRepaintProcessorFactory.jclinitDone <- FALSE
ScreenRepaintProcessorFactory.jclinit <- function() {
    if (!ScreenRepaintProcessorFactory.jclinitDone) {
        ScreenRepaintProcessorFactory.jclinitDone <<- TRUE
        ScreenRepaintProcessorFactory.jcell_instance <<- ScreenRepaintProcessorFactory.jnew_0()
    }
    invisible(NULL)
}
ScreenRepaintProcessorFactory.jstatic_instance <- function() { ScreenRepaintProcessorFactory.jclinit(); ScreenRepaintProcessorFactory.jcell_instance }
ScreenRepaintProcessorFactory.jsetstatic_instance <- function(jvalue) { ScreenRepaintProcessorFactory.jclinit(); ScreenRepaintProcessorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenRepaintProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}

ScreenRepaintProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenRepaintProcessorFactory.jfields(this)
    invisible(this)
}
ScreenRepaintProcessorFactory.jnew_0 <- function() { this <- JR.newObject(ScreenRepaintProcessorFactory.jclass); ScreenRepaintProcessorFactory.jinit_0(this); this }

ScreenRepaintProcessorFactory.jm_getInstance_0 <- function() {
        return(ScreenRepaintProcessorFactory.jstatic_instance())
}

ScreenRepaintProcessorFactory.jvm_create_1 <- function(this, displayable) {
        if (!J2MEUtil.jm_isJ2ME_0()) {
            return(ScreenRepaintProcessor.jnew_1(displayable))
        } else {
            return(Processor.jm_getInstance_0())
        }
}
JR.defineMethod(ScreenRepaintProcessorFactory.jclass, "jm_create_1", ScreenRepaintProcessorFactory.jvm_create_1)



