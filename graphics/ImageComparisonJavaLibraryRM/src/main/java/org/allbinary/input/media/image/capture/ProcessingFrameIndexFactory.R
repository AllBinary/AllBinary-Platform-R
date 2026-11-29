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
# package org.allbinary.input.media.image.capture

ProcessingFrameIndexFactory.jclass <- JR.newClass("ProcessingFrameIndexFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProcessingFrameIndexFactory.jcell_currentFrame <- 0
ProcessingFrameIndexFactory.jclinitDone <- FALSE
ProcessingFrameIndexFactory.jclinit <- function() {
    if (!ProcessingFrameIndexFactory.jclinitDone) {
        ProcessingFrameIndexFactory.jclinitDone <<- TRUE
        ProcessingFrameIndexFactory.jcell_currentFrame <<- 0
    }
    invisible(NULL)
}
ProcessingFrameIndexFactory.jstatic_currentFrame <- function() { ProcessingFrameIndexFactory.jclinit(); ProcessingFrameIndexFactory.jcell_currentFrame }
ProcessingFrameIndexFactory.jsetstatic_currentFrame <- function(jvalue) { ProcessingFrameIndexFactory.jclinit(); ProcessingFrameIndexFactory.jcell_currentFrame <<- jvalue; invisible(jvalue) }

ProcessingFrameIndexFactory.jfields <- function(this) {
    invisible(NULL)
}

ProcessingFrameIndexFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProcessingFrameIndexFactory.jfields(this)
    invisible(this)
}
ProcessingFrameIndexFactory.jnew_0 <- function() { this <- JR.newObject(ProcessingFrameIndexFactory.jclass); ProcessingFrameIndexFactory.jinit_0(this); this }

ProcessingFrameIndexFactory.jm_next_0 <- function() {
        return({ jvalue <- ProcessingFrameIndexFactory.jstatic_currentFrame(); ProcessingFrameIndexFactory.jsetstatic_currentFrame(JR.i64(jvalue + 1)); jvalue })
}



