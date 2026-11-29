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
# package org.allbinary.business.init

WeblisketFinder.jclass <- JR.newClass("WeblisketFinder", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, subDirectory = NULL), FALSE)
WeblisketFinder.jcell_instance <- NULL
WeblisketFinder.jcell_KEY <- NULL
WeblisketFinder.jclinitDone <- FALSE
WeblisketFinder.jclinit <- function() {
    if (!WeblisketFinder.jclinitDone) {
        WeblisketFinder.jclinitDone <<- TRUE
        WeblisketFinder.jcell_instance <<- WeblisketFinder.jnew_0()
        WeblisketFinder.jcell_KEY <<- "installerdata.dat"
    }
    invisible(NULL)
}
WeblisketFinder.jstatic_instance <- function() { WeblisketFinder.jclinit(); WeblisketFinder.jcell_instance }
WeblisketFinder.jsetstatic_instance <- function(jvalue) { WeblisketFinder.jclinit(); WeblisketFinder.jcell_instance <<- jvalue; invisible(jvalue) }
WeblisketFinder.jstatic_KEY <- function() { WeblisketFinder.jclinit(); WeblisketFinder.jcell_KEY }
WeblisketFinder.jsetstatic_KEY <- function(jvalue) { WeblisketFinder.jclinit(); WeblisketFinder.jcell_KEY <<- jvalue; invisible(jvalue) }

WeblisketFinder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$subDirectory <- SubDirectory.jm_getInstance_0()
    invisible(NULL)
}

WeblisketFinder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WeblisketFinder.jfields(this)
    invisible(this)
}
WeblisketFinder.jnew_0 <- function() { this <- JR.newObject(WeblisketFinder.jclass); WeblisketFinder.jinit_0(this); this }

WeblisketFinder.jm_getInstance_0 <- function() {
        return(WeblisketFinder.jstatic_instance())
}

WeblisketFinder.jvm_findAll_1 <- function(this, path) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "findAll")
            return(JR.send(this$subDirectory, "jm_search_2", WeblisketFinder.jstatic_KEY(), AbFile.jm_createAbFile_1(path)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "findAll", e)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "findAll", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WeblisketFinder.jclass, "jm_findAll_1", WeblisketFinder.jvm_findAll_1)

WeblisketFinder.jvm_getInstallationPath_1 <- function(this, file) {
        jcaught1 <- tryCatch({
            filePath <- JR.send(file, "jm_getPath_0")
            end <- JR.indexOf(filePath, WeblisketFinder.jstatic_KEY())
            if (end < 0) {
                return(NULL)
            }
            return(JR.substring(filePath, 0, end))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getInstallationPath", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WeblisketFinder.jclass, "jm_getInstallationPath_1", WeblisketFinder.jvm_getInstallationPath_1)

WeblisketFinder.jm_main_1 <- function(args) {
        stringUtil <- StringUtil.jm_getInstance_0()
        vector <- JR.send(WeblisketFinder.jm_getInstance_0(), "jm_findAll_1", JR.get(stringUtil, "EMPTY_STRING"))
        JR.println(JR.str(JR.send(vector, "jm_size_0")))
}



