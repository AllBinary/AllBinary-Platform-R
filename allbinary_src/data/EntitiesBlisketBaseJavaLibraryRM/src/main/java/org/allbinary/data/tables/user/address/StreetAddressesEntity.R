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
# package org.allbinary.data.tables.user.address

StreetAddressesEntity.jclass <- JR.newClass("StreetAddressesEntity", function() AbSqlBean.jclass, function() list(StreetAddressesEntityInterface.jclass),
    list(logUtil = NULL, userName = NULL), FALSE)
StreetAddressesEntity.jclinitDone <- FALSE
StreetAddressesEntity.jclinit <- function() {
    if (!StreetAddressesEntity.jclinitDone) {
        StreetAddressesEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StreetAddressesEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StreetAddressesEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        StreetAddressesEntity.jfields(this)
    invisible(this)
}
StreetAddressesEntity.jnew_0 <- function() { this <- JR.newObject(StreetAddressesEntity.jclass); StreetAddressesEntity.jinit_0(this); this }

StreetAddressesEntity.jinit_1 <- function(this, userName) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        StreetAddressesEntity.jfields(this)
        this$userName <- userName
    invisible(this)
}
StreetAddressesEntity.jnew_1 <- function(jp1) { this <- JR.newObject(StreetAddressesEntity.jclass); StreetAddressesEntity.jinit_1(this, jp1); this }

StreetAddressesEntity.jvm_remove_1 <- function(this, index) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            JR.send(whereHashMap, "jm_put_2", StreetAddressData.jstatic_ID(), JR.toString(index))
            JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_deleteWhere_1", whereHashMap)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "remove")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "remove", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_remove_1", StreetAddressesEntity.jvm_remove_1)

StreetAddressesEntity.jvm_add_1 <- function(this, address) {
        JR.send(this, "jm_add_2", address, JR.get(TableDataFactory.jm_getInstance_0(), "INTEGER_MAX_VALUE_STRING"))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_add_1", StreetAddressesEntity.jvm_add_1)

StreetAddressesEntity.jvm_add_2 <- function(this, address, index) {
        jcaught1 <- tryCatch({
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", index)
            JR.send(values, "jm_add_1", this$userName)
            JR.send(values, "jm_add_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getName_0"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getStreet_0"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getCity_0"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getState_0"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getCode_0"))
            JR.send(values, "jm_add_1", JR.send(address, "jm_getCountry_0"))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(values, "jm_add_1", time)
            JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_insert_1", values)
            JR.send(this, "jm_setDefault_1", JR.send(this, "jm_getLastId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "add")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "add", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_add_2", StreetAddressesEntity.jvm_add_2)

StreetAddressesEntity.jvm_update_1 <- function(this, address) {
        jcaught1 <- tryCatch({
            addressHashMap <- JR.send(address, "jm_toHashMap_0")
            whereKeyValuePairs <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereKeyValuePairs, "jm_put_2", StreetAddressData.jstatic_ID(), JR.send(address, "jm_getId_0"))
            JR.send(whereKeyValuePairs, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_updateWhere_2", whereKeyValuePairs, addressHashMap)
            JR.send(this, "jm_setDefault_1", JR.send(address, "jm_getId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "update")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "add", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_update_1", StreetAddressesEntity.jvm_update_1)

StreetAddressesEntity.jvm_getLastId_0 <- function(this) {
        return(JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_getLargestIntegerInColumnWhere_3", StreetAddressData.jstatic_ID(), UserData.jstatic_USERNAME(), this$userName))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_getLastId_0", StreetAddressesEntity.jvm_getLastId_0)

StreetAddressesEntity.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            streetAddressVector <- BasicArrayListD.jnew_0()
            keyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            addressList <- JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_getRows_1", keyAndValue)
            size <- JR.send(addressList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                addressHashMap <- JR.send(addressList, "jm_get_1", index)
                streetAddress <- StreetAddress.jnew_1(addressHashMap)
                if (!is.null(streetAddress)) {
                    JR.send(streetAddressVector, "jm_add_1", streetAddress)
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(streetAddressVector)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "GET"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_get_0", StreetAddressesEntity.jvm_get_0)

StreetAddressesEntity.jvm_get_1 <- function(this, index) {
        jcaught1 <- tryCatch({
            keyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            JR.send(keyAndValue, "jm_put_2", StreetAddressData.jstatic_ID(), JR.toString(index))
            addressHashMap <- JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_getRow_1", keyAndValue)
            if (!is.null(addressHashMap)) {
                return(StreetAddress.jnew_1(addressHashMap))
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "GET"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_get_1", StreetAddressesEntity.jvm_get_1)

StreetAddressesEntity.jvm_getDefault_0 <- function(this) {
        jcaught1 <- tryCatch({
            addressHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            updateKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(updateKeyAndValue, "jm_put_2", StreetAddressData.jstatic_DEFAULT(), StreetAddressData.jstatic_DEFAULT())
            JR.send(updateKeyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            addressHashMap <- JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_getRow_1", updateKeyAndValue)
            if (!is.null(addressHashMap)) {
                streetAddress <- StreetAddress.jnew_1(addressHashMap)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "getDefault")
                }
                return(streetAddress)
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", "No Default Address Found", this, "getDefault")
                }
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getDefault", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_getDefault_0", StreetAddressesEntity.jvm_getDefault_0)

StreetAddressesEntity.jvm_setDefault_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            updateKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            whereKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereKeyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            streetAddress <- JR.send(this, "jm_getDefault_0")
            if (!is.null(streetAddress)) {
                JR.send(updateKeyAndValue, "jm_put_2", StreetAddressData.jstatic_DEFAULT(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                JR.send(whereKeyAndValue, "jm_put_2", StreetAddressData.jstatic_ID(), JR.send(streetAddress, "jm_getId_0"))
                JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_updateWhere_2", whereKeyAndValue, updateKeyAndValue)
            }
            JR.send(whereKeyAndValue, "jm_put_2", StreetAddressData.jstatic_ID(), value)
            JR.send(updateKeyAndValue, "jm_put_2", StreetAddressData.jstatic_DEFAULT(), StreetAddressData.jstatic_DEFAULT())
            JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_updateWhere_2", whereKeyAndValue, updateKeyAndValue)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "setDefault")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "setShippingAddress", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_setDefault_1", StreetAddressesEntity.jvm_setDefault_1)

StreetAddressesEntity.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_getUserName_0", StreetAddressesEntity.jvm_getUserName_0)

StreetAddressesEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", JR.send(this, "jm_getTableName_0")), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", StreetAddressData.jstatic_ID()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", StreetAddressData.jstatic_DEFAULT()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", StreetAddressData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", StreetAddressData.jstatic_STREET()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", StreetAddressData.jstatic_CITY()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", StreetAddressData.jstatic_STATE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", StreetAddressData.jstatic_CODE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", StreetAddressData.jstatic_COUNTRY()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", StreetAddressData.jstatic_ID()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_createTableStatement_0", StreetAddressesEntity.jvm_createTableStatement_0)

StreetAddressesEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_createTable_0", StreetAddressesEntity.jvm_createTable_0)

StreetAddressesEntity.jvm_drop_0 <- function(this) {
        return(JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_drop_0", StreetAddressesEntity.jvm_drop_0)

StreetAddressesEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(StreetAddressesEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(StreetAddressesEntity.jclass, "jm_dropTable_0", StreetAddressesEntity.jvm_dropTable_0)



