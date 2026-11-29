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

UrlGlobalsViewFactory.jclass <- JR.newClass("UrlGlobalsViewFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
UrlGlobalsViewFactory.jclinitDone <- FALSE
UrlGlobalsViewFactory.jclinit <- function() {
    if (!UrlGlobalsViewFactory.jclinitDone) {
        UrlGlobalsViewFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UrlGlobalsViewFactory.jfields <- function(this) {
    invisible(NULL)
}

UrlGlobalsViewFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UrlGlobalsViewFactory.jfields(this)
    invisible(this)
}
UrlGlobalsViewFactory.jnew_0 <- function() { this <- JR.newObject(UrlGlobalsViewFactory.jclass); UrlGlobalsViewFactory.jinit_0(this); this }

UrlGlobalsViewFactory.jm_getInstance_0 <- function() {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(UrlGlobalsView.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "GlobalsViewFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



