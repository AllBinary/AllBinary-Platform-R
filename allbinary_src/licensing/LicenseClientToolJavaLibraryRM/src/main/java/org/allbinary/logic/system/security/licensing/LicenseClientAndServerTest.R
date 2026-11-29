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
# package org.allbinary.logic.system.security.licensing

LicenseClientAndServerTest.jclass <- JR.newClass("LicenseClientAndServerTest", function() JObject.jclass, function() list(),
    list(logUtil = NULL, vector = NULL), FALSE)
LicenseClientAndServerTest.jclinitDone <- FALSE
LicenseClientAndServerTest.jclinit <- function() {
    if (!LicenseClientAndServerTest.jclinitDone) {
        LicenseClientAndServerTest.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseClientAndServerTest.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$vector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

LicenseClientAndServerTest.jinit_1 <- function(this, options) {
    JObject.jinit_0(this)
    LicenseClientAndServerTest.jfields(this)
        JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_setFilePath_1", JR.concat(JR.str(PrintLicenseInitInfo.jstatic_PATH()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))))
        {
            index <- 1
            while (index < JR.alength(options)) {
            JR.send(this$vector, "jm_add_1", JR.aget(options, index))
                index <- JR.i32(index + 1)
            }
        }
        if (JR.alength(options) < 2) {
            file <- File.jnew_1(JR.concat(JR.str(PrintLicenseInitInfo.jstatic_PATH()), "testlicenseservers.txt"))
            reader <- FileReader.jnew_1(file)
            lineNumberReader <- LineNumberReader.jnew_1(reader)
            while (JR.send(lineNumberReader, "jm_ready_0")) {
                JR.send(this$vector, "jm_add_1", JR.send(lineNumberReader, "jm_readLine_0"))
            }
        }
    invisible(this)
}
LicenseClientAndServerTest.jnew_1 <- function(jp1) { this <- JR.newObject(LicenseClientAndServerTest.jclass); LicenseClientAndServerTest.jinit_1(this, jp1); this }

LicenseClientAndServerTest.jvm_test_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        jcaught1 <- tryCatch({
            list <- BasicArrayListD.jnew_0()
            TESTING <- "Testing with new licence:<br/>"
            PROCESSING <- "Processing: <br/>"
            END <- "<br/>End<br/>"
            RESULT <- "Test Result: "
            size <- JR.send(this$vector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                JR.send(stringBuffer, "jm_append_1", TESTING)
                serverName <- JR.send(this$vector, "jm_get_1", index)
                jcaught2 <- tryCatch({
                    licenseInitInfo <- LicenseInitInfo.jnew_0()
                    JR.send(licenseInitInfo, "jm_addServer_1", serverName)
                    JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_write_1", licenseInitInfo)
                    abeClientInformation <- AbeClientInformationInterfaceFactory.jm_getInstance_0()
                    xmlRpcAbeLicenseClient <- XmlRpcAbeLicenseRetrievalClient.jnew_1(abeClientInformation)
                    abeLicenseInterface <- JR.send(xmlRpcAbeLicenseClient, "jm_get_1", NULL)
                    if (!is.null(abeLicenseInterface)) {
                        JR.send(stringBuffer, "jm_append_1", PROCESSING)
                        JR.send(stringBuffer, "jm_append_1", JR.toString(abeLicenseInterface))
                    }
                    JR.send(stringBuffer, "jm_append_1", END)
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(RESULT), JR.str(JR.toString(stringBuffer))), this, "test")
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        e <- jcaught2
                    JR.send(list, "jm_add_1", serverName)
                    JR.send(this$logUtil, "jm_put_4", JR.concat("Test Error: ", JR.str(JR.toString(stringBuffer))), this, "test", e)
                    } else JR.throw(jcaught2)
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Total Servers Failed: ", JR.str(JR.send(list, "jm_size_0")))), " Failed Servers: ")), JR.str(JR.toString(list))), this, "test")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat("Test Error: ", JR.str(JR.toString(stringBuffer))), this, "test", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(LicenseClientAndServerTest.jclass, "jm_test_0", LicenseClientAndServerTest.jvm_test_0)

LicenseClientAndServerTest.jm_main_1 <- function(args) {
        jcaught1 <- tryCatch({
            licensingTest <- LicenseClientAndServerTest.jnew_1(args)
            JR.send(licensingTest, "jm_test_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(CommonStrings.jm_getInstance_0(), "EXCEPTION"), "main()", "main()", e)
            } else JR.throw(jcaught1)
        }
}



