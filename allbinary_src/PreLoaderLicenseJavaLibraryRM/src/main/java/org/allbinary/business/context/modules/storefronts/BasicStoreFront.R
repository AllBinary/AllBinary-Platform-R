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
# package org.allbinary.business.context.modules.storefronts

BasicStoreFront.jclass <- JR.newClass("BasicStoreFront", function() JObject.jclass, function() list(BasicStoreFrontInterface.jclass),
    list(name = NULL, userName = NULL, basketName = NULL, homeHostName = NULL, homeHostNamePath = NULL, hostName = NULL, hostNamePath = NULL, testHomeHostName = NULL, testHomeHostNamePath = NULL, testHostName = NULL, testHostNamePath = NULL, imagePath = NULL, staticPath = NULL, categoryPath = NULL, inventoryControl = NULL, subStores = NULL, tagLocation = NULL, packageLocation = NULL, ftp = NULL, ftpPath = NULL, ftpUserName = NULL, ftpPassword = NULL, testFtp = NULL, testFtpPath = NULL, testFtpUserName = NULL, testFtpPassword = NULL, timeCreated = NULL, lastModified = NULL), FALSE)
BasicStoreFront.jclinitDone <- FALSE
BasicStoreFront.jclinit <- function() {
    if (!BasicStoreFront.jclinitDone) {
        BasicStoreFront.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicStoreFront.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicStoreFront.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicStoreFront.jfields(this)
    invisible(this)
}
BasicStoreFront.jnew_0 <- function() { this <- JR.newObject(BasicStoreFront.jclass); BasicStoreFront.jinit_0(this); this }

BasicStoreFront.jinit_1 <- function(this, storeHashMap) {
    JObject.jinit_0(this)
    BasicStoreFront.jfields(this)
        storeFrontData <- StoreFrontData.jm_getInstance_0()
        this$name <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "NAME"))
        this$userName <- JR.send(storeHashMap, "jm_get_1", UserData.jstatic_USERNAME())
        this$basketName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "NAME"))
        this$homeHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOMEHOSTNAME"))
        this$homeHostNamePath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOMEHOSTNAMEPATH"))
        this$hostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOSTNAME"))
        this$hostNamePath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "HOSTNAMEPATH"))
        this$testHomeHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOMEHOSTNAME"))
        this$testHomeHostNamePath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOMEHOSTNAMEPATH"))
        this$testHostName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOSTNAME"))
        this$testHostNamePath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTHOSTNAMEPATH"))
        this$imagePath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "IMAGEPATH"))
        this$staticPath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "STATICPATH"))
        this$categoryPath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "CATEGORYPATH"))
        this$inventoryControl <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "INVENTORYCONTROL"))
        this$subStores <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "SUBSTORES"))
        this$tagLocation <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TAGLOCATION"))
        this$packageLocation <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "PACKAGELOCATION"))
        this$ftp <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTP"))
        this$ftpPath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTPPATH"))
        this$ftpUserName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTPUSERNAME"))
        this$ftpPassword <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "FTPPASSWORD"))
        this$testFtp <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTP"))
        this$testFtpPath <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTPPATH"))
        this$testFtpUserName <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTPUSERNAME"))
        this$testFtpPassword <- JR.send(storeHashMap, "jm_get_1", JR.get(storeFrontData, "TESTFTPPASSWORD"))
        this$timeCreated <- JR.send(storeHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        this$lastModified <- JR.send(storeHashMap, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
    invisible(this)
}
BasicStoreFront.jnew_1 <- function(jp1) { this <- JR.newObject(BasicStoreFront.jclass); BasicStoreFront.jinit_1(this, jp1); this }

BasicStoreFront.jvm_getTestHtmlPath_0 <- function(this) {
        return(JR.i32(URLGLOBALS.jm_getTestHtmlPath_0() + JR.send(this, "jm_getCurrentHostNamePath_0")))
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestHtmlPath_0", BasicStoreFront.jvm_getTestHtmlPath_0)

BasicStoreFront.jvm_getCurrentHostName_0 <- function(this) {
        location <- NULL
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHostName_0")
        } else {
            location <- JR.send(this, "jm_getHostName_0")
        }
        return(location)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getCurrentHostName_0", BasicStoreFront.jvm_getCurrentHostName_0)

BasicStoreFront.jvm_getCurrentHostNamePath_0 <- function(this) {
        location <- NULL
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHostNamePath_0")
        } else {
            location <- JR.send(this, "jm_getHostNamePath_0")
        }
        return(location)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getCurrentHostNamePath_0", BasicStoreFront.jvm_getCurrentHostNamePath_0)

BasicStoreFront.jvm_getCurrentHomeHostName_0 <- function(this) {
        location <- NULL
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHomeHostName_0")
        } else {
            location <- JR.send(this, "jm_getHomeHostName_0")
        }
        return(location)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getCurrentHomeHostName_0", BasicStoreFront.jvm_getCurrentHomeHostName_0)

BasicStoreFront.jvm_getCurrentHomeHostNamePath_0 <- function(this) {
        location <- NULL
        if (URLGLOBALS.jm_isTestingMode_0()) {
            location <- JR.send(this, "jm_getTestHomeHostNamePath_0")
        } else {
            location <- JR.send(this, "jm_getHomeHostNamePath_0")
        }
        return(location)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getCurrentHomeHostNamePath_0", BasicStoreFront.jvm_getCurrentHomeHostNamePath_0)

BasicStoreFront.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getName_0", BasicStoreFront.jvm_getName_0)

BasicStoreFront.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getUserName_0", BasicStoreFront.jvm_getUserName_0)

BasicStoreFront.jvm_getBasketName_0 <- function(this) {
        return(this$basketName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getBasketName_0", BasicStoreFront.jvm_getBasketName_0)

BasicStoreFront.jvm_getHomeHostName_0 <- function(this) {
        return(this$homeHostName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getHomeHostName_0", BasicStoreFront.jvm_getHomeHostName_0)

BasicStoreFront.jvm_getHomeHostNamePath_0 <- function(this) {
        return(this$homeHostNamePath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getHomeHostNamePath_0", BasicStoreFront.jvm_getHomeHostNamePath_0)

BasicStoreFront.jvm_getHostName_0 <- function(this) {
        return(this$hostName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getHostName_0", BasicStoreFront.jvm_getHostName_0)

BasicStoreFront.jvm_getHostNamePath_0 <- function(this) {
        return(this$hostNamePath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getHostNamePath_0", BasicStoreFront.jvm_getHostNamePath_0)

BasicStoreFront.jvm_getTestHomeHostName_0 <- function(this) {
        return(this$testHomeHostName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestHomeHostName_0", BasicStoreFront.jvm_getTestHomeHostName_0)

BasicStoreFront.jvm_getTestHomeHostNamePath_0 <- function(this) {
        return(this$testHomeHostNamePath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestHomeHostNamePath_0", BasicStoreFront.jvm_getTestHomeHostNamePath_0)

BasicStoreFront.jvm_getTestHostName_0 <- function(this) {
        return(this$testHostName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestHostName_0", BasicStoreFront.jvm_getTestHostName_0)

BasicStoreFront.jvm_getTestHostNamePath_0 <- function(this) {
        return(this$testHostNamePath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestHostNamePath_0", BasicStoreFront.jvm_getTestHostNamePath_0)

BasicStoreFront.jvm_getStaticPath_0 <- function(this) {
        return(this$staticPath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getStaticPath_0", BasicStoreFront.jvm_getStaticPath_0)

BasicStoreFront.jvm_getCategoryPath_0 <- function(this) {
        return(this$categoryPath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getCategoryPath_0", BasicStoreFront.jvm_getCategoryPath_0)

BasicStoreFront.jvm_getInventoryControl_0 <- function(this) {
        return(this$inventoryControl)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getInventoryControl_0", BasicStoreFront.jvm_getInventoryControl_0)

BasicStoreFront.jvm_getSubStores_0 <- function(this) {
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
JR.defineMethod(BasicStoreFront.jclass, "jm_getSubStores_0", BasicStoreFront.jvm_getSubStores_0)

BasicStoreFront.jvm_getTagLocation_0 <- function(this) {
        return(this$tagLocation)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTagLocation_0", BasicStoreFront.jvm_getTagLocation_0)

BasicStoreFront.jvm_getPackageLocation_0 <- function(this) {
        return(this$packageLocation)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getPackageLocation_0", BasicStoreFront.jvm_getPackageLocation_0)

BasicStoreFront.jvm_getFtp_0 <- function(this) {
        return(this$ftp)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getFtp_0", BasicStoreFront.jvm_getFtp_0)

BasicStoreFront.jvm_getFtpUserName_0 <- function(this) {
        return(this$ftpUserName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getFtpUserName_0", BasicStoreFront.jvm_getFtpUserName_0)

BasicStoreFront.jvm_getFtpPassword_0 <- function(this) {
        return(this$ftpPassword)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getFtpPassword_0", BasicStoreFront.jvm_getFtpPassword_0)

BasicStoreFront.jvm_getTestFtp_0 <- function(this) {
        return(this$testFtp)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestFtp_0", BasicStoreFront.jvm_getTestFtp_0)

BasicStoreFront.jvm_getTestFtpUserName_0 <- function(this) {
        return(this$testFtpUserName)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestFtpUserName_0", BasicStoreFront.jvm_getTestFtpUserName_0)

BasicStoreFront.jvm_getTestFtpPassword_0 <- function(this) {
        return(this$testFtpPassword)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestFtpPassword_0", BasicStoreFront.jvm_getTestFtpPassword_0)

BasicStoreFront.jvm_getFtpPath_0 <- function(this) {
        return(this$ftpPath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getFtpPath_0", BasicStoreFront.jvm_getFtpPath_0)

BasicStoreFront.jvm_getTestFtpPath_0 <- function(this) {
        return(this$testFtpPath)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTestFtpPath_0", BasicStoreFront.jvm_getTestFtpPath_0)

BasicStoreFront.jvm_getTimeCreated_0 <- function(this) {
        return(this$timeCreated)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getTimeCreated_0", BasicStoreFront.jvm_getTimeCreated_0)

BasicStoreFront.jvm_getLastModified_0 <- function(this) {
        return(this$lastModified)
}
JR.defineMethod(BasicStoreFront.jclass, "jm_getLastModified_0", BasicStoreFront.jvm_getLastModified_0)



