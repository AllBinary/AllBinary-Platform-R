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

FileEmailQueue.jclass <- JR.newClass("FileEmailQueue", function() JObject.jclass, function() list(),
    list(domDocumentQueueInterface = NULL), FALSE)
FileEmailQueue.jclinitDone <- FALSE
FileEmailQueue.jclinit <- function() {
    if (!FileEmailQueue.jclinitDone) {
        FileEmailQueue.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FileEmailQueue.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FileEmailQueue.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FileEmailQueue.jfields(this)
    invisible(this)
}
FileEmailQueue.jnew_0 <- function() { this <- JR.newObject(FileEmailQueue.jclass); FileEmailQueue.jinit_0(this); this }



