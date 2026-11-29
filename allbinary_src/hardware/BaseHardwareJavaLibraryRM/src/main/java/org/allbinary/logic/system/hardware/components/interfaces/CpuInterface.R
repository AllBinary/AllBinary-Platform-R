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
# package org.allbinary.logic.system.hardware.components.interfaces

CpuInterface.jclass <- JR.newClass("CpuInterface", function() NULL, function() list(),
    list(), TRUE)
CpuInterface.jclinitDone <- FALSE
CpuInterface.jclinit <- function() {
    if (!CpuInterface.jclinitDone) {
        CpuInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(CpuInterface.jclass, "jm_getProcessor_0")
JR.declareMethod(CpuInterface.jclass, "jm_getVendorId_0")
JR.declareMethod(CpuInterface.jclass, "jm_getCpuFamily_0")
JR.declareMethod(CpuInterface.jclass, "jm_getModel_0")
JR.declareMethod(CpuInterface.jclass, "jm_getModelName_0")
JR.declareMethod(CpuInterface.jclass, "jm_getStepping_0")
JR.declareMethod(CpuInterface.jclass, "jm_getCpuSpeed_0")
JR.declareMethod(CpuInterface.jclass, "jm_getCacheSize_0")
JR.declareMethod(CpuInterface.jclass, "jm_compareTo_1")



