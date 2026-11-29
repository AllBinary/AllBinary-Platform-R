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
# package org.allbinary.business.user

UserData.jclass <- JR.newClass("UserData", function() JObject.jclass, function() list(),
    list(), FALSE)
UserData.jcell_MAXLEN <- 0
UserData.jcell_NAME <- NULL
UserData.jcell_USERNAME <- NULL
UserData.jcell_PASSWORD <- NULL
UserData.jcell_PREFIXNAME <- NULL
UserData.jcell_FIRSTNAME <- NULL
UserData.jcell_LASTNAME <- NULL
UserData.jcell_MIDDLENAME <- NULL
UserData.jcell_SUFFIXNAME <- NULL
UserData.jcell_COMPANY <- NULL
UserData.jcell_POSITIONATCOMPANY <- NULL
UserData.jcell_MAINEMAIL <- NULL
UserData.jcell_SECONDARYEMAIL <- NULL
UserData.jcell_HOMEPHONE <- NULL
UserData.jcell_CELLPHONE <- NULL
UserData.jcell_WORKPHONE <- NULL
UserData.jcell_OTHERCONTACT <- NULL
UserData.jcell_ELECTRONICDEVICE <- NULL
UserData.jcell_FAX <- NULL
UserData.jcell_SECRET <- NULL
UserData.jcell_PERMISSIONS <- NULL
UserData.jcell_CONFIGURATION <- NULL
UserData.jclinitDone <- FALSE
UserData.jclinit <- function() {
    if (!UserData.jclinitDone) {
        UserData.jclinitDone <<- TRUE
        UserData.jcell_MAXLEN <<- 250
        UserData.jcell_NAME <<- "USER_NAME"
        UserData.jcell_USERNAME <<- "CUSTOMER_USER_NAME"
        UserData.jcell_PASSWORD <<- "CUSTOMER_PASSWORD"
        UserData.jcell_PREFIXNAME <<- "CUSTOMER_PREFIX_NAME"
        UserData.jcell_FIRSTNAME <<- "CUSTOMER_FIRST_NAME"
        UserData.jcell_LASTNAME <<- "CUSTOMER_LAST_NAME"
        UserData.jcell_MIDDLENAME <<- "CUSTOMER_MIDDLE_NAME"
        UserData.jcell_SUFFIXNAME <<- "CUSTOMER_SUFFIX_NAME"
        UserData.jcell_COMPANY <<- "CUSTOMER_COMPANY"
        UserData.jcell_POSITIONATCOMPANY <<- "CUSTOMER_POSITION_AT_COMPANY"
        UserData.jcell_MAINEMAIL <<- "CUSTOMER_MAIN_EMAIL"
        UserData.jcell_SECONDARYEMAIL <<- "CUSTOMER_SECONDARY_EMAIL"
        UserData.jcell_HOMEPHONE <<- "CUSTOMER_HOME_PHONE"
        UserData.jcell_CELLPHONE <<- "CUSTOMER_CELL_PHONE"
        UserData.jcell_WORKPHONE <<- "CUSTOMER_WORK_PHONE"
        UserData.jcell_OTHERCONTACT <<- "CUSTOMER_OTHER_CONTACT"
        UserData.jcell_ELECTRONICDEVICE <<- "CUSTOMER_ELECTRONIC_DEVICE"
        UserData.jcell_FAX <<- "CUSTOMER_FAX"
        UserData.jcell_SECRET <<- "CUSTOMER_SECRET"
        UserData.jcell_PERMISSIONS <<- "CUSTOMER_PERMISSIONS"
        UserData.jcell_CONFIGURATION <<- "CUSTOMER_CONFIGURATION"
    }
    invisible(NULL)
}
UserData.jstatic_MAXLEN <- function() { UserData.jclinit(); UserData.jcell_MAXLEN }
UserData.jsetstatic_MAXLEN <- function(jvalue) { UserData.jclinit(); UserData.jcell_MAXLEN <<- jvalue; invisible(jvalue) }
UserData.jstatic_NAME <- function() { UserData.jclinit(); UserData.jcell_NAME }
UserData.jsetstatic_NAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_NAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_USERNAME <- function() { UserData.jclinit(); UserData.jcell_USERNAME }
UserData.jsetstatic_USERNAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_USERNAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_PASSWORD <- function() { UserData.jclinit(); UserData.jcell_PASSWORD }
UserData.jsetstatic_PASSWORD <- function(jvalue) { UserData.jclinit(); UserData.jcell_PASSWORD <<- jvalue; invisible(jvalue) }
UserData.jstatic_PREFIXNAME <- function() { UserData.jclinit(); UserData.jcell_PREFIXNAME }
UserData.jsetstatic_PREFIXNAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_PREFIXNAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_FIRSTNAME <- function() { UserData.jclinit(); UserData.jcell_FIRSTNAME }
UserData.jsetstatic_FIRSTNAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_FIRSTNAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_LASTNAME <- function() { UserData.jclinit(); UserData.jcell_LASTNAME }
UserData.jsetstatic_LASTNAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_LASTNAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_MIDDLENAME <- function() { UserData.jclinit(); UserData.jcell_MIDDLENAME }
UserData.jsetstatic_MIDDLENAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_MIDDLENAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_SUFFIXNAME <- function() { UserData.jclinit(); UserData.jcell_SUFFIXNAME }
UserData.jsetstatic_SUFFIXNAME <- function(jvalue) { UserData.jclinit(); UserData.jcell_SUFFIXNAME <<- jvalue; invisible(jvalue) }
UserData.jstatic_COMPANY <- function() { UserData.jclinit(); UserData.jcell_COMPANY }
UserData.jsetstatic_COMPANY <- function(jvalue) { UserData.jclinit(); UserData.jcell_COMPANY <<- jvalue; invisible(jvalue) }
UserData.jstatic_POSITIONATCOMPANY <- function() { UserData.jclinit(); UserData.jcell_POSITIONATCOMPANY }
UserData.jsetstatic_POSITIONATCOMPANY <- function(jvalue) { UserData.jclinit(); UserData.jcell_POSITIONATCOMPANY <<- jvalue; invisible(jvalue) }
UserData.jstatic_MAINEMAIL <- function() { UserData.jclinit(); UserData.jcell_MAINEMAIL }
UserData.jsetstatic_MAINEMAIL <- function(jvalue) { UserData.jclinit(); UserData.jcell_MAINEMAIL <<- jvalue; invisible(jvalue) }
UserData.jstatic_SECONDARYEMAIL <- function() { UserData.jclinit(); UserData.jcell_SECONDARYEMAIL }
UserData.jsetstatic_SECONDARYEMAIL <- function(jvalue) { UserData.jclinit(); UserData.jcell_SECONDARYEMAIL <<- jvalue; invisible(jvalue) }
UserData.jstatic_HOMEPHONE <- function() { UserData.jclinit(); UserData.jcell_HOMEPHONE }
UserData.jsetstatic_HOMEPHONE <- function(jvalue) { UserData.jclinit(); UserData.jcell_HOMEPHONE <<- jvalue; invisible(jvalue) }
UserData.jstatic_CELLPHONE <- function() { UserData.jclinit(); UserData.jcell_CELLPHONE }
UserData.jsetstatic_CELLPHONE <- function(jvalue) { UserData.jclinit(); UserData.jcell_CELLPHONE <<- jvalue; invisible(jvalue) }
UserData.jstatic_WORKPHONE <- function() { UserData.jclinit(); UserData.jcell_WORKPHONE }
UserData.jsetstatic_WORKPHONE <- function(jvalue) { UserData.jclinit(); UserData.jcell_WORKPHONE <<- jvalue; invisible(jvalue) }
UserData.jstatic_OTHERCONTACT <- function() { UserData.jclinit(); UserData.jcell_OTHERCONTACT }
UserData.jsetstatic_OTHERCONTACT <- function(jvalue) { UserData.jclinit(); UserData.jcell_OTHERCONTACT <<- jvalue; invisible(jvalue) }
UserData.jstatic_ELECTRONICDEVICE <- function() { UserData.jclinit(); UserData.jcell_ELECTRONICDEVICE }
UserData.jsetstatic_ELECTRONICDEVICE <- function(jvalue) { UserData.jclinit(); UserData.jcell_ELECTRONICDEVICE <<- jvalue; invisible(jvalue) }
UserData.jstatic_FAX <- function() { UserData.jclinit(); UserData.jcell_FAX }
UserData.jsetstatic_FAX <- function(jvalue) { UserData.jclinit(); UserData.jcell_FAX <<- jvalue; invisible(jvalue) }
UserData.jstatic_SECRET <- function() { UserData.jclinit(); UserData.jcell_SECRET }
UserData.jsetstatic_SECRET <- function(jvalue) { UserData.jclinit(); UserData.jcell_SECRET <<- jvalue; invisible(jvalue) }
UserData.jstatic_PERMISSIONS <- function() { UserData.jclinit(); UserData.jcell_PERMISSIONS }
UserData.jsetstatic_PERMISSIONS <- function(jvalue) { UserData.jclinit(); UserData.jcell_PERMISSIONS <<- jvalue; invisible(jvalue) }
UserData.jstatic_CONFIGURATION <- function() { UserData.jclinit(); UserData.jcell_CONFIGURATION }
UserData.jsetstatic_CONFIGURATION <- function(jvalue) { UserData.jclinit(); UserData.jcell_CONFIGURATION <<- jvalue; invisible(jvalue) }

UserData.jfields <- function(this) {
    invisible(NULL)
}

UserData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserData.jfields(this)
    invisible(this)
}
UserData.jnew_0 <- function() { this <- JR.newObject(UserData.jclass); UserData.jinit_0(this); this }



