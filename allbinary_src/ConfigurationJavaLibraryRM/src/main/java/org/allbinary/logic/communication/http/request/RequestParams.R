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
# package org.allbinary.logic.communication.http.request

#Note: if request is destroyed or messed up this will not work. Use fileRequestParams
RequestParams.jclass <- JR.newClass("RequestParams", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, map = NULL, KEY = NULL, VALUE = NULL), FALSE)
RequestParams.jclinitDone <- FALSE
RequestParams.jclinit <- function() {
    if (!RequestParams.jclinitDone) {
        RequestParams.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RequestParams.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$KEY <- "Key: "
    this$VALUE <- " Value: "
    invisible(NULL)
}

RequestParams.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RequestParams.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", "New RequestParams Size: 0", this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
RequestParams.jnew_0 <- function() { this <- JR.newObject(RequestParams.jclass); RequestParams.jinit_0(this); this }

RequestParams.jinit_1 <- function(this, jp1) {
    invisible(this)
}
RequestParams.jnew_1 <- function(jp1) { this <- JR.newObject(RequestParams.jclass); RequestParams.jinit_1(this, jp1); this }

RequestParams.jvm_setMap_1 <- function(this, map) {
        this$map <- map
}
JR.defineMethod(RequestParams.jclass, "jm_setMap_1", RequestParams.jvm_setMap_1)

RequestParams.jvm_getMap_0 <- function(this) {
        return(this$map)
}
JR.defineMethod(RequestParams.jclass, "jm_getMap_0", RequestParams.jvm_getMap_0)

RequestParams.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", RequestData.jstatic_REQUEST())
            stringBuffer <- StringMaker.jnew_0()
            keys <- JR.send(this$map, "jm_keySet_0")
            keyArray <- JR.send(keys, "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                i <- 0
                while (i < size) {
                key <- JR.aget(keyArray, i)
                values <- JR.send(this$map, "jm_get_1", key)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", this$KEY)
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", this$VALUE)
                JR.send(stringBuffer, "jm_append_1", JR.aget(values, 0))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "toXmlNode(document)")
                JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_4(document, RequestData.jstatic_PARAMETER(), JR.newString(key), JR.newString(JR.aget(values, 0))))
                    i <- JR.i32(i + 1)
                }
            }
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode(document)", e)
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RequestParams.jclass, "jm_toXmlNode_1", RequestParams.jvm_toXmlNode_1)

RequestParams.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        keys <- JR.send(this$map, "jm_keySet_0")
        keyArray <- JR.send(keys, "jm_toArray_0")
        size <- JR.alength(keyArray)
        stringBuffer <- StringMaker.jnew_0()
        {
            i <- 0
            while (i < size) {
            key <- JR.aget(keyArray, i)
            values <- JR.send(this$map, "jm_get_1", key)
            JR.send(hashMap, "jm_put_2", JR.newString(key), JR.newString(JR.aget(values, 0)))
                i <- JR.i32(i + 1)
            }
        }
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", "RequestParams: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$map))
        JR.send(stringBuffer, "jm_append_1", "\ntoHashMap: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(hashMap))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(RequestParams.jclass, "jm_toHashMap_0", RequestParams.jvm_toHashMap_0)



