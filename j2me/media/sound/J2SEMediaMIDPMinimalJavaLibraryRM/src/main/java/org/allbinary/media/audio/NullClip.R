# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.media.audio

NullClip.jclass <- JR.newClass("NullClip", function() JObject.jclass, function() list(Clip.jclass),
    list(), FALSE)
NullClip.jcell_NULL_CONTROL <- NULL
NullClip.jclinitDone <- FALSE
NullClip.jclinit <- function() {
    if (!NullClip.jclinitDone) {
        NullClip.jclinitDone <<- TRUE
        NullClip.jcell_NULL_CONTROL <<- NullJ2SEControl.jnew_1(JR.get(BooleanControl.jstatic_Type(), "MUTE"))
    }
    invisible(NULL)
}
NullClip.jstatic_NULL_CONTROL <- function() { NullClip.jclinit(); NullClip.jcell_NULL_CONTROL }
NullClip.jsetstatic_NULL_CONTROL <- function(jvalue) { NullClip.jclinit(); NullClip.jcell_NULL_CONTROL <<- jvalue; invisible(jvalue) }

NullClip.jfields <- function(this) {
    invisible(NULL)
}
NullClip.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullClip.jfields(this)
    invisible(this)
}
NullClip.jnew_0 <- function() { this <- JR.newObject(NullClip.jclass); NullClip.jinit_0(this); this }

NullClip.jvm_open_4 <- function(this, format, data, offset, bufferSize) {
}
JR.defineMethod(NullClip.jclass, "jm_open_4", NullClip.jvm_open_4)

NullClip.jvm_open_1 <- function(this, stream) {
}
JR.defineMethod(NullClip.jclass, "jm_open_1", NullClip.jvm_open_1)

NullClip.jvm_getFrameLength_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getFrameLength_0", NullClip.jvm_getFrameLength_0)

NullClip.jvm_getMicrosecondLength_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getMicrosecondLength_0", NullClip.jvm_getMicrosecondLength_0)

NullClip.jvm_setFramePosition_1 <- function(this, frames) {
}
JR.defineMethod(NullClip.jclass, "jm_setFramePosition_1", NullClip.jvm_setFramePosition_1)

NullClip.jvm_setMicrosecondPosition_1 <- function(this, microseconds) {
}
JR.defineMethod(NullClip.jclass, "jm_setMicrosecondPosition_1", NullClip.jvm_setMicrosecondPosition_1)

NullClip.jvm_setLoopPoints_2 <- function(this, start, end) {
}
JR.defineMethod(NullClip.jclass, "jm_setLoopPoints_2", NullClip.jvm_setLoopPoints_2)

NullClip.jvm_loop_1 <- function(this, count) {
}
JR.defineMethod(NullClip.jclass, "jm_loop_1", NullClip.jvm_loop_1)

NullClip.jvm_drain_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_drain_0", NullClip.jvm_drain_0)

NullClip.jvm_flush_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_flush_0", NullClip.jvm_flush_0)

NullClip.jvm_start_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_start_0", NullClip.jvm_start_0)

NullClip.jvm_stop_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_stop_0", NullClip.jvm_stop_0)

NullClip.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullClip.jclass, "jm_isRunning_0", NullClip.jvm_isRunning_0)

NullClip.jvm_isActive_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullClip.jclass, "jm_isActive_0", NullClip.jvm_isActive_0)

NullClip.jvm_getFormat_0 <- function(this) {
        return(NullAudioFormat.jstatic_NULL_AUDIO_FORMAT())
}
JR.defineMethod(NullClip.jclass, "jm_getFormat_0", NullClip.jvm_getFormat_0)

NullClip.jvm_getBufferSize_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getBufferSize_0", NullClip.jvm_getBufferSize_0)

NullClip.jvm_available_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_available_0", NullClip.jvm_available_0)

NullClip.jvm_getFramePosition_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getFramePosition_0", NullClip.jvm_getFramePosition_0)

NullClip.jvm_getLongFramePosition_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getLongFramePosition_0", NullClip.jvm_getLongFramePosition_0)

NullClip.jvm_getMicrosecondPosition_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullClip.jclass, "jm_getMicrosecondPosition_0", NullClip.jvm_getMicrosecondPosition_0)

NullClip.jvm_getLevel_0 <- function(this) {
        return(0.0)
}
JR.defineMethod(NullClip.jclass, "jm_getLevel_0", NullClip.jvm_getLevel_0)

NullClip.jvm_getLineInfo_0 <- function(this) {
        return(Info.jnew_2(JR.className(this), NullAudioFormat.jstatic_NULL_AUDIO_FORMAT()))
}
JR.defineMethod(NullClip.jclass, "jm_getLineInfo_0", NullClip.jvm_getLineInfo_0)

NullClip.jvm_open_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_open_0", NullClip.jvm_open_0)

NullClip.jvm_close_0 <- function(this) {
}
JR.defineMethod(NullClip.jclass, "jm_close_0", NullClip.jvm_close_0)

NullClip.jvm_isOpen_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullClip.jclass, "jm_isOpen_0", NullClip.jvm_isOpen_0)

NullClip.jvm_getControls_0 <- function(this) {
        return(JR.newArray(NULL, 0))
}
JR.defineMethod(NullClip.jclass, "jm_getControls_0", NullClip.jvm_getControls_0)

NullClip.jvm_isControlSupported_1 <- function(this, control) {
        return(FALSE)
}
JR.defineMethod(NullClip.jclass, "jm_isControlSupported_1", NullClip.jvm_isControlSupported_1)

NullClip.jvm_getControl_1 <- function(this, control) {
        return(NullClip.jstatic_NULL_CONTROL())
}
JR.defineMethod(NullClip.jclass, "jm_getControl_1", NullClip.jvm_getControl_1)

NullClip.jvm_addLineListener_1 <- function(this, listener) {
}
JR.defineMethod(NullClip.jclass, "jm_addLineListener_1", NullClip.jvm_addLineListener_1)

NullClip.jvm_removeLineListener_1 <- function(this, listener) {
}
JR.defineMethod(NullClip.jclass, "jm_removeLineListener_1", NullClip.jvm_removeLineListener_1)



