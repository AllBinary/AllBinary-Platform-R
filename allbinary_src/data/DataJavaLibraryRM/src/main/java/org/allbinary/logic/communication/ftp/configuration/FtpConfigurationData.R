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
# package org.allbinary.logic.communication.ftp.configuration

FtpConfigurationData.jclass <- JR.newClass("FtpConfigurationData", function() JObject.jclass, function() list(),
    list(), FALSE)
FtpConfigurationData.jcell_NAME <- NULL
FtpConfigurationData.jcell_SERVER <- NULL
FtpConfigurationData.jcell_PATH <- NULL
FtpConfigurationData.jcell_USERNAME <- NULL
FtpConfigurationData.jcell_PASSWORD <- NULL
FtpConfigurationData.jclinitDone <- FALSE
FtpConfigurationData.jclinit <- function() {
    if (!FtpConfigurationData.jclinitDone) {
        FtpConfigurationData.jclinitDone <<- TRUE
        FtpConfigurationData.jcell_NAME <<- "FTP_NAME"
        FtpConfigurationData.jcell_SERVER <<- "FTP_SERVER"
        FtpConfigurationData.jcell_PATH <<- "FTP_PATH"
        FtpConfigurationData.jcell_USERNAME <<- "FTP_USERNAME"
        FtpConfigurationData.jcell_PASSWORD <<- "FTP_PASSWORD"
    }
    invisible(NULL)
}
FtpConfigurationData.jstatic_NAME <- function() { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_NAME }
FtpConfigurationData.jsetstatic_NAME <- function(jvalue) { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_NAME <<- jvalue; invisible(jvalue) }
FtpConfigurationData.jstatic_SERVER <- function() { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_SERVER }
FtpConfigurationData.jsetstatic_SERVER <- function(jvalue) { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_SERVER <<- jvalue; invisible(jvalue) }
FtpConfigurationData.jstatic_PATH <- function() { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_PATH }
FtpConfigurationData.jsetstatic_PATH <- function(jvalue) { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_PATH <<- jvalue; invisible(jvalue) }
FtpConfigurationData.jstatic_USERNAME <- function() { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_USERNAME }
FtpConfigurationData.jsetstatic_USERNAME <- function(jvalue) { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_USERNAME <<- jvalue; invisible(jvalue) }
FtpConfigurationData.jstatic_PASSWORD <- function() { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_PASSWORD }
FtpConfigurationData.jsetstatic_PASSWORD <- function(jvalue) { FtpConfigurationData.jclinit(); FtpConfigurationData.jcell_PASSWORD <<- jvalue; invisible(jvalue) }

FtpConfigurationData.jfields <- function(this) {
    invisible(NULL)
}

FtpConfigurationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FtpConfigurationData.jfields(this)
    invisible(this)
}
FtpConfigurationData.jnew_0 <- function() { this <- JR.newObject(FtpConfigurationData.jclass); FtpConfigurationData.jinit_0(this); this }



