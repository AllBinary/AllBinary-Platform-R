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
# package org.allbinary.string

CommonStrings.jclass <- JR.newClass("CommonStrings", function() JObject.jclass, function() list(),
    list(EMPTY = NULL, CREATE_IMAGE = NULL, PLEASE_WAIT = NULL, PLEASE_WAIT_FOR_SERVER = NULL, PERIODS = NULL, LOADING = NULL, CONSTRUCTOR = NULL, START = NULL, END = NULL, EXCEPTION = NULL, EXCEPTION_LABEL = NULL, CLEANUP = NULL, INIT = NULL, CLOSE = NULL, UP = NULL, DOWN = NULL, LEFT = NULL, RIGHT = NULL, DIRECTION_NAME = NULL, CREATE = NULL, REMOVE = NULL, UPDATE = NULL, DELETE = NULL, delete = NULL, LOAD = NULL, SAVE = NULL, ADD = NULL, DROP = NULL, INSERT = NULL, VISIT = NULL, START_METHOD_NAME = NULL, END_METHOD_NAME = NULL, GET = NULL, PROCESS = NULL, GET_INSTANCE = NULL, GET_LIST = NULL, RUN = NULL, START_RUNNABLE = NULL, RUNNING = NULL, END_RUNNABLE = NULL, DISABLE = NULL, ENABLE = NULL, SUCCESS = NULL, FAILURE = NULL, NOT_IMPLEMENTED = NULL, UNKNOWN = NULL, ON_EVENT = NULL, IS_VALID = NULL, TOSTRING = NULL, ADD_LISTENER = NULL, REMOVE_LISTENER = NULL, SIZE = NULL), FALSE)
CommonStrings.jcell_instance <- NULL
CommonStrings.jclinitDone <- FALSE
CommonStrings.jclinit <- function() {
    if (!CommonStrings.jclinitDone) {
        CommonStrings.jclinitDone <<- TRUE
        CommonStrings.jcell_instance <<- CommonStrings.jnew_0()
    }
    invisible(NULL)
}
CommonStrings.jstatic_instance <- function() { CommonStrings.jclinit(); CommonStrings.jcell_instance }
CommonStrings.jsetstatic_instance <- function(jvalue) { CommonStrings.jclinit(); CommonStrings.jcell_instance <<- jvalue; invisible(jvalue) }

CommonStrings.jfields <- function(this) {
    this$EMPTY <- "Empty"
    this$CREATE_IMAGE <- "createImage"
    this$PLEASE_WAIT <- "Please Wait"
    this$PLEASE_WAIT_FOR_SERVER <- "Please Wait Getting Data From Server..."
    this$PERIODS <- "..."
    this$LOADING <- "Loading..."
    this$CONSTRUCTOR <- "Constructor"
    this$START <- "Start"
    this$END <- "End"
    this$EXCEPTION <- "Exception"
    this$EXCEPTION_LABEL <- "Exception: "
    this$CLEANUP <- "cleanup"
    this$INIT <- "init"
    this$CLOSE <- "close"
    this$UP <- "up"
    this$DOWN <- "down"
    this$LEFT <- "left"
    this$RIGHT <- "right"
    this$DIRECTION_NAME <- JR.arrayOf(list(), this$DOWN, this$LEFT, this$RIGHT, this$UP)
    this$CREATE <- "Create"
    this$REMOVE <- "Remove"
    this$UPDATE <- "Update"
    this$DELETE <- "Delete"
    this$delete <- "delete"
    this$LOAD <- "load"
    this$SAVE <- "save"
    this$ADD <- "Add"
    this$DROP <- "Drop"
    this$INSERT <- "Insert"
    this$VISIT <- "visit"
    this$START_METHOD_NAME <- this$START
    this$END_METHOD_NAME <- "end"
    this$GET <- "get"
    this$PROCESS <- "process"
    this$GET_INSTANCE <- "getInstance"
    this$GET_LIST <- "getList"
    this$RUN <- "run"
    this$START_RUNNABLE <- "Start Runnable"
    this$RUNNING <- "Running"
    this$END_RUNNABLE <- "End Runnable"
    this$DISABLE <- "disable"
    this$ENABLE <- "enable"
    this$SUCCESS <- "Command Success"
    this$FAILURE <- "Command Failed"
    this$NOT_IMPLEMENTED <- "Not Implemented"
    this$UNKNOWN <- "Unknown"
    this$ON_EVENT <- "onEvent"
    this$IS_VALID <- "isValid"
    this$TOSTRING <- "toString"
    this$ADD_LISTENER <- "addListener"
    this$REMOVE_LISTENER <- "removeListener"
    this$SIZE <- "size"
    invisible(NULL)
}
CommonStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonStrings.jfields(this)
    invisible(this)
}
CommonStrings.jnew_0 <- function() { this <- JR.newObject(CommonStrings.jclass); CommonStrings.jinit_0(this); this }

CommonStrings.jm_getInstance_0 <- function() {
        return(CommonStrings.jstatic_instance())
}



