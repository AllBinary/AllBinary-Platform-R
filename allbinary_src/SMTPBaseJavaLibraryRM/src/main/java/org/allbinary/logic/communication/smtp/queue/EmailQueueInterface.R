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

EmailQueueInterface.jclass <- JR.newClass("EmailQueueInterface", function() NULL, function() list(),
    list(), TRUE)
EmailQueueInterface.jclinitDone <- FALSE
EmailQueueInterface.jclinit <- function() {
    if (!EmailQueueInterface.jclinitDone) {
        EmailQueueInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(EmailQueueInterface.jclass, "jm_offer_1")
JR.declareMethod(EmailQueueInterface.jclass, "jm_remove_0")



