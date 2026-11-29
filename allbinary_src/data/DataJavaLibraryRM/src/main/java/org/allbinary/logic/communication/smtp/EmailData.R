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
# package org.allbinary.logic.communication.smtp

EmailData.jclass <- JR.newClass("EmailData", function() JObject.jclass, function() list(),
    list(), FALSE)
EmailData.jcell_SERVER <- NULL
EmailData.jcell_NAME <- NULL
EmailData.jcell_FROM <- NULL
EmailData.jcell_TO <- NULL
EmailData.jcell_CC <- NULL
EmailData.jcell_BCC <- NULL
EmailData.jcell_SUBJECT <- NULL
EmailData.jcell_CONTENT <- NULL
EmailData.jclinitDone <- FALSE
EmailData.jclinit <- function() {
    if (!EmailData.jclinitDone) {
        EmailData.jclinitDone <<- TRUE
        EmailData.jcell_SERVER <<- "EMAIL_SERVER"
        EmailData.jcell_NAME <<- "EMAIL_NAME"
        EmailData.jcell_FROM <<- "EMAIL_FROM"
        EmailData.jcell_TO <<- "EMAIL_TO"
        EmailData.jcell_CC <<- "EMAIL_CC"
        EmailData.jcell_BCC <<- "EMAIL_BCC"
        EmailData.jcell_SUBJECT <<- "EMAIL_SUBJECT"
        EmailData.jcell_CONTENT <<- "EMAIL_CONTENT"
    }
    invisible(NULL)
}
EmailData.jstatic_SERVER <- function() { EmailData.jclinit(); EmailData.jcell_SERVER }
EmailData.jsetstatic_SERVER <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_SERVER <<- jvalue; invisible(jvalue) }
EmailData.jstatic_NAME <- function() { EmailData.jclinit(); EmailData.jcell_NAME }
EmailData.jsetstatic_NAME <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_NAME <<- jvalue; invisible(jvalue) }
EmailData.jstatic_FROM <- function() { EmailData.jclinit(); EmailData.jcell_FROM }
EmailData.jsetstatic_FROM <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_FROM <<- jvalue; invisible(jvalue) }
EmailData.jstatic_TO <- function() { EmailData.jclinit(); EmailData.jcell_TO }
EmailData.jsetstatic_TO <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_TO <<- jvalue; invisible(jvalue) }
EmailData.jstatic_CC <- function() { EmailData.jclinit(); EmailData.jcell_CC }
EmailData.jsetstatic_CC <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_CC <<- jvalue; invisible(jvalue) }
EmailData.jstatic_BCC <- function() { EmailData.jclinit(); EmailData.jcell_BCC }
EmailData.jsetstatic_BCC <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_BCC <<- jvalue; invisible(jvalue) }
EmailData.jstatic_SUBJECT <- function() { EmailData.jclinit(); EmailData.jcell_SUBJECT }
EmailData.jsetstatic_SUBJECT <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_SUBJECT <<- jvalue; invisible(jvalue) }
EmailData.jstatic_CONTENT <- function() { EmailData.jclinit(); EmailData.jcell_CONTENT }
EmailData.jsetstatic_CONTENT <- function(jvalue) { EmailData.jclinit(); EmailData.jcell_CONTENT <<- jvalue; invisible(jvalue) }

EmailData.jfields <- function(this) {
    invisible(NULL)
}

EmailData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailData.jfields(this)
    invisible(this)
}
EmailData.jnew_0 <- function() { this <- JR.newObject(EmailData.jclass); EmailData.jinit_0(this); this }



