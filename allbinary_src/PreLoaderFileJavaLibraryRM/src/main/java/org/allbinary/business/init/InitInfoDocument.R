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
# package org.allbinary.business.init

InitInfoDocument.jclass <- JR.newClass("InitInfoDocument", function() JObject.jclass, function() list(),
    list(initInfoDocument = NULL), FALSE)
InitInfoDocument.jclinitDone <- FALSE
InitInfoDocument.jclinit <- function() {
    if (!InitInfoDocument.jclinitDone) {
        InitInfoDocument.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitInfoDocument.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InitInfoDocument.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitInfoDocument.jfields(this)
    invisible(this)
}
InitInfoDocument.jnew_0 <- function() { this <- JR.newObject(InitInfoDocument.jclass); InitInfoDocument.jinit_0(this); this }



