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

IdGeneratorEntityFactory.jclass <- JR.newClass("IdGeneratorEntityFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
IdGeneratorEntityFactory.jclinitDone <- FALSE
IdGeneratorEntityFactory.jclinit <- function() {
    if (!IdGeneratorEntityFactory.jclinitDone) {
        IdGeneratorEntityFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IdGeneratorEntityFactory.jfields <- function(this) {
    invisible(NULL)
}

IdGeneratorEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    IdGeneratorEntityFactory.jfields(this)
    invisible(this)
}
IdGeneratorEntityFactory.jnew_0 <- function() { this <- JR.newObject(IdGeneratorEntityFactory.jclass); IdGeneratorEntityFactory.jinit_0(this); this }

IdGeneratorEntityFactory.jm_getInstance_0 <- function() {
        jcaught1 <- tryCatch({
            return(IdGeneratorEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "ServerLicenseRequestEntityFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



