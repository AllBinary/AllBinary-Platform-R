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

InitInfo.jclass <- JR.newClass("InitInfo", function() JObject.jclass, function() list(),
    list(TESTING = NULL, MAINPATH = NULL, TESTHTMLPATH = NULL, testing = NULL, mainPath = NULL, testHtmlPath = NULL, hasRead = FALSE), FALSE)
InitInfo.jcell_instance <- NULL
InitInfo.jclinitDone <- FALSE
InitInfo.jclinit <- function() {
    if (!InitInfo.jclinitDone) {
        InitInfo.jclinitDone <<- TRUE
        InitInfo.jcell_instance <<- InitInfo.jnew_0()
    }
    invisible(NULL)
}
InitInfo.jstatic_instance <- function() { InitInfo.jclinit(); InitInfo.jcell_instance }
InitInfo.jsetstatic_instance <- function(jvalue) { InitInfo.jclinit(); InitInfo.jcell_instance <<- jvalue; invisible(jvalue) }

InitInfo.jfields <- function(this) {
    this$TESTING <- "TESTING"
    this$MAINPATH <- "MAINPATH"
    this$TESTHTMLPATH <- "TESTHTMLPATH"
    this$testing <- NULL
    this$mainPath <- NULL
    this$testHtmlPath <- NULL
    this$hasRead <- FALSE
    invisible(NULL)
}

InitInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitInfo.jfields(this)
    invisible(this)
}
InitInfo.jnew_0 <- function() { this <- JR.newObject(InitInfo.jclass); InitInfo.jinit_0(this); this }

InitInfo.jm_getInstance_0 <- function() {
        return(InitInfo.jstatic_instance())
}

InitInfo.jvm_set_0 <- function(this) {
        jcaught1 <- tryCatch({
            initInfoEntity <- InitInfoEntity.jnew_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                PreLogUtil.jm_put_3("created entity", "InitInfo", "set()")
            }
            if (!JR.send(initInfoEntity, "jm_is_0")) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    PreLogUtil.jm_put_3("adding", "InitInfo", "set()")
                }
                JR.send(initInfoEntity, "jm_add_0")
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADER"))) {
                    PreLogUtil.jm_put_3("update", "InitInfo", "set()")
                }
                JR.send(initInfoEntity, "jm_update_0")
            }
            this$hasRead <- FALSE
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4("error", "InitInfo", "set()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_set_0", InitInfo.jvm_set_0)

InitInfo.jvm_set_1 <- function(this, hashMap) {
        jcaught1 <- tryCatch({
            this$testing <- JR.send(hashMap, "jm_get_1", this$TESTING)
            this$mainPath <- AbPath.jnew_2(JR.send(hashMap, "jm_get_1", this$MAINPATH), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            this$testHtmlPath <- AbPath.jnew_2(JR.send(hashMap, "jm_get_1", this$TESTHTMLPATH), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4("error", "InitInfo", "set()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_set_1", InitInfo.jvm_set_1)

InitInfo.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            this$testing <- NULL
            this$mainPath <- NULL
            this$testHtmlPath <- NULL
            initInfoEntity <- InitInfoEntity.jnew_0()
            JR.send(initInfoEntity, "jm_get_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4("error", "InitInfo", "set()", e)
            }
            return(invisible(NULL))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_get_0", InitInfo.jvm_get_0)

InitInfo.jvm_setHasRead_1 <- function(this, value) {
        this$hasRead <- value
}
JR.defineMethod(InitInfo.jclass, "jm_setHasRead_1", InitInfo.jvm_setHasRead_1)

InitInfo.jvm_updateIfNeeded_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (!this$hasRead) {
                this$hasRead <- TRUE
                JR.send(this, "jm_get_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4("error", "InitInfo", "updateIfNeeded()", e)
            }
            return(invisible(NULL))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_updateIfNeeded_0", InitInfo.jvm_updateIfNeeded_0)

InitInfo.jvm_isTesting_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_updateIfNeeded_0")
            return(JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$testing))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PRELOADERERROR"))) {
                PreLogUtil.jm_putOE_4("error", "InitInfo", "updateIfNeeded()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_isTesting_0", InitInfo.jvm_isTesting_0)

InitInfo.jvm_getTesting_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        return(this$testing)
}
JR.defineMethod(InitInfo.jclass, "jm_getTesting_0", InitInfo.jvm_getTesting_0)

InitInfo.jvm_getTestHtmlPath_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        if (!is.null(this$testHtmlPath)) {
            return(JR.toString(this$testHtmlPath))
        } else {
            return(NULL)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_getTestHtmlPath_0", InitInfo.jvm_getTestHtmlPath_0)

InitInfo.jvm_getMainPath_0 <- function(this) {
        JR.send(this, "jm_updateIfNeeded_0")
        if (!is.null(this$mainPath)) {
            return(JR.toString(this$mainPath))
        } else {
            return(NULL)
        }
}
JR.defineMethod(InitInfo.jclass, "jm_getMainPath_0", InitInfo.jvm_getMainPath_0)

InitInfo.jvm_setTesting_1 <- function(this, value) {
        this$testing <- value
}
JR.defineMethod(InitInfo.jclass, "jm_setTesting_1", InitInfo.jvm_setTesting_1)

InitInfo.jvm_setTestHtmlPath_1 <- function(this, value) {
        this$testHtmlPath <- value
}
JR.defineMethod(InitInfo.jclass, "jm_setTestHtmlPath_1", InitInfo.jvm_setTestHtmlPath_1)

InitInfo.jvm_setMainPath_1 <- function(this, value) {
        this$mainPath <- value
}
JR.defineMethod(InitInfo.jclass, "jm_setMainPath_1", InitInfo.jvm_setMainPath_1)

InitInfo.jvm_isMainPathValid_1 <- function(this, abPath) {
        return(TRUE)
}
JR.defineMethod(InitInfo.jclass, "jm_isMainPathValid_1", InitInfo.jvm_isMainPathValid_1)

InitInfo.jvm_isTestHtmlPathValid_1 <- function(this, abPath) {
        return(TRUE)
}
JR.defineMethod(InitInfo.jclass, "jm_isTestHtmlPathValid_1", InitInfo.jvm_isTestHtmlPathValid_1)

InitInfo.jvm_isTestingValid_1 <- function(this, testing) {
        return(JR.send(BooleanUtil.jm_getInstance_0(), "jm_isStringBoolean_1", testing))
}
JR.defineMethod(InitInfo.jclass, "jm_isTestingValid_1", InitInfo.jvm_isTestingValid_1)

InitInfo.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", this$TESTING, JR.send(this, "jm_getTesting_0"))
        JR.send(hashMap, "jm_put_2", this$MAINPATH, JR.send(this, "jm_getMainPath_0"))
        JR.send(hashMap, "jm_put_2", this$TESTHTMLPATH, JR.send(this, "jm_getTestHtmlPath_0"))
        return(hashMap)
}
JR.defineMethod(InitInfo.jclass, "jm_toHashMap_0", InitInfo.jvm_toHashMap_0)



