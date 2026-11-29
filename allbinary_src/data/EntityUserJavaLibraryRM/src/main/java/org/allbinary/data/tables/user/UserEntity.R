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
# package org.allbinary.data.tables.user

UserEntity.jclass <- JR.newClass("UserEntity", function() AbSqlBean.jclass, function() list(UserEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL, COMMAND_SUCCESS_FOR_USER = NULL, PASSWORD_LABEL = NULL, EQUALS = NULL, COMMAND_SUCCESS_BUT_LOGIN_FAILED = NULL, INVALID_PASSWORD_LABEL = NULL, NOT_EQUAL = NULL, END_QUOTES = NULL), FALSE)
UserEntity.jclinitDone <- FALSE
UserEntity.jclinit <- function() {
    if (!UserEntity.jclinitDone) {
        UserEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "user"
    this$COMMAND_SUCCESS_FOR_USER <- "Command Success for user: "
    this$PASSWORD_LABEL <- " Password: "
    this$EQUALS <- "=="
    this$COMMAND_SUCCESS_BUT_LOGIN_FAILED <- "Command Success but login failed for user: "
    this$INVALID_PASSWORD_LABEL <- " Password: \n\""
    this$NOT_EQUAL <- "\"!=\""
    this$END_QUOTES <- JR.get(CommonSeps.jm_getInstance_0(), "QUOTE")
    invisible(NULL)
}

UserEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        UserEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
UserEntity.jnew_0 <- function() { this <- JR.newObject(UserEntity.jclass); UserEntity.jinit_0(this); this }

UserEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(UserEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserEntity.jclass, "jm_insert_1", UserEntity.jvm_insert_1)

UserEntity.jvm_getAdministrators_0 <- function(this) {
        return(JR.send(this, "jm_getUsersWithRole_1", JR.get(UserRoleFactory.jm_getInstance_0(), "ADMINISTRATOR")))
}
JR.defineMethod(UserEntity.jclass, "jm_getAdministrators_0", UserEntity.jvm_getAdministrators_0)

UserEntity.jvm_getStoreManagers_1 <- function(this, storeFrontInterface) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        usersVector <- BasicArrayListD.jnew_0()
        JR.send(keysAndValues, "jm_put_2", JR.toString(UserRoleData.jstatic_NAME()), JR.toString(JR.get(UserRoleFactory.jm_getInstance_0(), "STOREMANAGER")))
        JR.send(keysAndValues, "jm_put_2", UserData.jstatic_PERMISSIONS(), JR.send(storeFrontInterface, "jm_getName_0"))
        usersHashMapVector <- JR.sendSuper(UserEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(usersHashMapVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            userHashMap <- JR.send(usersHashMapVector, "jm_get_1", i)
            if (!is.null(userHashMap)) {
                JR.send(usersVector, "jm_add_1", User.jnew_1(userHashMap))
            }
                i <- JR.i32(i + 1)
            }
        }
        return(usersVector)
}
JR.defineMethod(UserEntity.jclass, "jm_getStoreManagers_1", UserEntity.jvm_getStoreManagers_1)

UserEntity.jvm_getCustomers_0 <- function(this) {
        return(JR.send(this, "jm_getUsersWithRole_1", JR.get(UserRoleFactory.jm_getInstance_0(), "CUSTOMER")))
}
JR.defineMethod(UserEntity.jclass, "jm_getCustomers_0", UserEntity.jvm_getCustomers_0)

UserEntity.jvm_getUsersWithRole_1 <- function(this, userRole) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        usersVector <- BasicArrayListD.jnew_0()
        JR.send(keysAndValues, "jm_put_2", JR.toString(UserRoleData.jstatic_NAME()), JR.toString(userRole))
        usersHashMapVector <- JR.sendSuper(UserEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(usersHashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            userHashMap <- JR.send(usersHashMapVector, "jm_get_1", index)
            if (!is.null(userHashMap)) {
                JR.send(usersVector, "jm_add_1", User.jnew_1(userHashMap))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(usersVector)
}
JR.defineMethod(UserEntity.jclass, "jm_getUsersWithRole_1", UserEntity.jvm_getUsersWithRole_1)

UserEntity.jvm_getUsers_1 <- function(this, storeFrontInterface) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        usersVector <- BasicArrayListD.jnew_0()
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), JR.send(storeFrontInterface, "jm_getName_0"))
        usersHashMapVector <- JR.sendSuper(UserEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(usersHashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            userHashMap <- JR.send(usersHashMapVector, "jm_get_1", index)
            if (!is.null(userHashMap)) {
                JR.send(usersVector, "jm_add_1", User.jnew_1(userHashMap))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(usersVector)
}
JR.defineMethod(UserEntity.jclass, "jm_getUsers_1", UserEntity.jvm_getUsers_1)

UserEntity.jvm_getUser_1 <- function(this, userName) {
        row <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(row, "jm_put_2", UserData.jstatic_USERNAME(), userName)
        userHashMap <- JR.sendSuper(UserEntity.jclass, this, "jm_getRow_1", row)
        if (!is.null(userHashMap)) {
            return(CreateUserFactory.jm_getInstance_1(userHashMap))
        } else {
            return(NULL)
        }
}
JR.defineMethod(UserEntity.jclass, "jm_getUser_1", UserEntity.jvm_getUser_1)

UserEntity.jvm_deleteWhere_2 <- function(this, key, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(UserEntity.jclass, this, "jm_deleteWhere_2", key, value)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "deleteWhere")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "deleteWhere", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserEntity.jclass, "jm_deleteWhere_2", UserEntity.jvm_deleteWhere_2)

UserEntity.jvm_login_2 <- function(this, userName, password) {
        jcaught1 <- tryCatch({
            isUserNameAndPasswordCorrect <- 0
            result <- JR.sendSuper(UserEntity.jclass, this, "jm_getField_3", UserData.jstatic_USERNAME(), userName, UserData.jstatic_PASSWORD())
            encryption <- JR.sendSuper(UserEntity.jclass, this, "jm_getField_3", UserData.jstatic_USERNAME(), userName, JR.get(EntryData.jm_getInstance_0(), "ENCRYPTION"))
            if (!is.null(encryption) && JR.compareTo(encryption, JR.get(this$stringUtil, "EMPTY_STRING")) != 0) {
                isUserNameAndPasswordCorrect <- JR.compareTo(result, JR.send(SuperCrypt.jnew_1(JR.send(encryption, "jm_intValue_0")), "jm_encrypt_1", password))
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat("Command Success but login failed for user: ", JR.str(userName))), " because user did not exist"), this, "login")
                }
                return(GLOBALS2.jstatic_LOGINFAILED())
            }
            if (isUserNameAndPasswordCorrect == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", this$COMMAND_SUCCESS_FOR_USER)
                    JR.send(stringBuffer, "jm_append_1", userName)
                    JR.send(stringBuffer, "jm_append_1", this$PASSWORD_LABEL)
                    JR.send(stringBuffer, "jm_append_1", password)
                    JR.send(stringBuffer, "jm_append_1", this$EQUALS)
                    JR.send(stringBuffer, "jm_append_1", result)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "login")
                }
                return(GLOBALS2.jstatic_LOGINSUCCESS())
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", this$COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                    JR.send(stringBuffer, "jm_append_1", userName)
                    JR.send(stringBuffer, "jm_append_1", this$INVALID_PASSWORD_LABEL)
                    JR.send(stringBuffer, "jm_append_1", JR.send(SuperCrypt.jnew_1(JR.send(encryption, "jm_intValue_0")), "jm_encrypt_1", password))
                    JR.send(stringBuffer, "jm_append_1", this$NOT_EQUAL)
                    JR.send(stringBuffer, "jm_append_1", result)
                    JR.send(stringBuffer, "jm_append_1", this$END_QUOTES)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "login")
                }
                return(GLOBALS2.jstatic_LOGINFAILED())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "login", e)
            }
            return("Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserEntity.jclass, "jm_login_2", UserEntity.jvm_login_2)

UserEntity.jvm_update_2 <- function(this, userName, updatedValues) {
        JR.sendSuper(UserEntity.jclass, this, "jm_updateWhere_3", UserData.jstatic_USERNAME(), userName, updatedValues)
}
JR.defineMethod(UserEntity.jclass, "jm_update_2", UserEntity.jvm_update_2)

UserEntity.jvm_dropTables_0 <- function(this) {
        return(JR.sendSuper(UserEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(UserEntity.jclass, "jm_dropTables_0", UserEntity.jvm_dropTables_0)

UserEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- EntryData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", UserData.jstatic_PREFIXNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_FIRSTNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_LASTNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_MIDDLENAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_SUFFIXNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_COMPANY()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_POSITIONATCOMPANY()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_MAINEMAIL()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", UserData.jstatic_SECONDARYEMAIL()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_HOMEPHONE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_CELLPHONE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_WORKPHONE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_OTHERCONTACT()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_ELECTRONICDEVICE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_FAX()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", JR.toString(UserRoleData.jstatic_NAME())), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", UserData.jstatic_CONFIGURATION()), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", UserData.jstatic_PERMISSIONS()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", JR.get(entryData, "ENCRYPTION")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", UserData.jstatic_SECRET()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", UserData.jstatic_PASSWORD()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(entryData, "ENABLE")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", JR.get(entryData, "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(entryData, "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(UserEntity.jclass, "jm_createTableStatement_0", UserEntity.jvm_createTableStatement_0)

UserEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(UserEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(UserEntity.jclass, "jm_createTable_0", UserEntity.jvm_createTable_0)

UserEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(UserEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(UserEntity.jclass, "jm_dropTable_0", UserEntity.jvm_dropTable_0)



