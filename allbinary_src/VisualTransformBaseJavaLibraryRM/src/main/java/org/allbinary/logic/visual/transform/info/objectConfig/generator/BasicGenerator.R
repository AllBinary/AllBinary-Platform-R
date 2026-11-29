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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

BasicGenerator.jclass <- JR.newClass("BasicGenerator", function() TransformInfoObjectConfigGenerator.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicGenerator.jclinitDone <- FALSE
BasicGenerator.jclinit <- function() {
    if (!BasicGenerator.jclinitDone) {
        BasicGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicGenerator.jinit_0 <- function(this) {
    TransformInfoObjectConfigGenerator.jinit_0(this)
    BasicGenerator.jfields(this)
    invisible(this)
}
BasicGenerator.jnew_0 <- function() { this <- JR.newObject(BasicGenerator.jclass); BasicGenerator.jinit_0(this); this }

BasicGenerator.jvm_process_1 <- function(this, input) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", "Processing", this, JR.get(this$commonStrings, "PROCESS"))
        }
        return(input)
}
JR.defineMethod(BasicGenerator.jclass, "jm_process_1", BasicGenerator.jvm_process_1)



