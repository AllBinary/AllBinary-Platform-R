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
# package org.allbinary.logic.java.exception

#ActualPlatform
ExceptionUtil.jclass <- JR.newClass("ExceptionUtil", function() JObject.jclass, function() list(),
    list(NONE = NULL), FALSE)
ExceptionUtil.jcell_instance <- NULL
ExceptionUtil.jcell_PRETEND_EXCEPTION <- NULL
ExceptionUtil.jclinitDone <- FALSE
ExceptionUtil.jclinit <- function() {
    if (!ExceptionUtil.jclinitDone) {
        ExceptionUtil.jclinitDone <<- TRUE
        ExceptionUtil.jcell_instance <<- ExceptionUtil.jnew_0()
        ExceptionUtil.jcell_PRETEND_EXCEPTION <<- Exception.jnew_1("Not Really An Exception")
    }
    invisible(NULL)
}
ExceptionUtil.jstatic_instance <- function() { ExceptionUtil.jclinit(); ExceptionUtil.jcell_instance }
ExceptionUtil.jsetstatic_instance <- function(jvalue) { ExceptionUtil.jclinit(); ExceptionUtil.jcell_instance <<- jvalue; invisible(jvalue) }
ExceptionUtil.jstatic_PRETEND_EXCEPTION <- function() { ExceptionUtil.jclinit(); ExceptionUtil.jcell_PRETEND_EXCEPTION }
ExceptionUtil.jsetstatic_PRETEND_EXCEPTION <- function(jvalue) { ExceptionUtil.jclinit(); ExceptionUtil.jcell_PRETEND_EXCEPTION <<- jvalue; invisible(jvalue) }

ExceptionUtil.jfields <- function(this) {
    this$NONE <- "No Stack Trace"
    invisible(NULL)
}

ExceptionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ExceptionUtil.jfields(this)
    invisible(this)
}
ExceptionUtil.jnew_0 <- function() { this <- JR.newObject(ExceptionUtil.jclass); ExceptionUtil.jinit_0(this); this }

ExceptionUtil.jm_getInstance_0 <- function() {
        return(ExceptionUtil.jstatic_instance())
}

ExceptionUtil.jvm_getStackTrace_1 <- function(this, e) {
        if (!is.null(e)) {
            byteArrayOutputStream <- ByteArrayOutputStream.jnew_0()
            printStream <- PrintStream.jnew_1(byteArrayOutputStream)
            JR.send(e, "jm_printStackTrace_1", printStream)
            output <- JR.toString(byteArrayOutputStream)
            return(JR.newString(output))
        }
        return(this$NONE)
}
JR.defineMethod(ExceptionUtil.jclass, "jm_getStackTrace_1", ExceptionUtil.jvm_getStackTrace_1)



