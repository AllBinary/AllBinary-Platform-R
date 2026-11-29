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

StoreTagWorkFlowFactory.jclass <- JR.newClass("StoreTagWorkFlowFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreTagWorkFlowFactory.jcell_instance <- NULL
StoreTagWorkFlowFactory.jclinitDone <- FALSE
StoreTagWorkFlowFactory.jclinit <- function() {
    if (!StoreTagWorkFlowFactory.jclinitDone) {
        StoreTagWorkFlowFactory.jclinitDone <<- TRUE
        StoreTagWorkFlowFactory.jcell_instance <<- StoreTagWorkFlowFactory.jnew_0()
    }
    invisible(NULL)
}
StoreTagWorkFlowFactory.jstatic_instance <- function() { StoreTagWorkFlowFactory.jclinit(); StoreTagWorkFlowFactory.jcell_instance }
StoreTagWorkFlowFactory.jsetstatic_instance <- function(jvalue) { StoreTagWorkFlowFactory.jclinit(); StoreTagWorkFlowFactory.jcell_instance <<- jvalue; invisible(jvalue) }

StoreTagWorkFlowFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreTagWorkFlowFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreTagWorkFlowFactory.jfields(this)
    invisible(this)
}
StoreTagWorkFlowFactory.jnew_0 <- function() { this <- JR.newObject(StoreTagWorkFlowFactory.jclass); StoreTagWorkFlowFactory.jinit_0(this); this }

StoreTagWorkFlowFactory.jm_getInstance_0 <- function() {
        return(StoreTagWorkFlowFactory.jstatic_instance())
}

StoreTagWorkFlowFactory.jvm_getInstance_3 <- function(this, abeClientInformation, propertiesHashMap, pageContext) {
        jcaught1 <- tryCatch({
            workFlowClassName <- JR.send(propertiesHashMap, "jm_get_1", DynamicObjectData.jstatic_NAME())
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Creating WorkFlow: ")
                JR.send(stringBuffer, "jm_append_1", workFlowClassName)
                JR.send(stringBuffer, "jm_append_1", "->")
                JR.send(stringBuffer, "jm_append_1", JR.className(StoreTagWorkFlowFactory.jstatic_instance()))
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "GET_INSTANCE"))
            }
            params <- JR.newArray(NULL, 2)
            classes <- JR.newArray(NULL, 2)
            JR.aset(classes, 0, JR.className(propertiesHashMap))
            JR.aset(classes, 1, JR.send(AbeFactory.jm_getInstance_0(), "jm_getClass_2", abeClientInformation, "javax.servlet.jsp.PageContext"))
            JR.aset(params, 0, propertiesHashMap)
            JR.aset(params, 1, pageContext)
            return(JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, workFlowClassName, classes, params))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                workFlowClassName <- JR.send(propertiesHashMap, "jm_get_1", DynamicObjectData.jstatic_NAME())
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Error Creating WorkFlow: ")
                JR.send(stringBuffer, "jm_append_1", workFlowClassName)
                JR.send(stringBuffer, "jm_append_1", "->")
                JR.send(stringBuffer, "jm_append_1", JR.className(StoreTagWorkFlowFactory.jstatic_instance()))
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                workFlowClassName <- JR.send(propertiesHashMap, "jm_get_1", DynamicObjectData.jstatic_NAME())
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Error Creating WorkFlow: ")
                JR.send(stringBuffer, "jm_append_1", workFlowClassName)
                JR.send(stringBuffer, "jm_append_1", "->")
                JR.send(stringBuffer, "jm_append_1", JR.className(StoreTagWorkFlowFactory.jstatic_instance()))
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreTagWorkFlowFactory.jclass, "jm_getInstance_3", StoreTagWorkFlowFactory.jvm_getInstance_3)



