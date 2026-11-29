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
# package org.allbinary.business.context.modules.storefront

StoreFront.jclass <- JR.newClass("StoreFront", function() JObject.jclass, function() list(StoreFrontInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, directory = NULL, stringUtil = NULL, abPathUtil = NULL, name = NULL, basketName = NULL, homeHostName = NULL, homeHostNamePath = NULL, hostName = NULL, hostNamePath = NULL, testHomeHostName = NULL, testHomeHostNamePath = NULL, testHostName = NULL, testHostNamePath = NULL, imagePath = NULL, staticPath = NULL, categoryPath = NULL, inventoryControl = NULL, contextConfigurationInterface = NULL, subStores = NULL, tagLocation = NULL, packageLocation = NULL, ftp = NULL, ftpPath = NULL, ftpUserName = NULL, ftpPassword = NULL, testFtp = NULL, testFtpPath = NULL, testFtpUserName = NULL, testFtpPassword = NULL, timeCreated = NULL, lastModified = NULL, MINCHAR = 0, MINSTORENAMELENGTH = 0, MAXCHAR = 0, EMPTY_STRING = NULL, ONE_EMPTY_STRING_ARRAY = NULL), FALSE)
StoreFront.jcell_RESOURCES <- NULL
StoreFront.jclinitDone <- FALSE
StoreFront.jclinit <- function() {
    if (!StoreFront.jclinitDone) {
        StoreFront.jclinitDone <<- TRUE
        StoreFront.jcell_RESOURCES <<- JR.concat(" Resources", JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")))
    }
    invisible(NULL)
}
StoreFront.jstatic_RESOURCES <- function() { StoreFront.jclinit(); StoreFront.jcell_RESOURCES }
StoreFront.jsetstatic_RESOURCES <- function(jvalue) { StoreFront.jclinit(); StoreFront.jcell_RESOURCES <<- jvalue; invisible(jvalue) }

StoreFront.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$directory <- Directory.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$abPathUtil <- AbPathUtil.jm_getInstance_0()
    this$name <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$basketName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$homeHostName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$homeHostNamePath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$hostName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$hostNamePath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$testHomeHostName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$testHomeHostNamePath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$testHostName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$testHostNamePath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$imagePath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$staticPath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$categoryPath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$inventoryControl <- JR.get(this$stringUtil, "EMPTY_STRING")
    invisible(NULL)
    this$subStores <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$tagLocation <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$packageLocation <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$ftp <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$ftpPath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$ftpUserName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$ftpPassword <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$testFtp <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$testFtpPath <- JR.get(this$abPathUtil, "NO_ABPATH")
    this$testFtpUserName <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$testFtpPassword <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$timeCreated <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$lastModified <- JR.get(this$stringUtil, "EMPTY_STRING")
    this$MINCHAR <- 0
    this$MINSTORENAMELENGTH <- 1
    this$MAXCHAR <- 255
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$ONE_EMPTY_STRING_ARRAY <- JR.get(StringUtil.jm_getInstance_0(), "ONE_EMPTY_STRING_ARRAY")
    invisible(NULL)
}

StoreFront.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFront.jfields(this)
        this$contextConfigurationInterface <- ContextConfiguration.jnew_0()
    invisible(this)
}
StoreFront.jnew_0 <- function() { this <- JR.newObject(StoreFront.jclass); StoreFront.jinit_0(this); this }

StoreFront.jinit_1 <- function(this, jp1) {
    invisible(this)
}
StoreFront.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFront.jclass); StoreFront.jinit_1(this, jp1); this }

StoreFront.jvm_isColumn_1 <- function(this, columnName) {
        if (JR.compareTo(columnName, JR.get(StoreFrontData.jm_getInstance_0(), "NAME")) == 0 || JR.compareTo(columnName, UserData.jstatic_MAINEMAIL()) == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(StoreFront.jclass, "jm_isColumn_1", StoreFront.jvm_isColumn_1)

StoreFront.jvm_createPath_2 <- function(this, key, hashMap) {
        return(AbPath.jnew_2(JR.send(this, "jm_create_3", this$EMPTY_STRING, key, hashMap), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(StoreFront.jclass, "jm_createPath_2", StoreFront.jvm_createPath_2)

StoreFront.jvm_createPath_3 <- function(this, append, key, hashMap) {
        return(AbPath.jnew_2(JR.send(this, "jm_create_3", append, key, hashMap), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(StoreFront.jclass, "jm_createPath_3", StoreFront.jvm_createPath_3)

StoreFront.jvm_get_2 <- function(this, key, hashMap) {
        return(JR.send(this, "jm_create_3", this$EMPTY_STRING, key, hashMap))
}
JR.defineMethod(StoreFront.jclass, "jm_get_2", StoreFront.jvm_get_2)

StoreFront.jvm_create_3 <- function(this, append, key, hashMap) {
        path <- JR.send(hashMap, "jm_get_1", key)
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", path)) {
            return(this$EMPTY_STRING)
        } else {
            if (JR.send(this, "jm_isColumn_1", path)) {
                return(JR.concat(JR.str(JR.send(hashMap, "jm_get_1", path)), JR.str(append)))
            } else {
                return(path)
            }
        }
}
JR.defineMethod(StoreFront.jclass, "jm_create_3", StoreFront.jvm_create_3)

StoreFront.jvm_getFormData_1 <- function(this, storeHashMap) {
        storeFrontData <- StoreFrontData.jm_getInstance_0()
        this$name <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "NAME"))
        this$basketName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "NAME"))
        this$homeHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOMEHOSTNAME"))
        this$homeHostNamePath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "HOMEHOSTNAMEPATH"), storeHashMap)
        this$hostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOSTNAME"))
        this$hostNamePath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "HOSTNAMEPATH"), storeHashMap)
        this$testHomeHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOMEHOSTNAME"))
        this$testHomeHostNamePath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "TESTHOMEHOSTNAMEPATH"), storeHashMap)
        this$testHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOSTNAME"))
        this$testHostNamePath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "TESTHOSTNAMEPATH"), storeHashMap)
        this$imagePath <- JR.send(this, "jm_createPath_3", StoreFront.jstatic_RESOURCES(), JR.get(storeFrontData, "IMAGEPATH"), storeHashMap)
        this$staticPath <- JR.send(this, "jm_createPath_3", JR.concat(" Products", JR.str(JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))), JR.get(storeFrontData, "STATICPATH"), storeHashMap)
        this$categoryPath <- JR.send(this, "jm_createPath_3", StoreFront.jstatic_RESOURCES(), JR.get(storeFrontData, "CATEGORYPATH"), storeHashMap)
        this$inventoryControl <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "INVENTORYCONTROL"))
        this$subStores <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "SUBSTORES"))
        this$tagLocation <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TAGLOCATION"))
        this$packageLocation <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "PACKAGELOCATION"))
        this$ftp <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTP"))
        this$ftpPath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "FTPPATH"), storeHashMap)
        this$ftpUserName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTPUSERNAME"))
        this$ftpPassword <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTPPASSWORD"))
        this$testFtp <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTP"))
        this$testFtpPath <- JR.send(this, "jm_createPath_2", JR.get(storeFrontData, "TESTFTPPATH"), storeHashMap)
        this$testFtpUserName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTPUSERNAME"))
        this$testFtpPassword <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTPPASSWORD"))
        this$timeCreated <- JR.send(storeHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        this$lastModified <- JR.send(storeHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
}
JR.defineMethod(StoreFront.jclass, "jm_getFormData_1", StoreFront.jvm_getFormData_1)

StoreFront.jvm_isNameValid_0 <- function(this) {
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isValidRequired_3", this$name, this$MINSTORENAMELENGTH, this$MAXCHAR)) {
            return(FALSE)
        } else {
            isEscapedCharactersContained <- FALSE
            storeNameEscaped <- StringEscapeUtils.jm_escapeHtml3_1(this$name)
            if (JR.compareTo(this$name, storeNameEscaped) != 0) {
                isEscapedCharactersContained <- TRUE
            }
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            isSpacesContained <- FALSE
            if (JR.send(stringValidationUtil, "jm_containsSpaces_1", this$name)) {
                isSpacesContained <- TRUE
            }
            if (isSpacesContained || isEscapedCharactersContained) {
                hashMap <- SpecialCharacterUtil.jm_getHashMap_0()
                JR.send(hashMap, "jm_put_2", JR.arrayOf(list(), JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), this$ONE_EMPTY_STRING_ARRAY)
                this$name <- JR.send(Replace.jnew_1(hashMap), "jm_all_1", this$name)
            }
        }
        return(TRUE)
}
JR.defineMethod(StoreFront.jclass, "jm_isNameValid_0", StoreFront.jvm_isNameValid_0)

StoreFront.jvm_isValid_0 <- function(this) {
        valid <- TRUE
        valid <- JR.send(this, "jm_isNameValid_0")
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$basketName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$homeHostName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$homeHostNamePath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$hostName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$hostNamePath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testHomeHostName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testHomeHostNamePath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testHostName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testHostNamePath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$imagePath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$staticPath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$categoryPath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryControl, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$subStores, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$tagLocation, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$packageLocation, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftp, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$ftpPath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftpUserName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftpPassword, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtp, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testFtpPath), this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtpUserName, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtpPassword, this$MINCHAR, this$MAXCHAR)) {
            valid <- FALSE
        }
        if (JR.send(valid, "jm_booleanValue_0") == TRUE) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(StoreFront.jclass, "jm_isValid_0", StoreFront.jvm_isValid_0)

StoreFront.jvm_nameValidationInfo_0 <- function(this) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$name, this$MINCHAR, this$MAXCHAR)) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Name is invalid. Must be < ")
            JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
            JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            return(JR.toString(stringBuffer))
        }
        return(this$EMPTY_STRING)
}
JR.defineMethod(StoreFront.jclass, "jm_nameValidationInfo_0", StoreFront.jvm_nameValidationInfo_0)

StoreFront.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_nameValidationInfo_0"))
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$basketName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", "Basket name is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$homeHostName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", "Home host name is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$homeHostNamePath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", "Home host name path is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$hostName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", "Host name is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$hostNamePath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", "Host name path is invalid. Must be < ")
                JR.send(stringBuffer, "jm_appendint_1", this$MAXCHAR)
                JR.send(stringBuffer, "jm_append_1", " and > 0 characters.<br>")
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testHomeHostName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test home host name is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testHomeHostNamePath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test home host name path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testHostName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test host name is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testHostNamePath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test host name path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$imagePath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Image path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$staticPath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Static path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", JR.toString(this$categoryPath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Category path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$inventoryControl, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Inventory control is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$subStores, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Sub stores is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$tagLocation, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Tag location is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidRequired_3", this$packageLocation, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Package location is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftp, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Ftp is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$ftpPath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Ftp path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftpUserName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Ftp username is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$ftpPassword, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Ftp password is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtp, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test ftp is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", JR.toString(this$testFtpPath), this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test ftp Path is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtpUserName, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test ftp username is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
            }
            if (!JR.send(stringValidationUtil, "jm_isValidNotRequired_3", this$testFtpPassword, this$MINCHAR, this$MAXCHAR)) {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("Test ftp password is invalid. Must be < ", JR.str(this$MAXCHAR))), " and > 0 characters.<br>"))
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
JR.defineMethod(StoreFront.jclass, "jm_validationInfo_0", StoreFront.jvm_validationInfo_0)

StoreFront.jvm_getTestHtmlPath_0 <- function(this) {
        return(JR.i32(URLGLOBALS.jm_getTestHtmlPath_0() + JR.send(this, "jm_getCurrentHostNamePath_0")))
}
JR.defineMethod(StoreFront.jclass, "jm_getTestHtmlPath_0", StoreFront.jvm_getTestHtmlPath_0)

StoreFront.jvm_getCurrentHostName_0 <- function(this) {
        location <- this$EMPTY_STRING
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHostName_0")
        } else {
            location <- JR.send(this, "jm_getHostName_0")
        }
        return(location)
}
JR.defineMethod(StoreFront.jclass, "jm_getCurrentHostName_0", StoreFront.jvm_getCurrentHostName_0)

StoreFront.jvm_getCurrentHostNamePath_0 <- function(this) {
        location <- this$EMPTY_STRING
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHostNamePath_0")
        } else {
            location <- JR.send(this, "jm_getHostNamePath_0")
        }
        return(location)
}
JR.defineMethod(StoreFront.jclass, "jm_getCurrentHostNamePath_0", StoreFront.jvm_getCurrentHostNamePath_0)

StoreFront.jvm_getCurrentHomeHostName_0 <- function(this) {
        location <- this$EMPTY_STRING
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHomeHostName_0")
        } else {
            location <- JR.send(this, "jm_getHomeHostName_0")
        }
        return(location)
}
JR.defineMethod(StoreFront.jclass, "jm_getCurrentHomeHostName_0", StoreFront.jvm_getCurrentHomeHostName_0)

StoreFront.jvm_getCurrentHomeHostNamePath_0 <- function(this) {
        location <- this$EMPTY_STRING
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHomeHostNamePath_0")
        } else {
            location <- JR.send(this, "jm_getHomeHostNamePath_0")
        }
        return(location)
}
JR.defineMethod(StoreFront.jclass, "jm_getCurrentHomeHostNamePath_0", StoreFront.jvm_getCurrentHomeHostNamePath_0)

StoreFront.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(StoreFront.jclass, "jm_getName_0", StoreFront.jvm_getName_0)

StoreFront.jvm_getBasketName_0 <- function(this) {
        return(this$basketName)
}
JR.defineMethod(StoreFront.jclass, "jm_getBasketName_0", StoreFront.jvm_getBasketName_0)

StoreFront.jvm_getHomeHostName_0 <- function(this) {
        return(this$homeHostName)
}
JR.defineMethod(StoreFront.jclass, "jm_getHomeHostName_0", StoreFront.jvm_getHomeHostName_0)

StoreFront.jvm_getHomeHostNamePath_0 <- function(this) {
        return(JR.toString(this$homeHostNamePath))
}
JR.defineMethod(StoreFront.jclass, "jm_getHomeHostNamePath_0", StoreFront.jvm_getHomeHostNamePath_0)

StoreFront.jvm_getHostName_0 <- function(this) {
        return(this$hostName)
}
JR.defineMethod(StoreFront.jclass, "jm_getHostName_0", StoreFront.jvm_getHostName_0)

StoreFront.jvm_getHostNamePath_0 <- function(this) {
        return(JR.toString(this$hostNamePath))
}
JR.defineMethod(StoreFront.jclass, "jm_getHostNamePath_0", StoreFront.jvm_getHostNamePath_0)

StoreFront.jvm_getTestHomeHostName_0 <- function(this) {
        return(this$testHomeHostName)
}
JR.defineMethod(StoreFront.jclass, "jm_getTestHomeHostName_0", StoreFront.jvm_getTestHomeHostName_0)

StoreFront.jvm_getTestHomeHostNamePath_0 <- function(this) {
        return(JR.toString(this$testHomeHostNamePath))
}
JR.defineMethod(StoreFront.jclass, "jm_getTestHomeHostNamePath_0", StoreFront.jvm_getTestHomeHostNamePath_0)

StoreFront.jvm_getTestHostName_0 <- function(this) {
        return(this$testHostName)
}
JR.defineMethod(StoreFront.jclass, "jm_getTestHostName_0", StoreFront.jvm_getTestHostName_0)

StoreFront.jvm_getTestHostNamePath_0 <- function(this) {
        return(JR.toString(this$testHostNamePath))
}
JR.defineMethod(StoreFront.jclass, "jm_getTestHostNamePath_0", StoreFront.jvm_getTestHostNamePath_0)

StoreFront.jvm_getStaticPath_0 <- function(this) {
        return(JR.toString(this$staticPath))
}
JR.defineMethod(StoreFront.jclass, "jm_getStaticPath_0", StoreFront.jvm_getStaticPath_0)

StoreFront.jvm_getCategoryPath_0 <- function(this) {
        return(JR.toString(this$categoryPath))
}
JR.defineMethod(StoreFront.jclass, "jm_getCategoryPath_0", StoreFront.jvm_getCategoryPath_0)

StoreFront.jvm_getInventoryControl_0 <- function(this) {
        return(this$inventoryControl)
}
JR.defineMethod(StoreFront.jclass, "jm_getInventoryControl_0", StoreFront.jvm_getInventoryControl_0)

StoreFront.jvm_getSubStores_0 <- function(this) {
        jcaught1 <- tryCatch({
            tokenizer <- Tokenizer.jnew_1(JR.get(CommonSeps.jm_getInstance_0(), "SEMICOLON"))
            subStoreVector <- JR.send(tokenizer, "jm_getTokensFromString_2", this$subStores, BasicArrayListD.jnew_0())
            return(subStoreVector)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFront.jclass, "jm_getSubStores_0", StoreFront.jvm_getSubStores_0)

StoreFront.jvm_getTagLocation_0 <- function(this) {
        return(this$tagLocation)
}
JR.defineMethod(StoreFront.jclass, "jm_getTagLocation_0", StoreFront.jvm_getTagLocation_0)

StoreFront.jvm_getPackageLocation_0 <- function(this) {
        return(this$packageLocation)
}
JR.defineMethod(StoreFront.jclass, "jm_getPackageLocation_0", StoreFront.jvm_getPackageLocation_0)

StoreFront.jvm_getFtp_0 <- function(this) {
        return(this$ftp)
}
JR.defineMethod(StoreFront.jclass, "jm_getFtp_0", StoreFront.jvm_getFtp_0)

StoreFront.jvm_getFtpUserName_0 <- function(this) {
        return(this$ftpUserName)
}
JR.defineMethod(StoreFront.jclass, "jm_getFtpUserName_0", StoreFront.jvm_getFtpUserName_0)

StoreFront.jvm_getFtpPassword_0 <- function(this) {
        return(this$ftpPassword)
}
JR.defineMethod(StoreFront.jclass, "jm_getFtpPassword_0", StoreFront.jvm_getFtpPassword_0)

StoreFront.jvm_getTestFtp_0 <- function(this) {
        return(this$testFtp)
}
JR.defineMethod(StoreFront.jclass, "jm_getTestFtp_0", StoreFront.jvm_getTestFtp_0)

StoreFront.jvm_getTestFtpUserName_0 <- function(this) {
        return(this$testFtpUserName)
}
JR.defineMethod(StoreFront.jclass, "jm_getTestFtpUserName_0", StoreFront.jvm_getTestFtpUserName_0)

StoreFront.jvm_getTestFtpPassword_0 <- function(this) {
        return(this$testFtpPassword)
}
JR.defineMethod(StoreFront.jclass, "jm_getTestFtpPassword_0", StoreFront.jvm_getTestFtpPassword_0)

StoreFront.jvm_getFtpPath_0 <- function(this) {
        return(JR.toString(this$ftpPath))
}
JR.defineMethod(StoreFront.jclass, "jm_getFtpPath_0", StoreFront.jvm_getFtpPath_0)

StoreFront.jvm_getTestFtpPath_0 <- function(this) {
        return(JR.toString(this$testFtpPath))
}
JR.defineMethod(StoreFront.jclass, "jm_getTestFtpPath_0", StoreFront.jvm_getTestFtpPath_0)

StoreFront.jvm_getTimeCreated_0 <- function(this) {
        return(this$timeCreated)
}
JR.defineMethod(StoreFront.jclass, "jm_getTimeCreated_0", StoreFront.jvm_getTimeCreated_0)

StoreFront.jvm_getLastModified_0 <- function(this) {
        return(this$lastModified)
}
JR.defineMethod(StoreFront.jclass, "jm_getLastModified_0", StoreFront.jvm_getLastModified_0)

StoreFront.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setName_1", StoreFront.jvm_setName_1)

StoreFront.jvm_setBasketName_1 <- function(this, value) {
        this$basketName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setBasketName_1", StoreFront.jvm_setBasketName_1)

StoreFront.jvm_setHomeHostName_1 <- function(this, value) {
        this$homeHostName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setHomeHostName_1", StoreFront.jvm_setHomeHostName_1)

StoreFront.jvm_setHomeHostNamePath_1 <- function(this, value) {
        this$homeHostNamePath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setHomeHostNamePath_1", StoreFront.jvm_setHomeHostNamePath_1)

StoreFront.jvm_setHostName_1 <- function(this, value) {
        this$hostName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setHostName_1", StoreFront.jvm_setHostName_1)

StoreFront.jvm_setHostNamePath_1 <- function(this, value) {
        this$hostNamePath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setHostNamePath_1", StoreFront.jvm_setHostNamePath_1)

StoreFront.jvm_setTestHomeHostName_1 <- function(this, value) {
        this$testHomeHostName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTestHomeHostName_1", StoreFront.jvm_setTestHomeHostName_1)

StoreFront.jvm_setTestHomeHostNamePath_1 <- function(this, value) {
        this$testHomeHostNamePath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setTestHomeHostNamePath_1", StoreFront.jvm_setTestHomeHostNamePath_1)

StoreFront.jvm_setTestHostName_1 <- function(this, value) {
        this$testHostName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTestHostName_1", StoreFront.jvm_setTestHostName_1)

StoreFront.jvm_setTestHostNamePath_1 <- function(this, value) {
        this$testHostNamePath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setTestHostNamePath_1", StoreFront.jvm_setTestHostNamePath_1)

StoreFront.jvm_setImagePath_1 <- function(this, value) {
        this$imagePath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setImagePath_1", StoreFront.jvm_setImagePath_1)

StoreFront.jvm_setStaticPath_1 <- function(this, value) {
        this$staticPath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setStaticPath_1", StoreFront.jvm_setStaticPath_1)

StoreFront.jvm_setCategoryPath_1 <- function(this, value) {
        this$categoryPath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setCategoryPath_1", StoreFront.jvm_setCategoryPath_1)

StoreFront.jvm_setSubStores_1 <- function(this, value) {
        this$subStores <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setSubStores_1", StoreFront.jvm_setSubStores_1)

StoreFront.jvm_setTagLocation_1 <- function(this, value) {
        this$tagLocation <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTagLocation_1", StoreFront.jvm_setTagLocation_1)

StoreFront.jvm_setPackageLocation_1 <- function(this, value) {
        this$packageLocation <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setPackageLocation_1", StoreFront.jvm_setPackageLocation_1)

StoreFront.jvm_setInventoryControl_1 <- function(this, value) {
        this$inventoryControl <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setInventoryControl_1", StoreFront.jvm_setInventoryControl_1)

StoreFront.jvm_getPackageLocation_1 <- function(this, value) {
        this$packageLocation <- value
}
JR.defineMethod(StoreFront.jclass, "jm_getPackageLocation_1", StoreFront.jvm_getPackageLocation_1)

StoreFront.jvm_setFtp_1 <- function(this, value) {
        this$ftp <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setFtp_1", StoreFront.jvm_setFtp_1)

StoreFront.jvm_setFtpUserName_1 <- function(this, value) {
        this$ftpUserName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setFtpUserName_1", StoreFront.jvm_setFtpUserName_1)

StoreFront.jvm_setFtpPassword_1 <- function(this, value) {
        this$ftpPassword <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setFtpPassword_1", StoreFront.jvm_setFtpPassword_1)

StoreFront.jvm_setTestFtp_1 <- function(this, value) {
        this$testFtp <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTestFtp_1", StoreFront.jvm_setTestFtp_1)

StoreFront.jvm_setTestFtpUserName_1 <- function(this, value) {
        this$testFtpUserName <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTestFtpUserName_1", StoreFront.jvm_setTestFtpUserName_1)

StoreFront.jvm_setTestFtpPassword_1 <- function(this, value) {
        this$testFtpPassword <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTestFtpPassword_1", StoreFront.jvm_setTestFtpPassword_1)

StoreFront.jvm_setTimeCreated_1 <- function(this, value) {
        this$timeCreated <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setTimeCreated_1", StoreFront.jvm_setTimeCreated_1)

StoreFront.jvm_setLastModified_1 <- function(this, value) {
        this$lastModified <- value
}
JR.defineMethod(StoreFront.jclass, "jm_setLastModified_1", StoreFront.jvm_setLastModified_1)

StoreFront.jvm_setFtpPath_1 <- function(this, value) {
        this$ftpPath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setFtpPath_1", StoreFront.jvm_setFtpPath_1)

StoreFront.jvm_setTestFtpPath_1 <- function(this, value) {
        this$testFtpPath <- AbPath.jnew_2(value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreFront.jclass, "jm_setTestFtpPath_1", StoreFront.jvm_setTestFtpPath_1)

StoreFront.jvm_createDirectories_0 <- function(this) {
        storeAbPath <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.send(this, "jm_getCurrentHomeHostNamePath_0"))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        if (!JR.send(this$directory, "jm_create_1", storeAbPath)) {
            return(FALSE)
        }
        if (!JR.send(this$directory, "jm_create_1", AbPath.jnew_2(JR.i32(storeAbPath + JR.send(this, "jm_getCategoryPath_0")), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))) {
            return(FALSE)
        }
        if (!JR.send(this$directory, "jm_create_1", AbPath.jnew_2(JR.i32(storeAbPath + JR.send(this, "jm_getStaticPath_0")), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StoreFront.jclass, "jm_createDirectories_0", StoreFront.jvm_createDirectories_0)

StoreFront.jvm_install_2 <- function(this, current, total) {
        jcaught1 <- tryCatch({
            if (!JR.send(this, "jm_createDirectories_0")) {
                JR.throw(Exception.jnew_1("Unable to create store directories"))
            }
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
            viewPath <- JR.toString(stringBuffer)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", viewPath)
            JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "INSTALLPATH"))
            fromDirectoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", viewPath)
            JR.send(stringBuffer, "jm_append_1", "special")
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            fromSpecialDirectoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            JR.send(stringBuffer, "jm_append_1", viewPath)
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            toDirectoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            if (current == 0) {
                if (!JR.send(this$directory, "jm_create_1", toDirectoryAbPath)) {
                    JR.throw(Exception.jnew_1(JR.concat("Unable to create store view directory: ", JR.str(JR.toString(toDirectoryAbPath)))))
                }
            }
            viewTotal <- JR.idiv((JR.imul(total, 85)), 100)
            installTotal <- JR.idiv((JR.imul(total, 93)), 100)
            if (current < viewTotal) {
                file <- AbFile.jm_createAbFileFromAbPath_1(fromSpecialDirectoryAbPath)
                if (JR.send(file, "jm_isDirectory_0")) {
                    halfViewTotal <- JR.idiv(viewTotal, 2)
                    if (current < halfViewTotal) {
                        JR.send(this, "jm_installViews_4", fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
                    } else if (current < viewTotal) {
                        JR.send(this, "jm_installViews_4", fromDirectoryAbPath, toDirectoryAbPath, JR.i32(current - halfViewTotal), JR.i32(viewTotal - halfViewTotal))
                    }
                } else {
                    JR.send(this, "jm_installViews_4", fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
                }
            } else if (current < installTotal) {
                JR.send(this, "jm_installResources_3", fromDirectoryAbPath, JR.i32(current - viewTotal), JR.i32(installTotal - viewTotal))
            } else {
                JR.send(this, "jm_installMedia_3", fromDirectoryAbPath, JR.i32(current - installTotal), JR.i32(total - installTotal))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "install()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFront.jclass, "jm_install_2", StoreFront.jvm_install_2)

StoreFront.jvm_installViews_4 <- function(this, fromDirectoryAbPath, toDirectoryAbPath, current, total) {
        JR.send(FileUtil.jm_getInstance_0(), "jm_copyDirectoryPortion_6", fromDirectoryAbPath, toDirectoryAbPath, TRUE, FALSE, current, total)
}
JR.defineMethod(StoreFront.jclass, "jm_installViews_4", StoreFront.jvm_installViews_4)

StoreFront.jvm_installResources_3 <- function(this, fromDirectoryAbPath, current, total) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.toString(fromDirectoryAbPath))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", "Resources")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        installCategoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getCurrentHomeHostNamePath_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getCategoryPath_0"))
        categoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(FileUtil.jm_getInstance_0(), "jm_copyDirectoryPortion_6", installCategoryAbPath, categoryAbPath, TRUE, FALSE, current, total)
}
JR.defineMethod(StoreFront.jclass, "jm_installResources_3", StoreFront.jvm_installResources_3)

StoreFront.jvm_installMedia_3 <- function(this, fromDirectoryAbPath, current, total) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.toString(fromDirectoryAbPath))
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "TEMPLATEPATH"))
        JR.send(stringBuffer, "jm_append_1", "images")
        JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
        viewStoreImagesDirectoryAbPath <- AbPath.jnew_2(JR.toString(stringBuffer), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        storeAbPath <- AbPath.jnew_2(JR.concat(JR.str(URLGLOBALS.jm_getWebappPath_0()), JR.str(JR.send(this, "jm_getCurrentHomeHostNamePath_0"))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(FileUtil.jm_getInstance_0(), "jm_copyDirectoryPortion_6", viewStoreImagesDirectoryAbPath, storeAbPath, TRUE, FALSE, current, total)
}
JR.defineMethod(StoreFront.jclass, "jm_installMedia_3", StoreFront.jvm_installMedia_3)

StoreFront.jvm_toVector_0 <- function(this) {
        dataVector <- BasicArrayListD.jnew_0()
        JR.send(dataVector, "jm_add_1", this$name)
        JR.send(dataVector, "jm_add_1", this$homeHostName)
        JR.send(dataVector, "jm_add_1", JR.toString(this$homeHostNamePath))
        JR.send(dataVector, "jm_add_1", this$hostName)
        JR.send(dataVector, "jm_add_1", JR.toString(this$hostNamePath))
        JR.send(dataVector, "jm_add_1", this$testHomeHostName)
        JR.send(dataVector, "jm_add_1", JR.toString(this$testHomeHostNamePath))
        JR.send(dataVector, "jm_add_1", this$testHostName)
        JR.send(dataVector, "jm_add_1", JR.toString(this$testHostNamePath))
        JR.send(dataVector, "jm_add_1", JR.toString(this$imagePath))
        JR.send(dataVector, "jm_add_1", JR.toString(this$staticPath))
        JR.send(dataVector, "jm_add_1", JR.toString(this$categoryPath))
        JR.send(dataVector, "jm_add_1", this$inventoryControl)
        contextConfigurationDomDocumentMapping <- ContextConfigurationDomDocumentMapping.jnew_1(JR.send(this, "jm_getContextConfigurationInterface_0"))
        JR.send(dataVector, "jm_add_1", JR.send(contextConfigurationDomDocumentMapping, "jm_toDomDocumentString_0"))
        JR.send(dataVector, "jm_add_1", this$subStores)
        JR.send(dataVector, "jm_add_1", this$tagLocation)
        JR.send(dataVector, "jm_add_1", this$packageLocation)
        JR.send(dataVector, "jm_add_1", this$ftp)
        JR.send(dataVector, "jm_add_1", JR.toString(this$ftpPath))
        JR.send(dataVector, "jm_add_1", this$ftpUserName)
        JR.send(dataVector, "jm_add_1", this$ftpPassword)
        JR.send(dataVector, "jm_add_1", this$testFtp)
        JR.send(dataVector, "jm_add_1", JR.toString(this$testFtpPath))
        JR.send(dataVector, "jm_add_1", this$testFtpUserName)
        JR.send(dataVector, "jm_add_1", this$testFtpPassword)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(dataVector, "jm_add_1", time)
        JR.send(dataVector, "jm_add_1", time)
        return(dataVector)
}
JR.defineMethod(StoreFront.jclass, "jm_toVector_0", StoreFront.jvm_toVector_0)

StoreFront.jvm_toHashMap_0 <- function(this) {
        storeFrontData <- StoreFrontData.jm_getInstance_0()
        dataHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "NAME"), this$name)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "HOMEHOSTNAME"), this$homeHostName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "HOMEHOSTNAMEPATH"), JR.toString(this$homeHostNamePath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "HOSTNAME"), this$hostName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "HOSTNAMEPATH"), JR.toString(this$hostNamePath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTHOMEHOSTNAME"), this$testHomeHostName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTHOMEHOSTNAMEPATH"), JR.toString(this$testHomeHostNamePath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTHOSTNAME"), this$testHostName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTHOSTNAMEPATH"), JR.toString(this$testHostNamePath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "IMAGEPATH"), JR.toString(this$imagePath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "STATICPATH"), JR.toString(this$staticPath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "CATEGORYPATH"), JR.toString(this$categoryPath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "INVENTORYCONTROL"), this$inventoryControl)
        contextConfigurationDomDocumentMapping <- ContextConfigurationDomDocumentMapping.jnew_1(JR.send(this, "jm_getContextConfigurationInterface_0"))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "CONFIGURATION"), JR.send(contextConfigurationDomDocumentMapping, "jm_toDomDocumentString_0"))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "SUBSTORES"), this$subStores)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TAGLOCATION"), this$tagLocation)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "PACKAGELOCATION"), this$packageLocation)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "FTP"), this$ftp)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "FTPPATH"), JR.toString(this$ftpPath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "FTPUSERNAME"), this$ftpUserName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "FTPPASSWORD"), this$ftpPassword)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTFTP"), this$testFtp)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTFTPPATH"), JR.toString(this$testFtpPath))
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTFTPUSERNAME"), this$testFtpUserName)
        JR.send(dataHashMap, "jm_put_2", JR.get(storeFrontData, "TESTFTPPASSWORD"), this$testFtpPassword)
        calendar <- Calendar.jm_getInstance_0()
        time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
        JR.send(dataHashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), time)
        return(dataHashMap)
}
JR.defineMethod(StoreFront.jclass, "jm_toHashMap_0", StoreFront.jvm_toHashMap_0)

StoreFront.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(StoreFront.jclass, "jm_getKey_0", StoreFront.jvm_getKey_0)

StoreFront.jvm_getContextConfigurationInterface_0 <- function(this) {
        return(this$contextConfigurationInterface)
}
JR.defineMethod(StoreFront.jclass, "jm_getContextConfigurationInterface_0", StoreFront.jvm_getContextConfigurationInterface_0)

StoreFront.jvm_setContextConfigurationInterface_1 <- function(this, contextConfigurationInterface) {
        this$contextConfigurationInterface <- contextConfigurationInterface
}
JR.defineMethod(StoreFront.jclass, "jm_setContextConfigurationInterface_1", StoreFront.jvm_setContextConfigurationInterface_1)



