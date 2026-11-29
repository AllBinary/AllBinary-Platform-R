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
# package org.allbinary.input.automation.log

FrameLog.jclass <- JR.newClass("FrameLog", function() JObject.jclass, function() list(),
    list(frame = NULL, infoStringBuffer = NULL, actionsStringBuffer = NULL), FALSE)
FrameLog.jcell_frameBytes <- NULL
FrameLog.jcell_info <- NULL
FrameLog.jcell_actions <- NULL
FrameLog.jclinitDone <- FALSE
FrameLog.jclinit <- function() {
    if (!FrameLog.jclinitDone) {
        FrameLog.jclinitDone <<- TRUE
        FrameLog.jcell_frameBytes <<- JR.getBytes("Frame: ")
        FrameLog.jcell_info <<- JR.getBytes("Info: \n")
        FrameLog.jcell_actions <<- JR.getBytes("Actions: \n")
    }
    invisible(NULL)
}
FrameLog.jstatic_frameBytes <- function() { FrameLog.jclinit(); FrameLog.jcell_frameBytes }
FrameLog.jsetstatic_frameBytes <- function(jvalue) { FrameLog.jclinit(); FrameLog.jcell_frameBytes <<- jvalue; invisible(jvalue) }
FrameLog.jstatic_info <- function() { FrameLog.jclinit(); FrameLog.jcell_info }
FrameLog.jsetstatic_info <- function(jvalue) { FrameLog.jclinit(); FrameLog.jcell_info <<- jvalue; invisible(jvalue) }
FrameLog.jstatic_actions <- function() { FrameLog.jclinit(); FrameLog.jcell_actions }
FrameLog.jsetstatic_actions <- function(jvalue) { FrameLog.jclinit(); FrameLog.jcell_actions <<- jvalue; invisible(jvalue) }

FrameLog.jfields <- function(this) {
    invisible(NULL)
    this$infoStringBuffer <- StringMaker.jnew_0()
    this$actionsStringBuffer <- StringMaker.jnew_0()
    invisible(NULL)
}

FrameLog.jinit_1 <- function(this, frame) {
    JObject.jinit_0(this)
    FrameLog.jfields(this)
        this$frame <- frame
    invisible(this)
}
FrameLog.jnew_1 <- function(jp1) { this <- JR.newObject(FrameLog.jclass); FrameLog.jinit_1(this, jp1); this }

FrameLog.jvm_addInfo_1 <- function(this, infoString) {
        JR.send(this$infoStringBuffer, "jm_append_1", infoString)
}
JR.defineMethod(FrameLog.jclass, "jm_addInfo_1", FrameLog.jvm_addInfo_1)

FrameLog.jvm_addActions_1 <- function(this, vectorOfStrings) {
        size <- JR.send(vectorOfStrings, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_addAction_1", JR.send(vectorOfStrings, "jm_get_1", index))
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(FrameLog.jclass, "jm_addActions_1", FrameLog.jvm_addActions_1)

FrameLog.jvm_addAction_1 <- function(this, action) {
        JR.send(this$actionsStringBuffer, "jm_append_1", action)
        JR.send(this$actionsStringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
}
JR.defineMethod(FrameLog.jclass, "jm_addAction_1", FrameLog.jvm_addAction_1)

FrameLog.jvm_write_0 <- function(this) {
        filePathStringBuffer <- StringMaker.jnew_0()
        JR.send(filePathStringBuffer, "jm_append_1", ImageOutputData.jstatic_SAVE_PATH())
        JR.send(filePathStringBuffer, "jm_append_1", LongUtil.jm_fillIn_1(JR.toString(this$frame)))
        JR.send(filePathStringBuffer, "jm_append_1", ".txt")
        filePath <- JR.toString(filePathStringBuffer)
        fileOutputStream <- FileOutputStream.jnew_1(File.jnew_1(filePath))
        JR.send(fileOutputStream, "jm_write_1", FrameLog.jstatic_frameBytes())
        JR.send(fileOutputStream, "jm_write_1", JR.getBytes(JR.toString(JR.send(this, "jm_getFrame_0"))))
        JR.send(fileOutputStream, "jm_write_1", 10)
        JR.send(fileOutputStream, "jm_write_1", FrameLog.jstatic_info())
        JR.send(fileOutputStream, "jm_write_1", JR.getBytes(JR.toString(this$infoStringBuffer)))
        JR.send(fileOutputStream, "jm_write_1", 10)
        JR.send(fileOutputStream, "jm_write_1", FrameLog.jstatic_actions())
        JR.send(fileOutputStream, "jm_write_1", JR.getBytes(JR.toString(this$actionsStringBuffer)))
        JR.send(fileOutputStream, "jm_close_0")
}
JR.defineMethod(FrameLog.jclass, "jm_write_0", FrameLog.jvm_write_0)

FrameLog.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(FrameLog.jclass, "jm_getFrame_0", FrameLog.jvm_getFrame_0)



