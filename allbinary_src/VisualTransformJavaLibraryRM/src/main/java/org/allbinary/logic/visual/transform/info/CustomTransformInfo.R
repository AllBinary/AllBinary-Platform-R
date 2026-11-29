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
# package org.allbinary.logic.visual.transform.info

CustomTransformInfo.jclass <- JR.newClass("CustomTransformInfo", function() TransformInfo.jclass, function() list(TransformInfoInterface.jclass),
    list(), FALSE)
CustomTransformInfo.jclinitDone <- FALSE
CustomTransformInfo.jclinit <- function() {
    if (!CustomTransformInfo.jclinitDone) {
        CustomTransformInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTransformInfo.jfields <- function(this) {
    invisible(NULL)
}

CustomTransformInfo.jinit_8 <- function(this, outputTypeName, inputOutputTypeName, inputOutputTypeFile, name, objectFileName, objectConfigFileName, templateFileName, dataFileName) {
    TransformInfo.jinit_0(this)
    CustomTransformInfo.jfields(this)
    invisible(this)
}
CustomTransformInfo.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(CustomTransformInfo.jclass); CustomTransformInfo.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }



