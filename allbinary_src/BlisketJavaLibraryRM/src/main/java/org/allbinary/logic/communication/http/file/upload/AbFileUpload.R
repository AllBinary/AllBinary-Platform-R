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
# package org.allbinary.logic.communication.http.file.upload

AbFileUpload.jclass <- JR.newClass("AbFileUpload", function() FileUpload.jclass, function() list(),
    list(), FALSE)
AbFileUpload.jclinitDone <- FALSE
AbFileUpload.jclinit <- function() {
    if (!AbFileUpload.jclinitDone) {
        AbFileUpload.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbFileUpload.jfields <- function(this) {
    invisible(NULL)
}

AbFileUpload.jinit_1 <- function(this, fileItemFactory) {
        FileUpload.jinit_1(this, fileItemFactory)
        AbFileUpload.jfields(this)
    invisible(this)
}
AbFileUpload.jnew_1 <- function(jp1) { this <- JR.newObject(AbFileUpload.jclass); AbFileUpload.jinit_1(this, jp1); this }

AbFileUpload.jvm_getItemIterator_1 <- function(this, request) {
        return(JR.sendSuper(AbFileUpload.jclass, this, "jm_getItemIterator_1", ServletRequestContext.jnew_1(request)))
}
JR.defineMethod(AbFileUpload.jclass, "jm_getItemIterator_1", AbFileUpload.jvm_getItemIterator_1)



