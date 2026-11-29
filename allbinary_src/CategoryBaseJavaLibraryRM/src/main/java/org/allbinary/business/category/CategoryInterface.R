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
# package org.allbinary.business.category

CategoryInterface.jclass <- JR.newClass("CategoryInterface", function() NULL, function() list(TableMappingInterface.jclass, ValidationInterface.jclass),
    list(), TRUE)
CategoryInterface.jclinitDone <- FALSE
CategoryInterface.jclinit <- function() {
    if (!CategoryInterface.jclinitDone) {
        CategoryInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(CategoryInterface.jclass, "jm_getChildNodes_0")
JR.declareMethod(CategoryInterface.jclass, "jm_addChildProperty_1")
JR.declareMethod(CategoryInterface.jclass, "jm_addChild_1")
JR.declareMethod(CategoryInterface.jclass, "jm_removeChild_1")
JR.declareMethod(CategoryInterface.jclass, "jm_isLeaf_0")
JR.declareMethod(CategoryInterface.jclass, "jm_getProperties_0")
JR.declareMethod(CategoryInterface.jclass, "jm_setProperties_1")
JR.declareMethod(CategoryInterface.jclass, "jm_getHierarchy_0")
JR.declareMethod(CategoryInterface.jclass, "jm_setHierarchy_1")
JR.declareMethod(CategoryInterface.jclass, "jm_getPath_0")
JR.declareMethod(CategoryInterface.jclass, "jm_getFilePath_0")
JR.declareMethod(CategoryInterface.jclass, "jm_getWebAppPath_0")
JR.declareMethod(CategoryInterface.jclass, "jm_getRootFilePath_0")
JR.declareMethod(CategoryInterface.jclass, "jm_log_0")



