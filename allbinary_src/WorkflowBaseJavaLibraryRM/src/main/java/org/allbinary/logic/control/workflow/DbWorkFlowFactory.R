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
# package org.allbinary.logic.control.workflow

DbWorkFlowFactory.jclass <- JR.newClass("DbWorkFlowFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DbWorkFlowFactory.jcell_instance <- NULL
DbWorkFlowFactory.jclinitDone <- FALSE
DbWorkFlowFactory.jclinit <- function() {
    if (!DbWorkFlowFactory.jclinitDone) {
        DbWorkFlowFactory.jclinitDone <<- TRUE
        DbWorkFlowFactory.jcell_instance <<- DbWorkFlowFactory.jnew_0()
    }
    invisible(NULL)
}
DbWorkFlowFactory.jstatic_instance <- function() { DbWorkFlowFactory.jclinit(); DbWorkFlowFactory.jcell_instance }
DbWorkFlowFactory.jsetstatic_instance <- function(jvalue) { DbWorkFlowFactory.jclinit(); DbWorkFlowFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DbWorkFlowFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

DbWorkFlowFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DbWorkFlowFactory.jfields(this)
    invisible(this)
}
DbWorkFlowFactory.jnew_0 <- function() { this <- JR.newObject(DbWorkFlowFactory.jclass); DbWorkFlowFactory.jinit_0(this); this }

DbWorkFlowFactory.jm_getInstance_0 <- function() {
        return(DbWorkFlowFactory.jstatic_instance())
}

DbWorkFlowFactory.jvm_getInstance_2 <- function(this, abeClientInformation, hashMap) {
        jcaught1 <- tryCatch({
            className <- JR.send(hashMap, "jm_get_1", DynamicObjectData.jstatic_NAME())
            params <- JR.newArray(NULL, 1)
            classes <- JR.newArray(NULL, 1)
            JR.aset(classes, 0, JR.className(hashMap))
            JR.aset(params, 0, hashMap)
            anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, className, classes, params)
            return(WorkFlowWrapper.jnew_1(anyType))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getInstance(HashMap)", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getInstance(HashMap)", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DbWorkFlowFactory.jclass, "jm_getInstance_2", DbWorkFlowFactory.jvm_getInstance_2)



