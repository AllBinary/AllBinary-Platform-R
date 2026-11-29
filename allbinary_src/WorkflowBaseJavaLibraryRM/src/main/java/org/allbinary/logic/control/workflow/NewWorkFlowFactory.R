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

NewWorkFlowFactory.jclass <- JR.newClass("NewWorkFlowFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
NewWorkFlowFactory.jcell_instance <- NULL
NewWorkFlowFactory.jclinitDone <- FALSE
NewWorkFlowFactory.jclinit <- function() {
    if (!NewWorkFlowFactory.jclinitDone) {
        NewWorkFlowFactory.jclinitDone <<- TRUE
        NewWorkFlowFactory.jcell_instance <<- NewWorkFlowFactory.jnew_0()
    }
    invisible(NULL)
}
NewWorkFlowFactory.jstatic_instance <- function() { NewWorkFlowFactory.jclinit(); NewWorkFlowFactory.jcell_instance }
NewWorkFlowFactory.jsetstatic_instance <- function(jvalue) { NewWorkFlowFactory.jclinit(); NewWorkFlowFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NewWorkFlowFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NewWorkFlowFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NewWorkFlowFactory.jfields(this)
    invisible(this)
}
NewWorkFlowFactory.jnew_0 <- function() { this <- JR.newObject(NewWorkFlowFactory.jclass); NewWorkFlowFactory.jinit_0(this); this }

NewWorkFlowFactory.jm_getInstance_0 <- function() {
        return(NewWorkFlowFactory.jstatic_instance())
}

NewWorkFlowFactory.jvm_getInstance_3 <- function(this, abeClientInformation, hashMap, pageContext) {
        jcaught1 <- tryCatch({
            className <- JR.send(hashMap, "jm_get_1", DynamicObjectData.jstatic_NAME())
            params <- JR.newArray(NULL, 2)
            classes <- JR.newArray(NULL, 2)
            JR.aset(classes, 0, JR.className(hashMap))
            JR.aset(classes, 1, JR.send(AbeFactory.jm_getInstance_0(), "jm_getClass_2", abeClientInformation, "javax.servlet.jsp.PageContext"))
            JR.aset(params, 0, hashMap)
            JR.aset(params, 1, pageContext)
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
JR.defineMethod(NewWorkFlowFactory.jclass, "jm_getInstance_3", NewWorkFlowFactory.jvm_getInstance_3)

NewWorkFlowFactory.jvm_getInstance_2 <- function(this, abeClientInformation, className) {
        jcaught1 <- tryCatch({
            stringUtil <- StringUtil.jm_getInstance_0()
            if (!is.null(className) && JR.compareTo(className, JR.get(stringUtil, "EMPTY_STRING")) != 0) {
                anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, className, NULL, NULL)
                return(WorkFlowWrapper.jnew_1(anyType))
            } else {
                JR.throw(Exception.jnew_1("No WorkFlow ClassName"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(NewWorkFlowFactory.jclass, "jm_getInstance_2", NewWorkFlowFactory.jvm_getInstance_2)



