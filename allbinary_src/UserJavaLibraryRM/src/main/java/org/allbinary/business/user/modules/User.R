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
# package org.allbinary.business.user.modules

User.jclass <- JR.newClass("User", function() JObject.jclass, function() list(UserInterface.jclass),
    list(logUtil = NULL, userName = NULL, prefixName = NULL, firstName = NULL, lastName = NULL, middleName = NULL, suffixName = NULL, company = NULL, positionAtCompany = NULL, mainEmail = NULL, secondaryEmail = NULL, homePhone = NULL, cellPhone = NULL, workPhone = NULL, otherContact = NULL, electronicDevice = NULL, fax = NULL, role = NULL, encryption = NULL, secret = NULL, password = NULL, enable = NULL, permissions = NULL, userConfigurationInterface = NULL), FALSE)
User.jclinitDone <- FALSE
User.jclinit <- function() {
    if (!User.jclinitDone) {
        User.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

User.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

User.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    User.jfields(this)
        this$userConfigurationInterface <- UserConfigurationInterfaceFactory.jm_getInstance_0()
        this$password <- Password.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    invisible(this)
}
User.jnew_0 <- function() { this <- JR.newObject(User.jclass); User.jinit_0(this); this }

User.jinit_1 <- function(this, jp1) {
    invisible(this)
}
User.jnew_1 <- function(jp1) { this <- JR.newObject(User.jclass); User.jinit_1(this, jp1); this }

User.jvm_getFormData_1 <- function(this, userHashMap) {
        this$userName <- JR.send(UserName.jnew_1(userHashMap), "jm_get_0")
        stringUtil <- StringUtil.jm_getInstance_0()
        passwordString <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_PASSWORD()))
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", this$userName) && JR.send(stringValidationUtil, "jm_isEmpty_1", passwordString)) {
            this$userName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME()))
            passwordString <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", WeblisketSessionData.jstatic_REMOVABLEPASSWORD()))
        }
        encryption <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ENCRYPTION")))
        secret <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_SECRET()))
        this$password <- Password.jnew_1(passwordString)
        this$prefixName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_PREFIXNAME()))
        this$firstName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_FIRSTNAME()))
        this$lastName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_LASTNAME()))
        this$middleName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_MIDDLENAME()))
        this$suffixName <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_SUFFIXNAME()))
        this$company <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_COMPANY()))
        this$positionAtCompany <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_POSITIONATCOMPANY()))
        this$mainEmail <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_MAINEMAIL()))
        this$secondaryEmail <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_SECONDARYEMAIL()))
        this$homePhone <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_HOMEPHONE()))
        this$cellPhone <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_CELLPHONE()))
        this$workPhone <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_WORKPHONE()))
        this$otherContact <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_OTHERCONTACT()))
        this$electronicDevice <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_ELECTRONICDEVICE()))
        this$fax <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_FAX()))
        this$role <- UserRoleB.jm_getRole_1(JR.send(userHashMap, "jm_get_1", JR.toString(UserRoleData.jstatic_NAME())))
        this$permissions <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", UserData.jstatic_PERMISSIONS()))
        if (!JR.send(stringValidationUtil, "jm_isEmpty_1", this$permissions) && JR.compareTo(this$permissions, JR.get(StoreFrontData.jm_getInstance_0(), "NAME")) == 0) {
            this$permissions <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
        } else if (is.null(this$permissions)) {
            this$permissions <- "No Permissions"
        }
        this$enable <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(userHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE")))
}
JR.defineMethod(User.jclass, "jm_getFormData_1", User.jvm_getFormData_1)

User.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            valid <- TRUE
            if (!JR.send(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", this$userName), "jm_booleanValue_0")) {
                valid <- FALSE
            }
            if (!JR.send(JR.send(this$password, "jm_isValid_0"), "jm_booleanValue_0")) {
                valid <- FALSE
            }
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$firstName, 1, UserData.jstatic_MAXLEN())) {
                valid <- FALSE
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$lastName, 1, UserData.jstatic_MAXLEN())) {
                valid <- FALSE
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$mainEmail, 1, UserData.jstatic_MAXLEN()) || JR.indexOf(this$mainEmail, "@") == JR.i32(-1)) {
                valid <- FALSE
            }
            return(valid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VALIDATIONERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", "Failed to validate form", this, JR.get(commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(User.jclass, "jm_isValid_0", User.jvm_isValid_0)

User.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", UserName.jm_getValidationInfo_1(this$userName))
            JR.send(stringBuffer, "jm_append_1", JR.send(this$password, "jm_getValidationInfo_0"))
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$firstName, 1, UserData.jstatic_MAXLEN())) {
                JR.send(stringBuffer, "jm_append_1", "Please enter a valid First Name.<br />")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$lastName, 1, UserData.jstatic_MAXLEN())) {
                JR.send(stringBuffer, "jm_append_1", "Please enter a valid Last Name.<br />")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$mainEmail, 1, UserData.jstatic_MAXLEN()) || JR.indexOf(this$mainEmail, "@") == JR.i32(-1)) {
                JR.send(stringBuffer, "jm_append_1", "Please enter a valid email address.<br />")
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Validating Form")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(User.jclass, "jm_validationInfo_0", User.jvm_validationInfo_0)

User.jvm_setUserName_1 <- function(this, value) {
        this$userName <- value
}
JR.defineMethod(User.jclass, "jm_setUserName_1", User.jvm_setUserName_1)

User.jvm_setPrefixName_1 <- function(this, value) {
        this$prefixName <- value
}
JR.defineMethod(User.jclass, "jm_setPrefixName_1", User.jvm_setPrefixName_1)

User.jvm_setFirstName_1 <- function(this, value) {
        this$firstName <- value
}
JR.defineMethod(User.jclass, "jm_setFirstName_1", User.jvm_setFirstName_1)

User.jvm_setLastName_1 <- function(this, value) {
        this$lastName <- value
}
JR.defineMethod(User.jclass, "jm_setLastName_1", User.jvm_setLastName_1)

User.jvm_setMiddleName_1 <- function(this, value) {
        this$middleName <- value
}
JR.defineMethod(User.jclass, "jm_setMiddleName_1", User.jvm_setMiddleName_1)

User.jvm_setSuffixName_1 <- function(this, value) {
        this$suffixName <- value
}
JR.defineMethod(User.jclass, "jm_setSuffixName_1", User.jvm_setSuffixName_1)

User.jvm_setCompany_1 <- function(this, value) {
        this$company <- value
}
JR.defineMethod(User.jclass, "jm_setCompany_1", User.jvm_setCompany_1)

User.jvm_setPositionAtCompany_1 <- function(this, value) {
        this$positionAtCompany <- value
}
JR.defineMethod(User.jclass, "jm_setPositionAtCompany_1", User.jvm_setPositionAtCompany_1)

User.jvm_setMainEmail_1 <- function(this, value) {
        this$mainEmail <- value
}
JR.defineMethod(User.jclass, "jm_setMainEmail_1", User.jvm_setMainEmail_1)

User.jvm_setSecondaryEmail_1 <- function(this, value) {
        this$secondaryEmail <- value
}
JR.defineMethod(User.jclass, "jm_setSecondaryEmail_1", User.jvm_setSecondaryEmail_1)

User.jvm_setHomePhone_1 <- function(this, value) {
        this$homePhone <- value
}
JR.defineMethod(User.jclass, "jm_setHomePhone_1", User.jvm_setHomePhone_1)

User.jvm_setCellPhone_1 <- function(this, value) {
        this$cellPhone <- value
}
JR.defineMethod(User.jclass, "jm_setCellPhone_1", User.jvm_setCellPhone_1)

User.jvm_setWorkPhone_1 <- function(this, value) {
        this$workPhone <- value
}
JR.defineMethod(User.jclass, "jm_setWorkPhone_1", User.jvm_setWorkPhone_1)

User.jvm_setOtherContact_1 <- function(this, value) {
        this$otherContact <- value
}
JR.defineMethod(User.jclass, "jm_setOtherContact_1", User.jvm_setOtherContact_1)

User.jvm_setElectronicContact_1 <- function(this, value) {
        this$electronicDevice <- value
}
JR.defineMethod(User.jclass, "jm_setElectronicContact_1", User.jvm_setElectronicContact_1)

User.jvm_setFax_1 <- function(this, value) {
        this$fax <- value
}
JR.defineMethod(User.jclass, "jm_setFax_1", User.jvm_setFax_1)

User.jvm_setRole_1 <- function(this, role) {
        this$role <- role
}
JR.defineMethod(User.jclass, "jm_setRole_1", User.jvm_setRole_1)

User.jvm_setPermissions_1 <- function(this, value) {
        this$permissions <- value
}
JR.defineMethod(User.jclass, "jm_setPermissions_1", User.jvm_setPermissions_1)

User.jvm_setEncryption_1 <- function(this, value) {
        this$encryption <- value
}
JR.defineMethod(User.jclass, "jm_setEncryption_1", User.jvm_setEncryption_1)

User.jvm_setSecret_1 <- function(this, value) {
        this$secret <- value
}
JR.defineMethod(User.jclass, "jm_setSecret_1", User.jvm_setSecret_1)

User.jvm_setPassword_1 <- function(this, value) {
        JR.send(this$password, "jm_set_1", value)
}
JR.defineMethod(User.jclass, "jm_setPassword_1", User.jvm_setPassword_1)

User.jvm_enable_0 <- function(this) {
        JR.send(this, "jm_setEnable_1", "Yes")
}
JR.defineMethod(User.jclass, "jm_enable_0", User.jvm_enable_0)

User.jvm_disable_0 <- function(this) {
        JR.send(this, "jm_setEnable_1", "No")
}
JR.defineMethod(User.jclass, "jm_disable_0", User.jvm_disable_0)

User.jvm_setEnable_1 <- function(this, enable) {
        this$enable <- enable
}
JR.defineMethod(User.jclass, "jm_setEnable_1", User.jvm_setEnable_1)

User.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(User.jclass, "jm_getUserName_0", User.jvm_getUserName_0)

User.jvm_getPrefixName_0 <- function(this) {
        return(this$prefixName)
}
JR.defineMethod(User.jclass, "jm_getPrefixName_0", User.jvm_getPrefixName_0)

User.jvm_getFirstName_0 <- function(this) {
        return(this$firstName)
}
JR.defineMethod(User.jclass, "jm_getFirstName_0", User.jvm_getFirstName_0)

User.jvm_getLastName_0 <- function(this) {
        return(this$lastName)
}
JR.defineMethod(User.jclass, "jm_getLastName_0", User.jvm_getLastName_0)

User.jvm_getMiddleName_0 <- function(this) {
        return(this$middleName)
}
JR.defineMethod(User.jclass, "jm_getMiddleName_0", User.jvm_getMiddleName_0)

User.jvm_getSuffixName_0 <- function(this) {
        return(this$suffixName)
}
JR.defineMethod(User.jclass, "jm_getSuffixName_0", User.jvm_getSuffixName_0)

User.jvm_getCompany_0 <- function(this) {
        return(this$company)
}
JR.defineMethod(User.jclass, "jm_getCompany_0", User.jvm_getCompany_0)

User.jvm_getPositionAtCompany_0 <- function(this) {
        return(this$positionAtCompany)
}
JR.defineMethod(User.jclass, "jm_getPositionAtCompany_0", User.jvm_getPositionAtCompany_0)

User.jvm_getMainEmail_0 <- function(this) {
        return(this$mainEmail)
}
JR.defineMethod(User.jclass, "jm_getMainEmail_0", User.jvm_getMainEmail_0)

User.jvm_getSecondaryEmail_0 <- function(this) {
        return(this$secondaryEmail)
}
JR.defineMethod(User.jclass, "jm_getSecondaryEmail_0", User.jvm_getSecondaryEmail_0)

User.jvm_getHomePhone_0 <- function(this) {
        return(this$homePhone)
}
JR.defineMethod(User.jclass, "jm_getHomePhone_0", User.jvm_getHomePhone_0)

User.jvm_getCellPhone_0 <- function(this) {
        return(this$cellPhone)
}
JR.defineMethod(User.jclass, "jm_getCellPhone_0", User.jvm_getCellPhone_0)

User.jvm_getWorkPhone_0 <- function(this) {
        return(this$workPhone)
}
JR.defineMethod(User.jclass, "jm_getWorkPhone_0", User.jvm_getWorkPhone_0)

User.jvm_getOtherContact_0 <- function(this) {
        return(this$otherContact)
}
JR.defineMethod(User.jclass, "jm_getOtherContact_0", User.jvm_getOtherContact_0)

User.jvm_getElectronicContact_0 <- function(this) {
        return(this$electronicDevice)
}
JR.defineMethod(User.jclass, "jm_getElectronicContact_0", User.jvm_getElectronicContact_0)

User.jvm_getFax_0 <- function(this) {
        return(this$fax)
}
JR.defineMethod(User.jclass, "jm_getFax_0", User.jvm_getFax_0)

User.jvm_getRole_0 <- function(this) {
        return(this$role)
}
JR.defineMethod(User.jclass, "jm_getRole_0", User.jvm_getRole_0)

User.jvm_getPermissions_0 <- function(this) {
        return(this$permissions)
}
JR.defineMethod(User.jclass, "jm_getPermissions_0", User.jvm_getPermissions_0)

User.jvm_getEncryption_0 <- function(this) {
        return(this$encryption)
}
JR.defineMethod(User.jclass, "jm_getEncryption_0", User.jvm_getEncryption_0)

User.jvm_getSecret_0 <- function(this) {
        return(this$secret)
}
JR.defineMethod(User.jclass, "jm_getSecret_0", User.jvm_getSecret_0)

User.jvm_getPassword_0 <- function(this) {
        return(JR.send(this$password, "jm_get_0"))
}
JR.defineMethod(User.jclass, "jm_getPassword_0", User.jvm_getPassword_0)

User.jvm_toVector_0 <- function(this) {
        values <- BasicArrayListD.jnew_0()
        JR.send(values, "jm_add_1", this$userName)
        JR.send(values, "jm_add_1", this$prefixName)
        JR.send(values, "jm_add_1", this$firstName)
        JR.send(values, "jm_add_1", this$lastName)
        JR.send(values, "jm_add_1", this$middleName)
        JR.send(values, "jm_add_1", this$suffixName)
        JR.send(values, "jm_add_1", this$company)
        JR.send(values, "jm_add_1", this$positionAtCompany)
        JR.send(values, "jm_add_1", this$mainEmail)
        JR.send(values, "jm_add_1", this$secondaryEmail)
        JR.send(values, "jm_add_1", this$homePhone)
        JR.send(values, "jm_add_1", this$cellPhone)
        JR.send(values, "jm_add_1", this$workPhone)
        JR.send(values, "jm_add_1", this$otherContact)
        JR.send(values, "jm_add_1", this$electronicDevice)
        JR.send(values, "jm_add_1", this$fax)
        JR.send(values, "jm_add_1", JR.toString(JR.send(this, "jm_getRole_0")))
        userConfigurationDomDocumentMapping <- UserConfigurationDomDocumentMapping.jnew_1(JR.send(this, "jm_getUserConfigurationInterface_0"))
        JR.send(values, "jm_add_1", JR.send(userConfigurationDomDocumentMapping, "jm_toDomDocumentString_0"))
        JR.send(values, "jm_add_1", this$permissions)
        JR.send(values, "jm_addAllList_1", JR.send(this$password, "jm_toVector_1", this$secret))
        JR.send(values, "jm_add_1", this$enable)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_add_1", time)
        JR.send(values, "jm_add_1", time)
        return(values)
}
JR.defineMethod(User.jclass, "jm_toVector_0", User.jvm_toVector_0)

User.jvm_toHashMap_0 <- function(this) {
        values <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(values, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
        JR.send(values, "jm_put_2", UserData.jstatic_PREFIXNAME(), this$prefixName)
        JR.send(values, "jm_put_2", UserData.jstatic_FIRSTNAME(), this$firstName)
        JR.send(values, "jm_put_2", UserData.jstatic_LASTNAME(), this$lastName)
        JR.send(values, "jm_put_2", UserData.jstatic_MIDDLENAME(), this$middleName)
        JR.send(values, "jm_put_2", UserData.jstatic_SUFFIXNAME(), this$suffixName)
        JR.send(values, "jm_put_2", UserData.jstatic_COMPANY(), this$company)
        JR.send(values, "jm_put_2", UserData.jstatic_POSITIONATCOMPANY(), this$positionAtCompany)
        JR.send(values, "jm_put_2", UserData.jstatic_MAINEMAIL(), this$mainEmail)
        JR.send(values, "jm_put_2", UserData.jstatic_SECONDARYEMAIL(), this$secondaryEmail)
        JR.send(values, "jm_put_2", UserData.jstatic_HOMEPHONE(), this$homePhone)
        JR.send(values, "jm_put_2", UserData.jstatic_CELLPHONE(), this$cellPhone)
        JR.send(values, "jm_put_2", UserData.jstatic_WORKPHONE(), this$workPhone)
        JR.send(values, "jm_put_2", UserData.jstatic_OTHERCONTACT(), this$otherContact)
        JR.send(values, "jm_put_2", UserData.jstatic_ELECTRONICDEVICE(), this$electronicDevice)
        JR.send(values, "jm_put_2", UserData.jstatic_FAX(), this$fax)
        if (!is.null(JR.send(this, "jm_getRole_0"))) {
            JR.send(values, "jm_put_2", JR.toString(UserRoleData.jstatic_NAME()), JR.toString(JR.send(this, "jm_getRole_0")))
        }
        userConfigurationDomDocumentMapping <- UserConfigurationDomDocumentMapping.jnew_1(JR.send(this, "jm_getUserConfigurationInterface_0"))
        JR.send(values, "jm_put_2", UserData.jstatic_CONFIGURATION(), JR.send(userConfigurationDomDocumentMapping, "jm_toDomDocumentString_0"))
        JR.send(values, "jm_put_2", UserData.jstatic_PERMISSIONS(), this$permissions)
        JR.send(values, "jm_putAll_1", JR.send(this$password, "jm_toHashMap_1", this$secret))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENABLE"), this$enable)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(values, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(values)
}
JR.defineMethod(User.jclass, "jm_toHashMap_0", User.jvm_toHashMap_0)

User.jvm_toPasswordHashMap_0 <- function(this) {
        return(JR.send(this$password, "jm_toHashMap_1", this$secret))
}
JR.defineMethod(User.jclass, "jm_toPasswordHashMap_0", User.jvm_toPasswordHashMap_0)

User.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setAuthenticated_0")
        JR.send(weblisketSession, "jm_setRole_1", JR.send(this, "jm_getRole_0"))
        JR.send(weblisketSession, "jm_setUserName_1", JR.send(this, "jm_getUserName_0"))
}
JR.defineMethod(User.jclass, "jm_validateSession_1", User.jvm_validateSession_1)

User.jvm_updateSession_1 <- function(this, weblisketSession) {
}
JR.defineMethod(User.jclass, "jm_updateSession_1", User.jvm_updateSession_1)

User.jvm_isSessionValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(User.jclass, "jm_isSessionValid_0", User.jvm_isSessionValid_0)

User.jvm_getKey_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(User.jclass, "jm_getKey_0", User.jvm_getKey_0)

User.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(User.jclass, "jm_toValidationInfoDoc_0", User.jvm_toValidationInfoDoc_0)

User.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(User.jclass, "jm_toValidationInfoNode_1", User.jvm_toValidationInfoNode_1)

User.jvm_getUserConfigurationInterface_0 <- function(this) {
        return(this$userConfigurationInterface)
}
JR.defineMethod(User.jclass, "jm_getUserConfigurationInterface_0", User.jvm_getUserConfigurationInterface_0)

User.jvm_setUserConfigurationInterface_1 <- function(this, userConfigurationInterface) {
        this$userConfigurationInterface <- userConfigurationInterface
}
JR.defineMethod(User.jclass, "jm_setUserConfigurationInterface_1", User.jvm_setUserConfigurationInterface_1)



