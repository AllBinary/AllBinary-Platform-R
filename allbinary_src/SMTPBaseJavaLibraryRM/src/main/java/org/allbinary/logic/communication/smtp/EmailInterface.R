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

EmailInterface.jclass <- JR.newClass("EmailInterface", function() NULL, function() list(DomNodeInterface.jclass, DomDocumentMappingInterface.jclass),
    list(), TRUE)
EmailInterface.jclinitDone <- FALSE
EmailInterface.jclinit <- function() {
    if (!EmailInterface.jclinitDone) {
        EmailInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(EmailInterface.jclass, "jm_getDebugInfo_0")
JR.declareMethod(EmailInterface.jclass, "jm_getMimeMessage_0")
JR.declareMethod(EmailInterface.jclass, "jm_log_0")



