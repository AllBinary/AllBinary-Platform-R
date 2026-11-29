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

TransformInterface.jclass <- JR.newClass("TransformInterface", function() NULL, function() list(DomDocumentMappingInterface.jclass, CompositeTransformInfoInterface.jclass),
    list(), TRUE)
TransformInterface.jclinitDone <- FALSE
TransformInterface.jclinit <- function() {
    if (!TransformInterface.jclinitDone) {
        TransformInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(TransformInterface.jclass, "jm_getTypeId_0")
JR.declareMethod(TransformInterface.jclass, "jm_setTransformDocumentInterface_1")
JR.declareMethod(TransformInterface.jclass, "jm_getTransformDocumentInterface_0")
JR.declareMethod(TransformInterface.jclass, "jm_view_0")



