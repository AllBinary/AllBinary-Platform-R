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

TransformInfoObjectConfigGeneratorFactory.jclass <- JR.newClass("TransformInfoObjectConfigGeneratorFactory", function() JObject.jclass, function() list(TransformInfoObjectConfigGeneratorFactoryInterface.jclass),
    list(logUtil = NULL), FALSE)
TransformInfoObjectConfigGeneratorFactory.jcell_instance <- NULL
TransformInfoObjectConfigGeneratorFactory.jclinitDone <- FALSE
TransformInfoObjectConfigGeneratorFactory.jclinit <- function() {
    if (!TransformInfoObjectConfigGeneratorFactory.jclinitDone) {
        TransformInfoObjectConfigGeneratorFactory.jclinitDone <<- TRUE
        TransformInfoObjectConfigGeneratorFactory.jcell_instance <<- TransformInfoObjectConfigGeneratorFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectConfigGeneratorFactory.jstatic_instance <- function() { TransformInfoObjectConfigGeneratorFactory.jclinit(); TransformInfoObjectConfigGeneratorFactory.jcell_instance }
TransformInfoObjectConfigGeneratorFactory.jsetstatic_instance <- function(jvalue) { TransformInfoObjectConfigGeneratorFactory.jclinit(); TransformInfoObjectConfigGeneratorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectConfigGeneratorFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoObjectConfigGeneratorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectConfigGeneratorFactory.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigGeneratorFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigGeneratorFactory.jclass); TransformInfoObjectConfigGeneratorFactory.jinit_0(this); this }

TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0 <- function() {
        return(TransformInfoObjectConfigGeneratorFactory.jstatic_instance())
}

TransformInfoObjectConfigGeneratorFactory.jvm_getInstance_1 <- function(this, transformInfoInterface) {
        type <- JR.send(JR.send(transformInfoInterface, "jm_getObjectConfigInterface_0"), "jm_getOutputTypeName_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Generating Instance for type: ", JR.str(type)), this, JR.get(commonStrings, "GET_INSTANCE"))
        }
        if (is.null(type) || JR.compareTo(type, JR.get(InputOutputTypeData.jm_getInstance_0(), "RESPONSE")) == 0 || JR.send(transformInfoInterface, "jm_isChild_0")) {
            return(BasicGenerator.jnew_0())
        } else if (JR.compareTo(type, JR.get(InputOutputTypeData.jm_getInstance_0(), "FILE")) == 0) {
            return(StoreFileGenerator.jnew_1(transformInfoInterface))
        } else {
            JR.throw(Exception.jnew_1("No Such TransformInfoObjectConfigGenerator Type"))
        }
}
JR.defineMethod(TransformInfoObjectConfigGeneratorFactory.jclass, "jm_getInstance_1", TransformInfoObjectConfigGeneratorFactory.jvm_getInstance_1)



