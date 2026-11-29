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
# package org.allbinary.logic.system.os

OperatingSystemInterface.jclass <- JR.newClass("OperatingSystemInterface", function() NULL, function() list(),
    list(), TRUE)
OperatingSystemInterface.jclinitDone <- FALSE
OperatingSystemInterface.jclinit <- function() {
    if (!OperatingSystemInterface.jclinitDone) {
        OperatingSystemInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getName_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getVersion_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getArch_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getCharacterSet_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_isOverScan_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getOverScanXPercent_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_getOverScanYPercent_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_isScalable_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_isAutoHide_0")
JR.declareMethod(OperatingSystemInterface.jclass, "jm_toString_0")



