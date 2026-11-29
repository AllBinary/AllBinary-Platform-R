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
# package org.allbinary.logic.communication.http

AcceptableResponseGenerator.jclass <- JR.newClass("AcceptableResponseGenerator", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AcceptableResponseGenerator.jcell_instance <- NULL
AcceptableResponseGenerator.jclinitDone <- FALSE
AcceptableResponseGenerator.jclinit <- function() {
    if (!AcceptableResponseGenerator.jclinitDone) {
        AcceptableResponseGenerator.jclinitDone <<- TRUE
        AcceptableResponseGenerator.jcell_instance <<- AcceptableResponseGenerator.jnew_0()
    }
    invisible(NULL)
}
AcceptableResponseGenerator.jstatic_instance <- function() { AcceptableResponseGenerator.jclinit(); AcceptableResponseGenerator.jcell_instance }
AcceptableResponseGenerator.jsetstatic_instance <- function(jvalue) { AcceptableResponseGenerator.jclinit(); AcceptableResponseGenerator.jcell_instance <<- jvalue; invisible(jvalue) }

AcceptableResponseGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AcceptableResponseGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AcceptableResponseGenerator.jfields(this)
    invisible(this)
}
AcceptableResponseGenerator.jnew_0 <- function() { this <- JR.newObject(AcceptableResponseGenerator.jclass); AcceptableResponseGenerator.jinit_0(this); this }

AcceptableResponseGenerator.jm_getInstance_0 <- function() {
        return(AcceptableResponseGenerator.jstatic_instance())
}

AcceptableResponseGenerator.jvm_get_1 <- function(this, httpServletRequest) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        jcaught1 <- tryCatch({
            acceptableResponseUtil <- AcceptableResponseUtil.jm_getInstance_0()
            acceptable <- JR.send(httpServletRequest, "jm_getHeader_1", "accept")
            result <- JR.send(acceptableResponseUtil, "jm_getTagName_1", 0)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTP"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Request Type: ", JR.str(acceptable)), this, JR.get(commonStrings, "GET"))
            }
            if (!is.null(acceptable)) {
                size <- JR.send(acceptableResponseUtil, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    if (JR.compareTo(acceptable, JR.send(acceptableResponseUtil, "jm_get_1", index)) == 0) {
                        result <- JR.send(acceptableResponseUtil, "jm_getTagName_1", index)
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTP"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Response Type: ", JR.str(result)), this, JR.get(commonStrings, "GET"))
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AcceptableResponseGenerator.jclass, "jm_get_1", AcceptableResponseGenerator.jvm_get_1)



