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
# package org.allbinary.logic.communication.smtp.queue

EmailQueueFactory.jclass <- JR.newClass("EmailQueueFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
EmailQueueFactory.jcell_emailQueueInterface <- NULL
EmailQueueFactory.jclinitDone <- FALSE
EmailQueueFactory.jclinit <- function() {
    if (!EmailQueueFactory.jclinitDone) {
        EmailQueueFactory.jclinitDone <<- TRUE
        EmailQueueFactory.jcell_emailQueueInterface <<- BasicEmailQueue.jm_getInstance_0()
    }
    invisible(NULL)
}
EmailQueueFactory.jstatic_emailQueueInterface <- function() { EmailQueueFactory.jclinit(); EmailQueueFactory.jcell_emailQueueInterface }
EmailQueueFactory.jsetstatic_emailQueueInterface <- function(jvalue) { EmailQueueFactory.jclinit(); EmailQueueFactory.jcell_emailQueueInterface <<- jvalue; invisible(jvalue) }

EmailQueueFactory.jfields <- function(this) {
    invisible(NULL)
}

EmailQueueFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailQueueFactory.jfields(this)
    invisible(this)
}
EmailQueueFactory.jnew_0 <- function() { this <- JR.newObject(EmailQueueFactory.jclass); EmailQueueFactory.jinit_0(this); this }

EmailQueueFactory.jm_getInstance_0 <- function() {
        return(EmailQueueFactory.jstatic_emailQueueInterface())
}



