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
# package org.allbinary.thread

ThreadPoolStrings.jclass <- JR.newClass("ThreadPoolStrings", function() JObject.jclass, function() list(),
    list(ADD_TASK = NULL, START_TASK = NULL, COMPLETE_TASK = NULL), FALSE)
ThreadPoolStrings.jcell_instance <- NULL
ThreadPoolStrings.jclinitDone <- FALSE
ThreadPoolStrings.jclinit <- function() {
    if (!ThreadPoolStrings.jclinitDone) {
        ThreadPoolStrings.jclinitDone <<- TRUE
        ThreadPoolStrings.jcell_instance <<- ThreadPoolStrings.jnew_0()
    }
    invisible(NULL)
}
ThreadPoolStrings.jstatic_instance <- function() { ThreadPoolStrings.jclinit(); ThreadPoolStrings.jcell_instance }
ThreadPoolStrings.jsetstatic_instance <- function(jvalue) { ThreadPoolStrings.jclinit(); ThreadPoolStrings.jcell_instance <<- jvalue; invisible(jvalue) }

ThreadPoolStrings.jfields <- function(this) {
    this$ADD_TASK <- "addTask"
    this$START_TASK <- "Started Task: "
    this$COMPLETE_TASK <- "Completed Task: "
    invisible(NULL)
}
ThreadPoolStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ThreadPoolStrings.jfields(this)
    invisible(this)
}
ThreadPoolStrings.jnew_0 <- function() { this <- JR.newObject(ThreadPoolStrings.jclass); ThreadPoolStrings.jinit_0(this); this }

ThreadPoolStrings.jm_getInstance_0 <- function() {
        return(ThreadPoolStrings.jstatic_instance())
}



