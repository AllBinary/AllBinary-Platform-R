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
# package org.allbinary.logic.control.workflow.request

BasicWorkFlow.jclass <- JR.newClass("BasicWorkFlow", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, workFlowDoc = NULL, workFlowName = NULL, storeName = NULL), FALSE)
BasicWorkFlow.jclinitDone <- FALSE
BasicWorkFlow.jclinit <- function() {
    if (!BasicWorkFlow.jclinitDone) {
        BasicWorkFlow.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicWorkFlow.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicWorkFlow.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicWorkFlow.jfields(this)
        this$workFlowName <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        this$workFlowDoc <- DomDocumentHelper.jm_create_0()
        workFlowNode <- JR.send(this$workFlowDoc, "jm_createElement_1", JR.get(WorkFlowData.jm_getInstance_0(), "WORKFLOW"))
        JR.send(this$workFlowDoc, "jm_appendChild_1", workFlowNode)
    invisible(this)
}
BasicWorkFlow.jnew_0 <- function() { this <- JR.newObject(BasicWorkFlow.jclass); BasicWorkFlow.jinit_0(this); this }

BasicWorkFlow.jinit_2 <- function(this, hashMap, pageContext) {
    JObject.jinit_0(this)
    BasicWorkFlow.jfields(this)
        weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$storeName <- JR.send(weblisketSession, "jm_getStoreName_0")
        requestHashMap <- JR.send(RequestParams.jnew_1(pageContext), "jm_toHashMap_0")
        this$workFlowName <- JR.send(requestHashMap, "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"))
        this$workFlowDoc <- DomDocumentHelper.jm_create_1(JR.send(requestHashMap, "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "DATA")))
    invisible(this)
}
BasicWorkFlow.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicWorkFlow.jclass); BasicWorkFlow.jinit_2(this, jp1, jp2); this }

BasicWorkFlow.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    BasicWorkFlow.jfields(this)
        this$workFlowName <- JR.send(hashMap, "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"))
        this$storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        this$workFlowDoc <- DomDocumentHelper.jm_create_1(JR.send(hashMap, "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "DATA")))
    invisible(this)
}
BasicWorkFlow.jnew_1 <- function(jp1) { this <- JR.newObject(BasicWorkFlow.jclass); BasicWorkFlow.jinit_1(this, jp1); this }

BasicWorkFlow.jvm_getName_0 <- function(this) {
        return(this$workFlowName)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getName_0", BasicWorkFlow.jvm_getName_0)

BasicWorkFlow.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getStoreName_0", BasicWorkFlow.jvm_getStoreName_0)

BasicWorkFlow.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getKey_0", BasicWorkFlow.jvm_getKey_0)

BasicWorkFlow.jvm_toVector_0 <- function(this) {
        values <- BasicArrayListD.jnew_0()
        JR.send(values, "jm_add_1", this$workFlowName)
        JR.send(values, "jm_add_1", this$storeName)
        JR.send(values, "jm_add_1", XmlDocumentHelper.jm_toString_1(this$workFlowDoc))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", time)
        return(values)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toVector_0", BasicWorkFlow.jvm_toVector_0)

BasicWorkFlow.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(WorkFlowData.jm_getInstance_0(), "NAME"), this$workFlowName)
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
        JR.send(hashMap, "jm_put_2", JR.get(WorkFlowData.jm_getInstance_0(), "DATA"), XmlDocumentHelper.jm_toString_1(this$workFlowDoc))
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(hashMap)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toHashMap_0", BasicWorkFlow.jvm_toHashMap_0)

BasicWorkFlow.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            hashMap <- JR.send(this, "jm_toHashMap_0")
            keySet <- JR.send(hashMap, "jm_keySet_0")
            node <- JR.send(document, "jm_createElement_1", JR.get(WorkFlowData.jm_getInstance_0(), "WORKFLOW"))
            nameArray <- JR.send(keySet, "jm_toArray_0")
            size <- JR.alength(nameArray)
            {
                index <- 0
                while (index < size) {
                name <- JR.aget(nameArray, index)
                value <- JR.send(hashMap, "jm_get_1", name)
                JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                    index <- JR.i32(index + 1)
                }
            }
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toXmlNode_1", BasicWorkFlow.jvm_toXmlNode_1)

BasicWorkFlow.jvm_toXmlDoc_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(this$workFlowDoc)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlDoc()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toXmlDoc_0", BasicWorkFlow.jvm_toXmlDoc_0)

BasicWorkFlow.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            returnBoolean <- TRUE
            if (is.null(this$workFlowName)) {
                returnBoolean <- FALSE
            }
            return(returnBoolean)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_isValid_0", BasicWorkFlow.jvm_isValid_0)

BasicWorkFlow.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            if (is.null(this$workFlowName)) {
                JR.send(stringBuffer, "jm_append_1", "No WorkFlow name specified.")
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Getting Validation Info")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_validationInfo_0", BasicWorkFlow.jvm_validationInfo_0)

BasicWorkFlow.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toValidationInfoDoc_0", BasicWorkFlow.jvm_toValidationInfoDoc_0)

BasicWorkFlow.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_toValidationInfoNode_1", BasicWorkFlow.jvm_toValidationInfoNode_1)



