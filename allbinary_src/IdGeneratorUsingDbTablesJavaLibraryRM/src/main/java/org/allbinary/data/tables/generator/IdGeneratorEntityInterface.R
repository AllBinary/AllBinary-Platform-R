# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator

IdGeneratorEntityInterface.jclass <- JR.newClass("IdGeneratorEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
IdGeneratorEntityInterface.jclinitDone <- FALSE
IdGeneratorEntityInterface.jclinit <- function() {
    if (!IdGeneratorEntityInterface.jclinitDone) {
        IdGeneratorEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(IdGeneratorEntityInterface.jclass, "jm_get_1")
JR.declareMethod(IdGeneratorEntityInterface.jclass, "jm_deleteWhere_2")
JR.declareMethod(IdGeneratorEntityInterface.jclass, "jm_insert_1")
JR.declareMethod(IdGeneratorEntityInterface.jclass, "jm_update_1")



