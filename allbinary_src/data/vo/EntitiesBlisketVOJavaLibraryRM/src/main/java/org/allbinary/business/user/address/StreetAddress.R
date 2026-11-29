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
# package org.allbinary.business.user.address

StreetAddress.jclass <- JR.newClass("StreetAddress", function() JObject.jclass, function() list(),
    list(logUtil = NULL, id = NULL, name = NULL, street = NULL, city = NULL, state = NULL, code = NULL, country = NULL, isDefault = FALSE), FALSE)
StreetAddress.jclinitDone <- FALSE
StreetAddress.jclinit <- function() {
    if (!StreetAddress.jclinitDone) {
        StreetAddress.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StreetAddress.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$isDefault <- FALSE
    invisible(NULL)
}

StreetAddress.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StreetAddress.jfields(this)
    invisible(this)
}
StreetAddress.jnew_0 <- function() { this <- JR.newObject(StreetAddress.jclass); StreetAddress.jinit_0(this); this }

StreetAddress.jinit_1 <- function(this, jp1) {
    invisible(this)
}
StreetAddress.jnew_1 <- function(jp1) { this <- JR.newObject(StreetAddress.jclass); StreetAddress.jinit_1(this, jp1); this }

StreetAddress.jinit_6 <- function(this, name, street, city, state, code, country) {
    JObject.jinit_0(this)
    StreetAddress.jfields(this)
        this$name <- name
        this$street <- street
        this$city <- city
        this$state <- state
        this$code <- code
        this$country <- country
        JR.send(this, "jm_log_0")
    invisible(this)
}
StreetAddress.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(StreetAddress.jclass); StreetAddress.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

StreetAddress.jvm_log_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Created Address: \n", JR.str(JR.send(this, "jm_toHashMap_0"))), this, "log")
        }
}
JR.defineMethod(StreetAddress.jclass, "jm_log_0", StreetAddress.jvm_log_0)

StreetAddress.jvm_setId_1 <- function(this, id) {
        this$id <- id
}
JR.defineMethod(StreetAddress.jclass, "jm_setId_1", StreetAddress.jvm_setId_1)

StreetAddress.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(StreetAddress.jclass, "jm_setName_1", StreetAddress.jvm_setName_1)

StreetAddress.jvm_setStreet_1 <- function(this, value) {
        this$street <- value
}
JR.defineMethod(StreetAddress.jclass, "jm_setStreet_1", StreetAddress.jvm_setStreet_1)

StreetAddress.jvm_setCity_1 <- function(this, value) {
        this$city <- value
}
JR.defineMethod(StreetAddress.jclass, "jm_setCity_1", StreetAddress.jvm_setCity_1)

StreetAddress.jvm_setState_1 <- function(this, value) {
        this$state <- value
}
JR.defineMethod(StreetAddress.jclass, "jm_setState_1", StreetAddress.jvm_setState_1)

StreetAddress.jvm_setCode_1 <- function(this, value) {
        this$code <- value
}
JR.defineMethod(StreetAddress.jclass, "jm_setCode_1", StreetAddress.jvm_setCode_1)

StreetAddress.jvm_setCountry_1 <- function(this, value) {
        this$country <- value
}
JR.defineMethod(StreetAddress.jclass, "jm_setCountry_1", StreetAddress.jvm_setCountry_1)

StreetAddress.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(StreetAddress.jclass, "jm_getName_0", StreetAddress.jvm_getName_0)

StreetAddress.jvm_getStreet_0 <- function(this) {
        return(this$street)
}
JR.defineMethod(StreetAddress.jclass, "jm_getStreet_0", StreetAddress.jvm_getStreet_0)

StreetAddress.jvm_getCity_0 <- function(this) {
        return(this$city)
}
JR.defineMethod(StreetAddress.jclass, "jm_getCity_0", StreetAddress.jvm_getCity_0)

StreetAddress.jvm_getState_0 <- function(this) {
        return(this$state)
}
JR.defineMethod(StreetAddress.jclass, "jm_getState_0", StreetAddress.jvm_getState_0)

StreetAddress.jvm_getCode_0 <- function(this) {
        return(this$code)
}
JR.defineMethod(StreetAddress.jclass, "jm_getCode_0", StreetAddress.jvm_getCode_0)

StreetAddress.jvm_getCountry_0 <- function(this) {
        return(this$country)
}
JR.defineMethod(StreetAddress.jclass, "jm_getCountry_0", StreetAddress.jvm_getCountry_0)

StreetAddress.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(StreetAddress.jclass, "jm_getId_0", StreetAddress.jvm_getId_0)

StreetAddress.jvm_isDefault_0 <- function(this) {
        return(this$isDefault)
}
JR.defineMethod(StreetAddress.jclass, "jm_isDefault_0", StreetAddress.jvm_isDefault_0)

StreetAddress.jvm_isEmpty_0 <- function(this) {
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (is.null(JR.send(this, "jm_getName_0")) && JR.compareTo(JR.send(this, "jm_getName_0"), EMPTY_STRING) == 0 && is.null(JR.send(this, "jm_getStreet_0")) && JR.compareTo(JR.send(this, "jm_getStreet_0"), EMPTY_STRING) == 0 && is.null(JR.send(this, "jm_getCity_0")) && JR.compareTo(JR.send(this, "jm_getCity_0"), EMPTY_STRING) == 0 && is.null(JR.send(this, "jm_getState_0")) && JR.compareTo(JR.send(this, "jm_getState_0"), EMPTY_STRING) == 0 && is.null(JR.send(this, "jm_getCode_0")) && JR.compareTo(JR.send(this, "jm_getCode_0"), EMPTY_STRING) == 0 && is.null(JR.send(this, "jm_getCountry_0")) && JR.compareTo(JR.send(this, "jm_getCountry_0"), EMPTY_STRING) == 0) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(StreetAddress.jclass, "jm_isEmpty_0", StreetAddress.jvm_isEmpty_0)

StreetAddress.jvm_isValid_0 <- function(this) {
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (is.null(JR.send(this, "jm_getName_0")) || JR.compareTo(JR.send(this, "jm_getName_0"), EMPTY_STRING) == 0 || is.null(JR.send(this, "jm_getStreet_0")) || JR.compareTo(JR.send(this, "jm_getStreet_0"), EMPTY_STRING) == 0 || is.null(JR.send(this, "jm_getCity_0")) || JR.compareTo(JR.send(this, "jm_getCity_0"), EMPTY_STRING) == 0 || is.null(JR.send(this, "jm_getState_0")) || JR.compareTo(JR.send(this, "jm_getState_0"), EMPTY_STRING) == 0 || is.null(JR.send(this, "jm_getCode_0")) || JR.compareTo(JR.send(this, "jm_getCode_0"), EMPTY_STRING) == 0 || is.null(JR.send(this, "jm_getCountry_0")) || JR.compareTo(JR.send(this, "jm_getCountry_0"), EMPTY_STRING) == 0) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StreetAddress.jclass, "jm_isValid_0", StreetAddress.jvm_isValid_0)

StreetAddress.jvm_validationInfo_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Address Failed To Validate - All fields must contain data.<br></br>")
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getName_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid name")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getStreet_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid street")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getCity_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid city")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getState_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid state")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getCode_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid zipcode")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.send(this, "jm_getCountry_0"), StreetAddressData.jstatic_MIN(), StreetAddressData.jstatic_MAX())) {
            JR.send(stringBuffer, "jm_append_1", "Please enter a valid country")
            JR.send(stringBuffer, "jm_append_1", "<br></br>")
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(StreetAddress.jclass, "jm_validationInfo_0", StreetAddress.jvm_validationInfo_0)

StreetAddress.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StreetAddress.jclass, "jm_toValidationInfoDoc_0", StreetAddress.jvm_toValidationInfoDoc_0)

StreetAddress.jvm_toValidationInfoNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", StreetAddressData.jstatic_FORM())
            JR.send(node, "jm_appendChild_1", JR.send(this, "jm_toXmlNode_1", document))
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "toValidationInfoNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddress.jclass, "jm_toValidationInfoNode_1", StreetAddress.jvm_toValidationInfoNode_1)

StreetAddress.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_ID(), this$id)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_NAME(), this$name)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_STREET(), this$street)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_CITY(), this$city)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_STATE(), this$state)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_CODE(), this$code)
        JR.send(hashMap, "jm_put_2", StreetAddressData.jstatic_COUNTRY(), this$country)
        return(hashMap)
}
JR.defineMethod(StreetAddress.jclass, "jm_toHashMap_0", StreetAddress.jvm_toHashMap_0)

StreetAddress.jvm_toXmlNode_1 <- function(this, document) {
        stringUtil <- StringUtil.jm_getInstance_0()
        hashMap <- JR.send(this, "jm_toHashMap_0")
        keySet <- JR.send(hashMap, "jm_keySet_0")
        keyArray <- JR.send(keySet, "jm_toArray_0")
        size <- JR.alength(keyArray)
        node <- JR.send(document, "jm_createElement_1", StreetAddressData.jstatic_ADDRESS())
        {
            i <- 0
            while (i < size) {
            name <- JR.aget(keyArray, i)
            value <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", name))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(StreetAddress.jclass, "jm_toXmlNode_1", StreetAddress.jvm_toXmlNode_1)



