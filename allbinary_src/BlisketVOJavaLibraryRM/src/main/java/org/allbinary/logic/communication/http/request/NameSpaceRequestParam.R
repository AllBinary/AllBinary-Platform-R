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

NameSpaceRequestParam.jclass <- JR.newClass("NameSpaceRequestParam", function() JObject.jclass, function() list(),
    list(logUtil = NULL, nameSpaceVector = NULL, nameSpacePropertiesHashMap = NULL, value = NULL), FALSE)
NameSpaceRequestParam.jclinitDone <- FALSE
NameSpaceRequestParam.jclinit <- function() {
    if (!NameSpaceRequestParam.jclinitDone) {
        NameSpaceRequestParam.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NameSpaceRequestParam.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NameSpaceRequestParam.jinit_2 <- function(this, nameSpace, value) {
    JObject.jinit_0(this)
    NameSpaceRequestParam.jfields(this)
        this$nameSpaceVector <- BasicArrayListD.jnew_0()
        this$nameSpacePropertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        this$value <- value
        beginIndex <- JR.indexOf(nameSpace, NameSpaceRequestParamData.jstatic_NAME())
        if (beginIndex < 0) {
            JR.throw(Exception.jnew_1("Not a NameSpaceRequest"))
        }
        packages <- JR.substring(nameSpace, JR.i32(JR.i32(beginIndex + JR.send(NameSpaceRequestParamData.jstatic_NAME(), "jm_length_0")) + JR.send(NameSpaceRequestParamData.jstatic_SEP(), "jm_length_0")))
        sepTokenizer <- Tokenizer.jnew_1(NameSpaceRequestParamData.jstatic_SEP())
        nameSpaceWithPropertiesVector <- JR.send(sepTokenizer, "jm_getTokensFromString_2", packages, BasicArrayListD.jnew_0())
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("\nSep Tokens: ", JR.str(JR.toString(nameSpaceWithPropertiesVector))), this, "NameSpaceRequestParam()")
        }
        nameSpaceAndPropertiesTokenizer <- Tokenizer.jnew_1(NameSpaceRequestParamData.jstatic_PROPERTIES())
        packageIndex <- 0
        list <- BasicArrayListD.jnew_0()
        index <- 0
        size <- JR.send(nameSpaceWithPropertiesVector, "jm_size_0")
        while (index < size) {
            nameSpaceWithProperties <- JR.send(nameSpaceWithPropertiesVector, "jm_get_1", { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue })
            JR.send(list, "jm_clear_0")
            nameSpaceAndPropertiesVector <- JR.send(nameSpaceAndPropertiesTokenizer, "jm_getTokensFromString_2", nameSpaceWithProperties, list)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("\nPackageName and PackageName Properties Tokens: ", JR.str(JR.toString(nameSpaceAndPropertiesVector))), this, "NameSpaceRequestParam()")
            }
            if (JR.send(nameSpaceAndPropertiesVector, "jm_size_0") > 0) {
                packageName <- JR.send(nameSpaceAndPropertiesVector, "jm_get_1", 0)
                if (is.null(packageName)) {
                    JR.throw(Exception.jnew_1("Package Name Is Null"))
                }
                JR.send(this$nameSpaceVector, "jm_add_1", packageName)
                if (JR.send(nameSpaceAndPropertiesVector, "jm_size_0") > 1) {
                    properties <- JR.send(nameSpaceAndPropertiesVector, "jm_get_1", 1)
                    packagePropertiesHashMap <- JR.send(this, "jm_generatePackagePropertiesHashMap_1", properties)
                    JR.send(this$nameSpacePropertiesHashMap, "jm_put_2", JR.str(packageIndex), packagePropertiesHashMap)
                }
                packageIndex <- JR.i32(packageIndex + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("NameSpace: ", JR.str(JR.toString(this$nameSpaceVector))), this, "NameSpaceRequestParam()")
        }
    invisible(this)
}
NameSpaceRequestParam.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(NameSpaceRequestParam.jclass); NameSpaceRequestParam.jinit_2(this, jp1, jp2); this }

NameSpaceRequestParam.jvm_getPackages_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("NameSpace: ", JR.str(JR.toString(this$nameSpaceVector))), this, "getPackages()")
        }
        return(this$nameSpaceVector)
}
JR.defineMethod(NameSpaceRequestParam.jclass, "jm_getPackages_0", NameSpaceRequestParam.jvm_getPackages_0)

NameSpaceRequestParam.jvm_getPackageProperties_1 <- function(this, packageIndex) {
        packagePropertiesHashMap <- JR.send(this$nameSpacePropertiesHashMap, "jm_get_1", JR.str(packageIndex))
        if (is.null(packagePropertiesHashMap)) {
            packagePropertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Package Properties: ", JR.str(JR.toString(packagePropertiesHashMap))), this, "getPackagesProperties()")
        }
        return(packagePropertiesHashMap)
}
JR.defineMethod(NameSpaceRequestParam.jclass, "jm_getPackageProperties_1", NameSpaceRequestParam.jvm_getPackageProperties_1)

NameSpaceRequestParam.jvm_getValue_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("\nValue: ", JR.str(this$value)), this, "getValue()")
        }
        return(this$value)
}
JR.defineMethod(NameSpaceRequestParam.jclass, "jm_getValue_0", NameSpaceRequestParam.jvm_getValue_0)

NameSpaceRequestParam.jvm_generatePackagePropertiesHashMap_1 <- function(this, properties) {
        propertiesTokenizer <- Tokenizer.jnew_1(NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR())
        packagePropertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        propertyVector <- JR.send(propertiesTokenizer, "jm_getTokensFromString_2", properties, BasicArrayListD.jnew_0())
        list <- BasicArrayListD.jnew_0()
        propertyTokenizer <- Tokenizer.jnew_1(JR.get(HtmlNameMathData.jm_getInstance_0(), "EQUALS"))
        index <- 0
        size <- JR.send(propertyVector, "jm_size_0")
        while (index < size) {
            property <- JR.send(propertyVector, "jm_get_1", index)
            JR.send(list, "jm_clear_0")
            propertyNameValueVector <- JR.send(propertyTokenizer, "jm_getTokensFromString_2", property, list)
            index2 <- 0
            while (index2 < JR.send(propertyNameValueVector, "jm_size_0")) {
                propertyName <- JR.send(propertyNameValueVector, "jm_get_1", { jvalue <- index2; index2 <- JR.i32(jvalue + 1); jvalue })
                if (JR.send(propertyNameValueVector, "jm_size_0") > 1) {
                    propertyValue <- JR.send(propertyNameValueVector, "jm_get_1", { jvalue <- index2; index2 <- JR.i32(jvalue + 1); jvalue })
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "HTTPREQUEST"))) {
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nProperty Name: ", JR.str(propertyName))), "\nProperty Value: ")), JR.str(propertyValue)), this, "generatePackagePropertiesHashMap()")
                    }
                    JR.send(packagePropertiesHashMap, "jm_put_2", propertyName, propertyValue)
                } else {
                    JR.send(packagePropertiesHashMap, "jm_put_2", propertyName, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                }
            }
        }
        return(packagePropertiesHashMap)
}
JR.defineMethod(NameSpaceRequestParam.jclass, "jm_generatePackagePropertiesHashMap_1", NameSpaceRequestParam.jvm_generatePackagePropertiesHashMap_1)



