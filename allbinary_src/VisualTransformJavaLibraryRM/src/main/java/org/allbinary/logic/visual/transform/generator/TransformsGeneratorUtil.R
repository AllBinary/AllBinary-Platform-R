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
# package org.allbinary.logic.visual.transform.generator

TransformsGeneratorUtil.jclass <- JR.newClass("TransformsGeneratorUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformsGeneratorUtil.jcell_instance <- NULL
TransformsGeneratorUtil.jclinitDone <- FALSE
TransformsGeneratorUtil.jclinit <- function() {
    if (!TransformsGeneratorUtil.jclinitDone) {
        TransformsGeneratorUtil.jclinitDone <<- TRUE
        TransformsGeneratorUtil.jcell_instance <<- TransformsGeneratorUtil.jnew_0()
    }
    invisible(NULL)
}
TransformsGeneratorUtil.jstatic_instance <- function() { TransformsGeneratorUtil.jclinit(); TransformsGeneratorUtil.jcell_instance }
TransformsGeneratorUtil.jsetstatic_instance <- function(jvalue) { TransformsGeneratorUtil.jclinit(); TransformsGeneratorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TransformsGeneratorUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformsGeneratorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformsGeneratorUtil.jfields(this)
    invisible(this)
}
TransformsGeneratorUtil.jnew_0 <- function() { this <- JR.newObject(TransformsGeneratorUtil.jclass); TransformsGeneratorUtil.jinit_0(this); this }

TransformsGeneratorUtil.jm_getInstance_0 <- function() {
        return(TransformsGeneratorUtil.jstatic_instance())
}

TransformsGeneratorUtil.jvm_generateComponentsFromObjectConfig_3 <- function(this, abeClientInformation, transformInfoInterface, group) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Started Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig(2)")
        }
        transformInfoObjectConfigInterface <- JR.send(transformInfoInterface, "jm_getObjectConfigInterface_0")
        result <- JR.send(this, "jm_generateComponentsFromObjectConfig_4", abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("End Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig(2)")
        }
        return(result)
}
JR.defineMethod(TransformsGeneratorUtil.jclass, "jm_generateComponentsFromObjectConfig_3", TransformsGeneratorUtil.jvm_generateComponentsFromObjectConfig_3)

TransformsGeneratorUtil.jvm_generateComponentsFromObjectConfig_4 <- function(this, abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Started Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig()")
        }
        transformInfoObjectConfigComponentVector <- JR.send(transformInfoObjectConfigInterface, "jm_getTransformsGroup_1", group)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Processing ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(transformInfoObjectConfigComponentVector, "jm_size_0"))
            JR.send(stringBuffer, "jm_append_1", " Components Group: ")
            JR.send(stringBuffer, "jm_append_1", group)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "generateComponentsFromObjectConfig()")
        }
        if (JR.send(transformInfoObjectConfigComponentVector, "jm_size_0") < 1) {
            JR.throw(Exception.jnew_1("No Pages Generated For Template."))
        }
        size <- JR.send(transformInfoObjectConfigComponentVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            transformInfoObjectConfigComponent <- JR.send(transformInfoObjectConfigComponentVector, "jm_get_1", index)
            JR.send(TransformGeneratorUtil.jm_getInstance_0(), "jm_generate_3", abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface)
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Done Group: ", JR.str(group)), this, "generateComponentsFromObjectConfig()")
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "<!-- Generated all template views successfully for View: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(transformInfoInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", "-->")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransformsGeneratorUtil.jclass, "jm_generateComponentsFromObjectConfig_4", TransformsGeneratorUtil.jvm_generateComponentsFromObjectConfig_4)



