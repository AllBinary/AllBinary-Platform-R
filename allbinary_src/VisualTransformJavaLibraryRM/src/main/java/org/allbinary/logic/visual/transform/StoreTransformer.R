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
# package org.allbinary.logic.visual.transform

StoreTransformer.jclass <- JR.newClass("StoreTransformer", function() BasicTransformer.jclass, function() list(),
    list(), FALSE)
StoreTransformer.jclinitDone <- FALSE
StoreTransformer.jclinit <- function() {
    if (!StoreTransformer.jclinitDone) {
        StoreTransformer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreTransformer.jfields <- function(this) {
    invisible(NULL)
}

StoreTransformer.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        BasicTransformer.jinit_2(this, abeClientInformation, transformInfoInterface)
        StoreTransformer.jfields(this)
        JR.send(this, "jm_setURIResolver_1", StoreUriResolver.jnew_2(JR.send(this, "jm_getTransformInfoInterface_0"), JR.send(this, "jm_getURIResolver_0")))
    invisible(this)
}
StoreTransformer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreTransformer.jclass); StoreTransformer.jinit_2(this, jp1, jp2); this }



