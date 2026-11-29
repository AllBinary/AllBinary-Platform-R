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

PrintLicenseInitInfo.jclass <- JR.newClass("PrintLicenseInitInfo", function() JObject.jclass, function() list(),
    list(), FALSE)
PrintLicenseInitInfo.jcell_PATH <- NULL
PrintLicenseInitInfo.jclinitDone <- FALSE
PrintLicenseInitInfo.jclinit <- function() {
    if (!PrintLicenseInitInfo.jclinitDone) {
        PrintLicenseInitInfo.jclinitDone <<- TRUE
        PrintLicenseInitInfo.jcell_PATH <<- "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"
    }
    invisible(NULL)
}
PrintLicenseInitInfo.jstatic_PATH <- function() { PrintLicenseInitInfo.jclinit(); PrintLicenseInitInfo.jcell_PATH }
PrintLicenseInitInfo.jsetstatic_PATH <- function(jvalue) { PrintLicenseInitInfo.jclinit(); PrintLicenseInitInfo.jcell_PATH <<- jvalue; invisible(jvalue) }

PrintLicenseInitInfo.jfields <- function(this) {
    invisible(NULL)
}

PrintLicenseInitInfo.jinit_1 <- function(this, options) {
    JObject.jinit_0(this)
    PrintLicenseInitInfo.jfields(this)
        JR.send(LicenseInitInfoUtil.jm_getInstance_0(), "jm_setFilePath_1", JR.concat(JR.str(PrintLicenseInitInfo.jstatic_PATH()), JR.str(JR.get(PATH_GLOBALS.jm_getInstance_0(), "INIT_PATH"))))
    invisible(this)
}
PrintLicenseInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(PrintLicenseInitInfo.jclass); PrintLicenseInitInfo.jinit_1(this, jp1); this }

PrintLicenseInitInfo.jvm_getLicenseInitInfo_0 <- function(this) {
        licenseInitInfoUtil <- LicenseInitInfoUtil.jm_getInstance_0()
        if (JR.send(FileFactory.jm_getInstance_0(), "jm_isFile_1", JR.send(licenseInitInfoUtil, "jm_getFilePath_0"))) {
            return(JR.send(licenseInitInfoUtil, "jm_read_0"))
        } else {
            JR.println(JR.str(JR.concat("No Licence File at: ", JR.str(JR.send(licenseInitInfoUtil, "jm_getFilePath_0")))))
            return(LicenseInitInfo.jnew_0())
        }
}
JR.defineMethod(PrintLicenseInitInfo.jclass, "jm_getLicenseInitInfo_0", PrintLicenseInitInfo.jvm_getLicenseInitInfo_0)

PrintLicenseInitInfo.jvm_printInitInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            licenseInitInfo <- JR.send(this, "jm_getLicenseInitInfo_0")
            JR.println(JR.str(JR.concat("License ID: ", JR.str(JR.send(licenseInitInfo, "jm_getLicenseId_0")))))
            list <- JR.send(licenseInitInfo, "jm_getServerList_0")
            size <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                JR.println(JR.str(JR.concat("Lic Serv: ", JR.str(JR.send(list, "jm_get_1", index)))))
                    index <- JR.i32(index + 1)
                }
            }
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
JR.defineMethod(PrintLicenseInitInfo.jclass, "jm_printInitInfo_0", PrintLicenseInitInfo.jvm_printInitInfo_0)

PrintLicenseInitInfo.jm_main_1 <- function(args) {
        initInfo <- PrintLicenseInitInfo.jnew_1(args)
        JR.send(initInfo, "jm_printInitInfo_0")
}



