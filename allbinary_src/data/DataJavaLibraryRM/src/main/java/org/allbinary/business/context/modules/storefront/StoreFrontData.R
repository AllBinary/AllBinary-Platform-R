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

StoreFrontData.jclass <- JR.newClass("StoreFrontData", function() JObject.jclass, function() list(),
    list(CANCEL = NULL, SELECT = NULL, INSTALL = NULL, INSTALL_COMPLETE = NULL, NAME = NULL, CURRENTHOSTNAME = NULL, CURRENTHOSTNAMEPATH = NULL, CURRENTHOMEHOSTNAME = NULL, CURRENTHOMEHOSTNAMEPATH = NULL, HOMEHOSTNAME = NULL, HOMEHOSTNAMEPATH = NULL, HOSTNAME = NULL, HOSTNAMEPATH = NULL, TESTHOMEHOSTNAME = NULL, TESTHOMEHOSTNAMEPATH = NULL, TESTHOSTNAME = NULL, TESTHOSTNAMEPATH = NULL, IMAGEPATH = NULL, STATICPATH = NULL, CATEGORYPATH = NULL, INVENTORYCONTROL = NULL, CONFIGURATION = NULL, SUBSTORES = NULL, TAGLOCATION = NULL, PACKAGELOCATION = NULL, FTP = NULL, FTPPATH = NULL, FTPUSERNAME = NULL, FTPPASSWORD = NULL, TESTFTP = NULL, TESTFTPPATH = NULL, TESTFTPUSERNAME = NULL, TESTFTPPASSWORD = NULL, SELECTSTORENAME = NULL), FALSE)
StoreFrontData.jcell_instance <- NULL
StoreFrontData.jclinitDone <- FALSE
StoreFrontData.jclinit <- function() {
    if (!StoreFrontData.jclinitDone) {
        StoreFrontData.jclinitDone <<- TRUE
        StoreFrontData.jcell_instance <<- StoreFrontData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontData.jstatic_instance <- function() { StoreFrontData.jclinit(); StoreFrontData.jcell_instance }
StoreFrontData.jsetstatic_instance <- function(jvalue) { StoreFrontData.jclinit(); StoreFrontData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontData.jfields <- function(this) {
    this$CANCEL <- "Cancel Store Front"
    this$SELECT <- "Select Store Front"
    this$INSTALL <- "Install Store Front"
    this$INSTALL_COMPLETE <- "Install Store Front Complete"
    this$NAME <- "STOREFRONT_NAME"
    this$CURRENTHOSTNAME <- "STOREFRONT_CURRENTHOSTNAME"
    this$CURRENTHOSTNAMEPATH <- "STOREFRONT_CURRENTHOSTNAMEPATH"
    this$CURRENTHOMEHOSTNAME <- "STOREFRONT_CURRENTHOMEHOSTNAME"
    this$CURRENTHOMEHOSTNAMEPATH <- "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"
    this$HOMEHOSTNAME <- "STOREFRONT_HOMEHOSTNAME"
    this$HOMEHOSTNAMEPATH <- "STOREFRONT_HOMEHOSTNAMEPATH"
    this$HOSTNAME <- "STOREFRONT_HOSTNAME"
    this$HOSTNAMEPATH <- "STOREFRONT_HOSTNAMEPATH"
    this$TESTHOMEHOSTNAME <- "STOREFRONT_TESTHOMEHOSTNAME"
    this$TESTHOMEHOSTNAMEPATH <- "STOREFRONT_TESTHOMEHOSTNAMEPATH"
    this$TESTHOSTNAME <- "STOREFRONT_TESTHOSTNAME"
    this$TESTHOSTNAMEPATH <- "STOREFRONT_TESTHOSTNAMEPATH"
    this$IMAGEPATH <- "STOREFRONT_IMAGEPATH"
    this$STATICPATH <- "STOREFRONT_STATICPATH"
    this$CATEGORYPATH <- "STOREFRONT_CATEGORYPATH"
    this$INVENTORYCONTROL <- "STOREFRONT_INVENTORYCONTROL"
    this$CONFIGURATION <- "STOREFRONT_CONFIGURATION"
    this$SUBSTORES <- "STOREFRONT_SUBSTORES"
    this$TAGLOCATION <- "STOREFRONT_TAGLOCATION"
    this$PACKAGELOCATION <- "STOREFRONT_PACKAGELOCATION"
    this$FTP <- "STOREFRONT_FTP"
    this$FTPPATH <- "STOREFRONT_FTPPATH"
    this$FTPUSERNAME <- "STOREFRONT_FTPUSERNAME"
    this$FTPPASSWORD <- "STOREFRONT_FTPPASSWORD"
    this$TESTFTP <- "STOREFRONT_TESTFTP"
    this$TESTFTPPATH <- "STOREFRONT_TESTFTPPATH"
    this$TESTFTPUSERNAME <- "STOREFRONT_TESTFTPUSERNAME"
    this$TESTFTPPASSWORD <- "STOREFRONT_TESTFTPPASSWORD"
    this$SELECTSTORENAME <- "STOREFRONT_SELECTSTORENAME"
    invisible(NULL)
}
StoreFrontData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontData.jfields(this)
    invisible(this)
}
StoreFrontData.jnew_0 <- function() { this <- JR.newObject(StoreFrontData.jclass); StoreFrontData.jinit_0(this); this }

StoreFrontData.jm_getInstance_0 <- function() {
        return(StoreFrontData.jstatic_instance())
}



