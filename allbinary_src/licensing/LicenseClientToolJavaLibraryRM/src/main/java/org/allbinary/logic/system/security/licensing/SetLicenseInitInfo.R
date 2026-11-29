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

SetLicenseInitInfo.jclass <- JR.newClass("SetLicenseInitInfo", function() JObject.jclass, function() list(),
    list(vector = NULL), FALSE)
SetLicenseInitInfo.jcell_stdinput <- NULL
SetLicenseInitInfo.jclinitDone <- FALSE
SetLicenseInitInfo.jclinit <- function() {
    if (!SetLicenseInitInfo.jclinitDone) {
        SetLicenseInitInfo.jclinitDone <<- TRUE
        SetLicenseInitInfo.jcell_stdinput <<- BufferedReader.jnew_1(InputStreamReader.jnew_1(System.jstatic_in()))
    }
    invisible(NULL)
}
SetLicenseInitInfo.jstatic_stdinput <- function() { SetLicenseInitInfo.jclinit(); SetLicenseInitInfo.jcell_stdinput }
SetLicenseInitInfo.jsetstatic_stdinput <- function(jvalue) { SetLicenseInitInfo.jclinit(); SetLicenseInitInfo.jcell_stdinput <<- jvalue; invisible(jvalue) }

SetLicenseInitInfo.jfields <- function(this) {
    this$vector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

SetLicenseInitInfo.jinit_1 <- function(this, options) {
    JObject.jinit_0(this)
    SetLicenseInitInfo.jfields(this)
        JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_setFilePath_1", JR.concat(JR.str(PrintLicenseInitInfo.jstatic_PATH()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))))
        {
            index <- 1
            while (index < JR.alength(options)) {
            JR.send(this$vector, "jm_add_1", JR.aget(options, index))
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
SetLicenseInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(SetLicenseInitInfo.jclass); SetLicenseInitInfo.jinit_1(this, jp1); this }

SetLicenseInitInfo.jvm_getLicenseInitInfo_0 <- function(this) {
        licenseInitInfoUtil <- LicenseInitInfoUtil.jm_getInstance_0()
        if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", JR.get(licenseInitInfoUtil, "INITFILENAME"))) {
            return(JR.send(licenseInitInfoUtil, "jm_read_0"))
        } else {
            return(LicenseInitInfo.jnew_0())
        }
}
JR.defineMethod(SetLicenseInitInfo.jclass, "jm_getLicenseInitInfo_0", SetLicenseInitInfo.jvm_getLicenseInitInfo_0)

SetLicenseInitInfo.jvm_createNewLicenseInitInfo_1 <- function(this, licenceServerVector) {
        jcaught1 <- tryCatch({
            if (is.null(licenceServerVector)) {
                JR.throw(Exception.jnew_1("null BasicArrayList Passed - Just Make Empty if you want"))
            }
            licenseInitInfo <- JR.send(this, "jm_getLicenseInitInfo_0")
            JR.println("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            JR.send(licenseInitInfo, "jm_clearServers_0")
            file <- File.jnew_1(JR.concat(JR.str(PrintLicenseInitInfo.jstatic_PATH()), "licenseservers.txt"))
            reader <- FileReader.jnew_1(file)
            lineNumberReader <- LineNumberReader.jnew_1(reader)
            while (JR.send(lineNumberReader, "jm_ready_0")) {
                JR.send(licenseInitInfo, "jm_addServer_1", JR.send(lineNumberReader, "jm_readLine_0"))
            }
            JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_write_1", licenseInitInfo)
            JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_read_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.print(JR.str(JR.concat("Error: ", JR.str(e))))
            JR.send(e, "jm_printStackTrace_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SetLicenseInitInfo.jclass, "jm_createNewLicenseInitInfo_1", SetLicenseInitInfo.jvm_createNewLicenseInitInfo_1)

SetLicenseInitInfo.jm_main_1 <- function(args) {
        initInfo <- SetLicenseInitInfo.jnew_1(args)
        JR.send(initInfo, "jm_createNewLicenseInitInfo_1", BasicArrayListD.jnew_0())
}



