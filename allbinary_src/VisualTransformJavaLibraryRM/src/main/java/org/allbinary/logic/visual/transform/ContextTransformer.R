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

ContextTransformer.jclass <- JR.newClass("ContextTransformer", function() BasicTransformer.jclass, function() list(),
    list(), FALSE)
ContextTransformer.jclinitDone <- FALSE
ContextTransformer.jclinit <- function() {
    if (!ContextTransformer.jclinitDone) {
        ContextTransformer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ContextTransformer.jfields <- function(this) {
    invisible(NULL)
}

ContextTransformer.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        BasicTransformer.jinit_2(this, abeClientInformation, transformInfoInterface)
        ContextTransformer.jfields(this)
        JR.send(this, "jm_setURIResolver_1", ContextUriResolver.jnew_1(JR.send(this, "jm_getURIResolver_0")))
    invisible(this)
}
ContextTransformer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ContextTransformer.jclass); ContextTransformer.jinit_2(this, jp1, jp2); this }



