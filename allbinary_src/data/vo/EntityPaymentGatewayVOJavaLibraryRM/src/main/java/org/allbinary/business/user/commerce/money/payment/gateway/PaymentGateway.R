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
# package org.allbinary.business.user.commerce.money.payment.gateway

PaymentGateway.jclass <- JR.newClass("PaymentGateway", function() JObject.jclass, function() list(PaymentGatewayInterface.jclass),
    list(storeName = NULL, name = NULL, enable = NULL, paymentMethod = NULL, mode = NULL, testProtocol = NULL, testServer = NULL, testPort = NULL, testPath = NULL, serverProtocol = NULL, server = NULL, serverPort = NULL, serverPath = NULL, timeout = NULL, userName = NULL, password = NULL, proxyProtocol = NULL, proxyServer = NULL, proxyPort = NULL, proxyPath = NULL, proxyUserName = NULL, proxyPassword = NULL, proxyTimeout = NULL, special1 = NULL, special2 = NULL, special3 = NULL, special4 = NULL, special5 = NULL, special6 = NULL, special7 = NULL, special8 = NULL, special9 = NULL, lastModified = NULL, timeEntered = NULL), FALSE)
PaymentGateway.jclinitDone <- FALSE
PaymentGateway.jclinit <- function() {
    if (!PaymentGateway.jclinitDone) {
        PaymentGateway.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGateway.jfields <- function(this) {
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentGateway.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    PaymentGateway.jfields(this)
        JR.send(this, "jm_getFormData_1", hashMap)
    invisible(this)
}
PaymentGateway.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGateway.jclass); PaymentGateway.jinit_1(this, jp1); this }

PaymentGateway.jvm_getFormData_1 <- function(this, hashMap) {
        stringUtil <- StringUtil.jm_getInstance_0()
        empty <- JR.get(stringUtil, "EMPTY_STRING")
        this$storeName <- JR.send(hashMap, "jm_get_1", JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
        this$name <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_NAME()))
        this$enable <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(JR.get(EntryData.jm_getInstance_0(), "ENABLE"))))
        this$paymentMethod <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(PaymentData.jstatic_METHOD())))
        this$mode <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_MODE())))
        this$testProtocol <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_TESTPROTOCOL())))
        this$testServer <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_TESTSERVER())))
        this$testPort <- JR.send(stringUtil, "jm_getNonNull_1", JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_TESTPORT())))
        this$testPath <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_TESTPATH()))
        if (is.null(this$testPath)) {
            this$testPath <- empty
        }
        this$serverProtocol <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SERVERPROTOCOL()))
        if (is.null(this$serverProtocol)) {
            this$serverProtocol <- empty
        }
        this$server <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SERVER()))
        if (is.null(this$server)) {
            this$server <- empty
        }
        this$serverPort <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SERVERPORT()))
        if (is.null(this$serverPort)) {
            this$serverPort <- empty
        }
        this$serverPath <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SERVERPATH()))
        if (is.null(this$serverPath)) {
            this$serverPath <- empty
        }
        this$userName <- JR.send(hashMap, "jm_get_1", JR.toString(UserData.jstatic_USERNAME()))
        if (is.null(this$userName)) {
            this$userName <- empty
        }
        this$password <- JR.send(hashMap, "jm_get_1", JR.toString(UserData.jstatic_PASSWORD()))
        if (is.null(this$password)) {
            this$password <- empty
        }
        this$timeout <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_TIMEOUT()))
        if (is.null(this$timeout)) {
            this$timeout <- empty
        }
        this$proxyProtocol <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYPROTOCOL()))
        if (is.null(this$proxyProtocol)) {
            this$proxyProtocol <- empty
        }
        this$proxyServer <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYSERVER()))
        if (is.null(this$proxyServer)) {
            this$proxyServer <- empty
        }
        this$proxyPort <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYPORT()))
        if (is.null(this$proxyPort)) {
            this$proxyPort <- empty
        }
        this$proxyPath <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYPATH()))
        if (is.null(this$proxyPath)) {
            this$proxyPath <- empty
        }
        this$proxyUserName <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYUSERNAME()))
        if (is.null(this$proxyUserName)) {
            this$proxyUserName <- empty
        }
        this$proxyPassword <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYPASSWORD()))
        if (is.null(this$proxyPassword)) {
            this$proxyPassword <- empty
        }
        this$proxyTimeout <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_PROXYTIMEOUT()))
        if (is.null(this$proxyTimeout)) {
            this$proxyTimeout <- empty
        }
        this$special1 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()))
        if (is.null(this$special1)) {
            this$special1 <- empty
        }
        this$special2 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()))
        if (is.null(this$special2)) {
            this$special2 <- empty
        }
        this$special3 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()))
        if (is.null(this$special3)) {
            this$special3 <- empty
        }
        this$special4 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()))
        if (is.null(this$special4)) {
            this$special4 <- empty
        }
        this$special5 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()))
        if (is.null(this$special5)) {
            this$special5 <- empty
        }
        this$special6 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()))
        if (is.null(this$special6)) {
            this$special6 <- empty
        }
        this$special7 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()))
        if (is.null(this$special7)) {
            this$special7 <- empty
        }
        this$special8 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()))
        if (is.null(this$special8)) {
            this$special8 <- empty
        }
        this$special9 <- JR.send(hashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL9()))
        if (is.null(this$special9)) {
            this$special9 <- empty
        }
        this$lastModified <- JR.send(hashMap, "jm_get_1", JR.toString(JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")))
        if (is.null(this$lastModified)) {
            this$lastModified <- empty
        }
        this$timeEntered <- JR.send(hashMap, "jm_get_1", JR.toString(JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")))
        if (is.null(this$timeEntered)) {
            this$timeEntered <- empty
        }
}
JR.defineMethod(PaymentGateway.jclass, "jm_getFormData_1", PaymentGateway.jvm_getFormData_1)

PaymentGateway.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getStoreName_0", PaymentGateway.jvm_getStoreName_0)

PaymentGateway.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getName_0", PaymentGateway.jvm_getName_0)

PaymentGateway.jvm_getEnable_0 <- function(this) {
        return(this$enable)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getEnable_0", PaymentGateway.jvm_getEnable_0)

PaymentGateway.jvm_getPaymentMethod_0 <- function(this) {
        return(this$paymentMethod)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getPaymentMethod_0", PaymentGateway.jvm_getPaymentMethod_0)

PaymentGateway.jvm_getMode_0 <- function(this) {
        return(this$mode)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getMode_0", PaymentGateway.jvm_getMode_0)

PaymentGateway.jvm_getTestProtocol_0 <- function(this) {
        return(this$testProtocol)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTestProtocol_0", PaymentGateway.jvm_getTestProtocol_0)

PaymentGateway.jvm_getTestServer_0 <- function(this) {
        return(this$testServer)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTestServer_0", PaymentGateway.jvm_getTestServer_0)

PaymentGateway.jvm_getTestPort_0 <- function(this) {
        return(this$testPort)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTestPort_0", PaymentGateway.jvm_getTestPort_0)

PaymentGateway.jvm_getTestPath_0 <- function(this) {
        return(this$testPath)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTestPath_0", PaymentGateway.jvm_getTestPath_0)

PaymentGateway.jvm_getServerProtocol_0 <- function(this) {
        return(this$serverProtocol)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getServerProtocol_0", PaymentGateway.jvm_getServerProtocol_0)

PaymentGateway.jvm_getServer_0 <- function(this) {
        return(this$server)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getServer_0", PaymentGateway.jvm_getServer_0)

PaymentGateway.jvm_getServerPort_0 <- function(this) {
        return(this$serverPort)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getServerPort_0", PaymentGateway.jvm_getServerPort_0)

PaymentGateway.jvm_getServerPath_0 <- function(this) {
        return(this$serverPath)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getServerPath_0", PaymentGateway.jvm_getServerPath_0)

PaymentGateway.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getUserName_0", PaymentGateway.jvm_getUserName_0)

PaymentGateway.jvm_getPassword_0 <- function(this) {
        return(this$password)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getPassword_0", PaymentGateway.jvm_getPassword_0)

PaymentGateway.jvm_getProxyProtocol_0 <- function(this) {
        return(this$proxyProtocol)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyProtocol_0", PaymentGateway.jvm_getProxyProtocol_0)

PaymentGateway.jvm_getProxyServer_0 <- function(this) {
        return(this$proxyServer)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyServer_0", PaymentGateway.jvm_getProxyServer_0)

PaymentGateway.jvm_getProxyPath_0 <- function(this) {
        return(this$proxyPath)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyPath_0", PaymentGateway.jvm_getProxyPath_0)

PaymentGateway.jvm_getProxyPort_0 <- function(this) {
        return(this$proxyPort)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyPort_0", PaymentGateway.jvm_getProxyPort_0)

PaymentGateway.jvm_getProxyUserName_0 <- function(this) {
        return(this$proxyUserName)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyUserName_0", PaymentGateway.jvm_getProxyUserName_0)

PaymentGateway.jvm_getProxyPassword_0 <- function(this) {
        return(this$proxyPassword)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyPassword_0", PaymentGateway.jvm_getProxyPassword_0)

PaymentGateway.jvm_getTimeout_0 <- function(this) {
        return(this$timeout)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTimeout_0", PaymentGateway.jvm_getTimeout_0)

PaymentGateway.jvm_getProxyTimeout_0 <- function(this) {
        return(this$proxyTimeout)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getProxyTimeout_0", PaymentGateway.jvm_getProxyTimeout_0)

PaymentGateway.jvm_getSpecial1_0 <- function(this) {
        return(this$special1)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial1_0", PaymentGateway.jvm_getSpecial1_0)

PaymentGateway.jvm_getSpecial2_0 <- function(this) {
        return(this$special2)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial2_0", PaymentGateway.jvm_getSpecial2_0)

PaymentGateway.jvm_getSpecial3_0 <- function(this) {
        return(this$special3)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial3_0", PaymentGateway.jvm_getSpecial3_0)

PaymentGateway.jvm_getSpecial4_0 <- function(this) {
        return(this$special4)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial4_0", PaymentGateway.jvm_getSpecial4_0)

PaymentGateway.jvm_getSpecial5_0 <- function(this) {
        return(this$special5)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial5_0", PaymentGateway.jvm_getSpecial5_0)

PaymentGateway.jvm_getSpecial6_0 <- function(this) {
        return(this$special6)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial6_0", PaymentGateway.jvm_getSpecial6_0)

PaymentGateway.jvm_getSpecial7_0 <- function(this) {
        return(this$special7)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial7_0", PaymentGateway.jvm_getSpecial7_0)

PaymentGateway.jvm_getSpecial8_0 <- function(this) {
        return(this$special8)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial8_0", PaymentGateway.jvm_getSpecial8_0)

PaymentGateway.jvm_getSpecial9_0 <- function(this) {
        return(this$special9)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getSpecial9_0", PaymentGateway.jvm_getSpecial9_0)

PaymentGateway.jvm_getLastModified_0 <- function(this) {
        return(this$lastModified)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getLastModified_0", PaymentGateway.jvm_getLastModified_0)

PaymentGateway.jvm_getTimeEntered_0 <- function(this) {
        return(this$timeEntered)
}
JR.defineMethod(PaymentGateway.jclass, "jm_getTimeEntered_0", PaymentGateway.jvm_getTimeEntered_0)

PaymentGateway.jvm_setEnable_1 <- function(this, value) {
        this$enable <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setEnable_1", PaymentGateway.jvm_setEnable_1)

PaymentGateway.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setStoreName_1", PaymentGateway.jvm_setStoreName_1)

PaymentGateway.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setName_1", PaymentGateway.jvm_setName_1)

PaymentGateway.jvm_setPaymentMethod_1 <- function(this, value) {
        this$paymentMethod <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setPaymentMethod_1", PaymentGateway.jvm_setPaymentMethod_1)

PaymentGateway.jvm_setMode_1 <- function(this, value) {
        this$mode <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setMode_1", PaymentGateway.jvm_setMode_1)

PaymentGateway.jvm_setTestProtocol_1 <- function(this, value) {
        this$testProtocol <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTestProtocol_1", PaymentGateway.jvm_setTestProtocol_1)

PaymentGateway.jvm_setTestServer_1 <- function(this, value) {
        this$testServer <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTestServer_1", PaymentGateway.jvm_setTestServer_1)

PaymentGateway.jvm_setTestPort_1 <- function(this, value) {
        this$testPort <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTestPort_1", PaymentGateway.jvm_setTestPort_1)

PaymentGateway.jvm_setTestPath_1 <- function(this, value) {
        this$testPath <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTestPath_1", PaymentGateway.jvm_setTestPath_1)

PaymentGateway.jvm_setServerProtocol_1 <- function(this, value) {
        this$serverProtocol <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setServerProtocol_1", PaymentGateway.jvm_setServerProtocol_1)

PaymentGateway.jvm_setServer_1 <- function(this, value) {
        this$server <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setServer_1", PaymentGateway.jvm_setServer_1)

PaymentGateway.jvm_setServerPort_1 <- function(this, value) {
        this$serverPort <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setServerPort_1", PaymentGateway.jvm_setServerPort_1)

PaymentGateway.jvm_setServerPath_1 <- function(this, value) {
        this$serverPath <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setServerPath_1", PaymentGateway.jvm_setServerPath_1)

PaymentGateway.jvm_setTimeout_1 <- function(this, value) {
        this$timeout <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTimeout_1", PaymentGateway.jvm_setTimeout_1)

PaymentGateway.jvm_setUserName_1 <- function(this, value) {
        this$userName <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setUserName_1", PaymentGateway.jvm_setUserName_1)

PaymentGateway.jvm_setPassword_1 <- function(this, value) {
        this$password <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setPassword_1", PaymentGateway.jvm_setPassword_1)

PaymentGateway.jvm_setProxyProtocol_1 <- function(this, value) {
        this$proxyProtocol <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyProtocol_1", PaymentGateway.jvm_setProxyProtocol_1)

PaymentGateway.jvm_setProxyServer_1 <- function(this, value) {
        this$proxyServer <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyServer_1", PaymentGateway.jvm_setProxyServer_1)

PaymentGateway.jvm_setProxyPort_1 <- function(this, value) {
        this$proxyPort <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyPort_1", PaymentGateway.jvm_setProxyPort_1)

PaymentGateway.jvm_setProxyPath_1 <- function(this, value) {
        this$proxyPath <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyPath_1", PaymentGateway.jvm_setProxyPath_1)

PaymentGateway.jvm_setProxyUserName_1 <- function(this, value) {
        this$proxyUserName <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyUserName_1", PaymentGateway.jvm_setProxyUserName_1)

PaymentGateway.jvm_setProxyPassword_1 <- function(this, value) {
        this$proxyPassword <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyPassword_1", PaymentGateway.jvm_setProxyPassword_1)

PaymentGateway.jvm_setProxyTimeout_1 <- function(this, value) {
        this$proxyTimeout <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setProxyTimeout_1", PaymentGateway.jvm_setProxyTimeout_1)

PaymentGateway.jvm_setSpecial1_1 <- function(this, value) {
        this$special1 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial1_1", PaymentGateway.jvm_setSpecial1_1)

PaymentGateway.jvm_setSpecial2_1 <- function(this, value) {
        this$special2 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial2_1", PaymentGateway.jvm_setSpecial2_1)

PaymentGateway.jvm_setSpecial3_1 <- function(this, value) {
        this$special3 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial3_1", PaymentGateway.jvm_setSpecial3_1)

PaymentGateway.jvm_setSpecial4_1 <- function(this, value) {
        this$special4 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial4_1", PaymentGateway.jvm_setSpecial4_1)

PaymentGateway.jvm_setSpecial5_1 <- function(this, value) {
        this$special5 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial5_1", PaymentGateway.jvm_setSpecial5_1)

PaymentGateway.jvm_setSpecial6_1 <- function(this, value) {
        this$special6 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial6_1", PaymentGateway.jvm_setSpecial6_1)

PaymentGateway.jvm_setSpecial7_1 <- function(this, value) {
        this$special7 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial7_1", PaymentGateway.jvm_setSpecial7_1)

PaymentGateway.jvm_setSpecial8_1 <- function(this, value) {
        this$special8 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial8_1", PaymentGateway.jvm_setSpecial8_1)

PaymentGateway.jvm_setSpecial9_1 <- function(this, value) {
        this$special9 <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setSpecial9_1", PaymentGateway.jvm_setSpecial9_1)

PaymentGateway.jvm_setLastModified_1 <- function(this, value) {
        this$lastModified <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setLastModified_1", PaymentGateway.jvm_setLastModified_1)

PaymentGateway.jvm_setTimeEntered_1 <- function(this, value) {
        this$timeEntered <- value
}
JR.defineMethod(PaymentGateway.jclass, "jm_setTimeEntered_1", PaymentGateway.jvm_setTimeEntered_1)

PaymentGateway.jvm_toHashMap_0 <- function(this) {
        return(JR.send(this, "jm_toHashMap_1", TRUE))
}
JR.defineMethod(PaymentGateway.jclass, "jm_toHashMap_0", PaymentGateway.jvm_toHashMap_0)

PaymentGateway.jvm_toHashMap_1 <- function(this, isEncrypted) {
        paymentGatewayHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENABLE"), this$enable)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), this$storeName)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_NAME()), JR.send(this, "jm_getName_0"))
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentData.jstatic_METHOD()), this$paymentMethod)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_MODE()), this$mode)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_TESTPROTOCOL()), this$testProtocol)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_TESTSERVER()), this$testServer)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_TESTPORT()), this$testPort)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_TESTPATH()), this$testPath)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SERVERPROTOCOL()), this$serverProtocol)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SERVER()), this$server)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SERVERPORT()), this$serverPort)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SERVERPATH()), this$serverPath)
        if (isEncrypted) {
            superCrypt <- SuperCrypt.jnew_1(PaymentGatewayData.jstatic_CRYPTNUM())
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_USERNAME()), JR.send(superCrypt, "jm_encrypt_1", this$userName))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_PASSWORD()), JR.send(superCrypt, "jm_encrypt_1", this$password))
        } else {
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_USERNAME()), this$userName)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_PASSWORD()), this$password)
        }
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_TIMEOUT()), this$timeout)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYPROTOCOL()), this$proxyProtocol)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYSERVER()), this$proxyServer)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYPORT()), this$proxyPort)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYPATH()), this$proxyPath)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYUSERNAME()), this$proxyUserName)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYPASSWORD()), this$proxyPassword)
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PROXYTIMEOUT()), this$proxyTimeout)
        if (isEncrypted) {
            superCrypt <- SuperCrypt.jnew_1(PaymentGatewayData.jstatic_CRYPTNUM())
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()), JR.send(superCrypt, "jm_encrypt_1", this$special1))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()), JR.send(superCrypt, "jm_encrypt_1", this$special2))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()), JR.send(superCrypt, "jm_encrypt_1", this$special3))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()), JR.send(superCrypt, "jm_encrypt_1", this$special4))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()), JR.send(superCrypt, "jm_encrypt_1", this$special5))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()), JR.send(superCrypt, "jm_encrypt_1", this$special6))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()), JR.send(superCrypt, "jm_encrypt_1", this$special7))
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()), JR.send(superCrypt, "jm_encrypt_1", this$special8))
        } else {
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()), this$special1)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()), this$special2)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()), this$special3)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()), this$special4)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()), this$special5)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()), this$special6)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()), this$special7)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()), this$special8)
            JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL9()), this$special9)
        }
        JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), this$lastModified)
        return(paymentGatewayHashMap)
}
JR.defineMethod(PaymentGateway.jclass, "jm_toHashMap_1", PaymentGateway.jvm_toHashMap_1)

PaymentGateway.jvm_toVector_0 <- function(this) {
        return(JR.send(this, "jm_toVector_1", TRUE))
}
JR.defineMethod(PaymentGateway.jclass, "jm_toVector_0", PaymentGateway.jvm_toVector_0)

PaymentGateway.jvm_toVector_1 <- function(this, isEncrypted) {
        updateVector <- BasicArrayListD.jnew_0()
        JR.send(updateVector, "jm_add_1", this$enable)
        JR.send(updateVector, "jm_add_1", this$storeName)
        JR.send(updateVector, "jm_add_1", JR.send(this, "jm_getName_0"))
        JR.send(updateVector, "jm_add_1", this$paymentMethod)
        JR.send(updateVector, "jm_add_1", this$mode)
        JR.send(updateVector, "jm_add_1", this$testProtocol)
        JR.send(updateVector, "jm_add_1", this$testServer)
        JR.send(updateVector, "jm_add_1", this$testPort)
        JR.send(updateVector, "jm_add_1", this$testPath)
        JR.send(updateVector, "jm_add_1", this$serverProtocol)
        JR.send(updateVector, "jm_add_1", this$server)
        JR.send(updateVector, "jm_add_1", this$serverPort)
        JR.send(updateVector, "jm_add_1", this$serverPath)
        if (isEncrypted) {
            superCrypt <- SuperCrypt.jnew_1(PaymentGatewayData.jstatic_CRYPTNUM())
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$userName))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$password))
        } else {
            JR.send(updateVector, "jm_add_1", this$userName)
            JR.send(updateVector, "jm_add_1", this$password)
        }
        JR.send(updateVector, "jm_add_1", this$timeout)
        JR.send(updateVector, "jm_add_1", this$proxyProtocol)
        JR.send(updateVector, "jm_add_1", this$proxyServer)
        JR.send(updateVector, "jm_add_1", this$proxyPort)
        JR.send(updateVector, "jm_add_1", this$proxyPath)
        JR.send(updateVector, "jm_add_1", this$proxyUserName)
        JR.send(updateVector, "jm_add_1", this$proxyPassword)
        JR.send(updateVector, "jm_add_1", this$proxyTimeout)
        if (isEncrypted) {
            superCrypt <- SuperCrypt.jnew_1(PaymentGatewayData.jstatic_CRYPTNUM())
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special1))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special2))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special3))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special4))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special5))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special6))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special7))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special8))
            JR.send(updateVector, "jm_add_1", JR.send(superCrypt, "jm_encrypt_1", this$special9))
        } else {
            JR.send(updateVector, "jm_add_1", this$special1)
            JR.send(updateVector, "jm_add_1", this$special2)
            JR.send(updateVector, "jm_add_1", this$special3)
            JR.send(updateVector, "jm_add_1", this$special4)
            JR.send(updateVector, "jm_add_1", this$special5)
            JR.send(updateVector, "jm_add_1", this$special6)
            JR.send(updateVector, "jm_add_1", this$special7)
            JR.send(updateVector, "jm_add_1", this$special8)
            JR.send(updateVector, "jm_add_1", this$special9)
        }
        return(updateVector)
}
JR.defineMethod(PaymentGateway.jclass, "jm_toVector_1", PaymentGateway.jvm_toVector_1)

PaymentGateway.jvm_getKey_0 <- function(this) {
        return(PaymentGatewayPrimaryKey.jnew_2(JR.send(this, "jm_getStoreName_0"), JR.send(this, "jm_getName_0")))
}
JR.defineMethod(PaymentGateway.jclass, "jm_getKey_0", PaymentGateway.jvm_getKey_0)



