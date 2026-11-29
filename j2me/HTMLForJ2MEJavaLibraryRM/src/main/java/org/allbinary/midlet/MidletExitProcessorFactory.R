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
# package org.allbinary.midlet

MidletExitProcessorFactory.jclass <- JR.newClass("MidletExitProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
MidletExitProcessorFactory.jcell_instance <- NULL
MidletExitProcessorFactory.jclinitDone <- FALSE
MidletExitProcessorFactory.jclinit <- function() {
    if (!MidletExitProcessorFactory.jclinitDone) {
        MidletExitProcessorFactory.jclinitDone <<- TRUE
        MidletExitProcessorFactory.jcell_instance <<- MidletExitProcessorFactory.jnew_0()
    }
    invisible(NULL)
}
MidletExitProcessorFactory.jstatic_instance <- function() { MidletExitProcessorFactory.jclinit(); MidletExitProcessorFactory.jcell_instance }
MidletExitProcessorFactory.jsetstatic_instance <- function(jvalue) { MidletExitProcessorFactory.jclinit(); MidletExitProcessorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

MidletExitProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
MidletExitProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MidletExitProcessorFactory.jfields(this)
    invisible(this)
}
MidletExitProcessorFactory.jnew_0 <- function() { this <- JR.newObject(MidletExitProcessorFactory.jclass); MidletExitProcessorFactory.jinit_0(this); this }

MidletExitProcessorFactory.jm_getInstance_0 <- function() {
        return(MidletExitProcessorFactory.jstatic_instance())
}

MidletExitProcessorFactory.jvm_getExitInstance_1 <- function(this, midlet) {
        if (AppletUtil.jm_isAppletLoader_1(midlet) || J2MEUtil.jm_isJ2ME_0()) {
            return(Processor.jm_getInstance_0())
        } else {
            return(MidletExitProcessor.jnew_1(midlet))
        }
}
JR.defineMethod(MidletExitProcessorFactory.jclass, "jm_getExitInstance_1", MidletExitProcessorFactory.jvm_getExitInstance_1)



