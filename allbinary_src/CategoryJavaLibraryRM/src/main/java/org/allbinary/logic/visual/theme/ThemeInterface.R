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
# package org.allbinary.logic.visual.theme

ThemeInterface.jclass <- JR.newClass("ThemeInterface", function() NULL, function() list(TableMappingInterface.jclass),
    list(), TRUE)
ThemeInterface.jclinitDone <- FALSE
ThemeInterface.jclinit <- function() {
    if (!ThemeInterface.jclinitDone) {
        ThemeInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(ThemeInterface.jclass, "jm_getName_0")
JR.declareMethod(ThemeInterface.jclass, "jm_getPath_0")
JR.declareMethod(ThemeInterface.jclass, "jm_getPreviewImageName_0")
JR.declareMethod(ThemeInterface.jclass, "jm_getPreviewImagePath_0")



