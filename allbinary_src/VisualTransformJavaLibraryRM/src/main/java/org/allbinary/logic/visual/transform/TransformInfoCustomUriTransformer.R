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

TransformInfoCustomUriTransformer.jclass <- JR.newClass("TransformInfoCustomUriTransformer", function() BasicTransformer.jclass, function() list(),
    list(), FALSE)
TransformInfoCustomUriTransformer.jclinitDone <- FALSE
TransformInfoCustomUriTransformer.jclinit <- function() {
    if (!TransformInfoCustomUriTransformer.jclinitDone) {
        TransformInfoCustomUriTransformer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoCustomUriTransformer.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoCustomUriTransformer.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        BasicTransformer.jinit_2(this, abeClientInformation, transformInfoInterface)
        TransformInfoCustomUriTransformer.jfields(this)
        transformInfoObjectConfigInterface <- JR.send(TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, transformInfoInterface)
        JR.send(this, "jm_setURIResolver_1", CustomUriResolver.jnew_2(JR.send(transformInfoObjectConfigInterface, "jm_getImportUriPath_0"), JR.send(this, "jm_getURIResolver_0")))
    invisible(this)
}
TransformInfoCustomUriTransformer.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoCustomUriTransformer.jclass); TransformInfoCustomUriTransformer.jinit_2(this, jp1, jp2); this }



