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
# package org.allbinary.data.tables.log

LogTableEntityFactory.jclass <- JR.newClass("LogTableEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
LogTableEntityFactory.jcell_instance <- NULL
LogTableEntityFactory.jclinitDone <- FALSE
LogTableEntityFactory.jclinit <- function() {
    if (!LogTableEntityFactory.jclinitDone) {
        LogTableEntityFactory.jclinitDone <<- TRUE
        LogTableEntityFactory.jcell_instance <<- LogTableEntityFactory.jnew_0()
    }
    invisible(NULL)
}
LogTableEntityFactory.jstatic_instance <- function() { LogTableEntityFactory.jclinit(); LogTableEntityFactory.jcell_instance }
LogTableEntityFactory.jsetstatic_instance <- function(jvalue) { LogTableEntityFactory.jclinit(); LogTableEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

LogTableEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

LogTableEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogTableEntityFactory.jfields(this)
    invisible(this)
}
LogTableEntityFactory.jnew_0 <- function() { this <- JR.newObject(LogTableEntityFactory.jclass); LogTableEntityFactory.jinit_0(this); this }

LogTableEntityFactory.jm_getInstance_0 <- function() {
        return(LogTableEntityFactory.jstatic_instance())
}

LogTableEntityFactory.jvm_getLogTableEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(LogTableEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LogTableEntityFactory.jclass, "jm_getLogTableEntityInstance_0", LogTableEntityFactory.jvm_getLogTableEntityInstance_0)



