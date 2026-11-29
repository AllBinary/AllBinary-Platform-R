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

BasicTransformerInterface.jclass <- JR.newClass("BasicTransformerInterface", function() NULL, function() list(CompositeTransformInfoInterface.jclass),
    list(), TRUE)
BasicTransformerInterface.jclinitDone <- FALSE
BasicTransformerInterface.jclinit <- function() {
    if (!BasicTransformerInterface.jclinitDone) {
        BasicTransformerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(BasicTransformerInterface.jclass, "jm_setInputStream_1")
JR.declareMethod(BasicTransformerInterface.jclass, "jm_setURIResolver_1")
JR.declareMethod(BasicTransformerInterface.jclass, "jm_getStreamSource_0")
JR.declareMethod(BasicTransformerInterface.jclass, "jm_getInputStream_0")
JR.declareMethod(BasicTransformerInterface.jclass, "jm_getURIResolver_0")
JR.declareMethod(BasicTransformerInterface.jclass, "jm_translate_1")



