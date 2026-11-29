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
# package views.business.context.modules.storefront.customizer

StoreCustomizerComponentUtil.jclass <- JR.newClass("StoreCustomizerComponentUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
StoreCustomizerComponentUtil.jcell_instance <- NULL
StoreCustomizerComponentUtil.jclinitDone <- FALSE
StoreCustomizerComponentUtil.jclinit <- function() {
    if (!StoreCustomizerComponentUtil.jclinitDone) {
        StoreCustomizerComponentUtil.jclinitDone <<- TRUE
        StoreCustomizerComponentUtil.jcell_instance <<- StoreCustomizerComponentUtil.jnew_0()
    }
    invisible(NULL)
}
StoreCustomizerComponentUtil.jstatic_instance <- function() { StoreCustomizerComponentUtil.jclinit(); StoreCustomizerComponentUtil.jcell_instance }
StoreCustomizerComponentUtil.jsetstatic_instance <- function(jvalue) { StoreCustomizerComponentUtil.jclinit(); StoreCustomizerComponentUtil.jcell_instance <<- jvalue; invisible(jvalue) }

StoreCustomizerComponentUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

StoreCustomizerComponentUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreCustomizerComponentUtil.jfields(this)
    invisible(this)
}
StoreCustomizerComponentUtil.jnew_0 <- function() { this <- JR.newObject(StoreCustomizerComponentUtil.jclass); StoreCustomizerComponentUtil.jinit_0(this); this }

StoreCustomizerComponentUtil.jm_getInstance_0 <- function() {
        return(StoreCustomizerComponentUtil.jstatic_instance())
}

StoreCustomizerComponentUtil.jvm_generate_2 <- function(this, abeClientInformation, transformInfoInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Generating Modified Views For: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "generateModifiedViews()")
        }
        customizerUtil <- CustomizerUtil.jm_getInstance_0()
        allCustomizedViews <- JR.send(customizerUtil, "jm_getTransformInfoObjectConfigGroupComponentNodes_1", transformInfoInterface)
        size <- JR.send(allCustomizedViews, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextTransformInfoInterface <- JR.send(allCustomizedViews, "jm_get_1", index)
            allViewsToBeModified <- JR.send(customizerUtil, "jm_getTransformInfoObjectConfigComponentNodesToCustomize_2", transformInfoInterface, nextTransformInfoInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("View or component that was modified by a Customizer: ", JR.str(JR.send(nextTransformInfoInterface, "jm_getName_0"))), this, "generateModifiedViews()")
            }
            JR.send(this, "jm_generate_3", abeClientInformation, transformInfoInterface, allViewsToBeModified)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(StoreCustomizerComponentUtil.jclass, "jm_generate_2", StoreCustomizerComponentUtil.jvm_generate_2)

StoreCustomizerComponentUtil.jvm_generate_3 <- function(this, abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) {
        customizerUtil <- CustomizerUtil.jm_getInstance_0()
        size <- JR.send(allViewsToBeModifiedVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            nextTransformInfoInterface <- JR.send(allViewsToBeModifiedVector, "jm_get_1", index)
            specifiedTransformInfoInterface <- JR.send(customizerUtil, "jm_getTransformInfoInterfaceToCustomize_2", transformInfoInterface, nextTransformInfoInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Retrieved: ", JR.str(JR.send(specifiedTransformInfoInterface, "jm_getName_0"))), this, "generateModifiedViews()")
            }
            JR.send(TransformGeneratorUtil.jm_getInstance_0(), "jm_generate_3", abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(StoreCustomizerComponentUtil.jclass, "jm_generate_3", StoreCustomizerComponentUtil.jvm_generate_3)



