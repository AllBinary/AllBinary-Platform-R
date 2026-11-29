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

FREEBLISKET_PATH_GLOBALS.jclass <- JR.newClass("FREEBLISKET_PATH_GLOBALS", function() JObject.jclass, function() list(),
    list(INSTALLPATH = NULL, XSLPATH = NULL, TEMPLATEPATH = NULL, STYLEPATH = NULL, THEMEPATH = NULL, DBINITPATH = NULL, LINEDATAPATH = NULL, CONFIGURATIONPATH = NULL, USERCONFIGURATIONPATH = NULL, CONTEXTCONFIGURATIONPATH = NULL, LICENSEERRORPAGE = NULL, ERRORPAGE = NULL), FALSE)
FREEBLISKET_PATH_GLOBALS.jcell_instance <- NULL
FREEBLISKET_PATH_GLOBALS.jclinitDone <- FALSE
FREEBLISKET_PATH_GLOBALS.jclinit <- function() {
    if (!FREEBLISKET_PATH_GLOBALS.jclinitDone) {
        FREEBLISKET_PATH_GLOBALS.jclinitDone <<- TRUE
        FREEBLISKET_PATH_GLOBALS.jcell_instance <<- FREEBLISKET_PATH_GLOBALS.jnew_0()
    }
    invisible(NULL)
}
FREEBLISKET_PATH_GLOBALS.jstatic_instance <- function() { FREEBLISKET_PATH_GLOBALS.jclinit(); FREEBLISKET_PATH_GLOBALS.jcell_instance }
FREEBLISKET_PATH_GLOBALS.jsetstatic_instance <- function(jvalue) { FREEBLISKET_PATH_GLOBALS.jclinit(); FREEBLISKET_PATH_GLOBALS.jcell_instance <<- jvalue; invisible(jvalue) }

FREEBLISKET_PATH_GLOBALS.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$TEMPLATEPATH <- JR.concat("template", JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    this$STYLEPATH <- JR.concat(JR.str(JR.concat(JR.str(this$TEMPLATEPATH), "style")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    this$THEMEPATH <- JR.concat(JR.str(JR.concat(JR.str(this$STYLEPATH), "theme")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    this$DBINITPATH <- JR.concat(JR.str(JR.concat(JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")), "db")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    this$LINEDATAPATH <- JR.concat(JR.str(JR.concat(JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH")), "lineData")), JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$LICENSEERRORPAGE <- "LicensingError.jsp"
    this$ERRORPAGE <- "Error.jsp"
    invisible(NULL)
}

FREEBLISKET_PATH_GLOBALS.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FREEBLISKET_PATH_GLOBALS.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "install")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$INSTALLPATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))
        JR.send(stringBuffer, "jm_append_1", "views")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$XSLPATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$XSLPATH)
        JR.send(stringBuffer, "jm_append_1", "configuration")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$CONFIGURATIONPATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$CONFIGURATIONPATH)
        JR.send(stringBuffer, "jm_append_1", "user")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$USERCONFIGURATIONPATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$CONFIGURATIONPATH)
        JR.send(stringBuffer, "jm_append_1", "context")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        this$CONTEXTCONFIGURATIONPATH <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
    invisible(this)
}
FREEBLISKET_PATH_GLOBALS.jnew_0 <- function() { this <- JR.newObject(FREEBLISKET_PATH_GLOBALS.jclass); FREEBLISKET_PATH_GLOBALS.jinit_0(this); this }

FREEBLISKET_PATH_GLOBALS.jm_getInstance_0 <- function() {
        return(FREEBLISKET_PATH_GLOBALS.jstatic_instance())
}



