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
# package org.allbinary.globals

PATH_GLOBALS.jclass <- JR.newClass("PATH_GLOBALS", function() JObject.jclass, function() list(),
    list(DATA_PATH = NULL, INIT_PATH = NULL, VIEWS_PATH = NULL, LOG_PATH = NULL, BACKUP_PATH = NULL), FALSE)
PATH_GLOBALS.jcell_instance <- NULL
PATH_GLOBALS.jclinitDone <- FALSE
PATH_GLOBALS.jclinit <- function() {
    if (!PATH_GLOBALS.jclinitDone) {
        PATH_GLOBALS.jclinitDone <<- TRUE
        PATH_GLOBALS.jcell_instance <<- PATH_GLOBALS.jnew_0()
    }
    invisible(NULL)
}
PATH_GLOBALS.jstatic_instance <- function() { PATH_GLOBALS.jclinit(); PATH_GLOBALS.jcell_instance }
PATH_GLOBALS.jsetstatic_instance <- function(jvalue) { PATH_GLOBALS.jclinit(); PATH_GLOBALS.jcell_instance <<- jvalue; invisible(jvalue) }

PATH_GLOBALS.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PATH_GLOBALS.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PATH_GLOBALS.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        abPathData <- AbPathData.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", "data")
        JR.send(stringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        this$DATA_PATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$DATA_PATH)
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonStrings.jm_getInstance_0(), "INIT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        this$INIT_PATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$DATA_PATH)
        JR.send(stringBuffer, "jm_append_1", "log")
        JR.send(stringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        this$LOG_PATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$DATA_PATH)
        JR.send(stringBuffer, "jm_append_1", "backup")
        JR.send(stringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        this$BACKUP_PATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$INIT_PATH)
        JR.send(stringBuffer, "jm_append_1", "views")
        JR.send(stringBuffer, "jm_append_1", JR.get(abPathData, "SEPARATOR"))
        this$VIEWS_PATH <- JR.toString(stringBuffer)
    invisible(this)
}
PATH_GLOBALS.jnew_0 <- function() { this <- JR.newObject(PATH_GLOBALS.jclass); PATH_GLOBALS.jinit_0(this); this }

PATH_GLOBALS.jm_getInstance_0 <- function() {
        return(PATH_GLOBALS.jstatic_instance())
}



