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
# package workflows.template.data

BasicWorkFlow.jclass <- JR.newClass("BasicWorkFlow", function() JObject.jclass, function() list(WorkFlowInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, validationDomNodeInterface = NULL, propertiesHashMap = NULL, pageContext = NULL), FALSE)
BasicWorkFlow.jclinitDone <- FALSE
BasicWorkFlow.jclinit <- function() {
    if (!BasicWorkFlow.jclinitDone) {
        BasicWorkFlow.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicWorkFlow.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicWorkFlow.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    JObject.jinit_0(this)
    BasicWorkFlow.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "WORKFLOW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Properties: ", JR.str(JR.toString(propertiesHashMap))), this, "BasicWorkFlow()")
        }
        this$propertiesHashMap <- propertiesHashMap
        this$pageContext <- pageContext
        this$validationDomNodeInterface <- JR.send(TransformFactory.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, propertiesHashMap, pageContext)
    invisible(this)
}
BasicWorkFlow.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicWorkFlow.jclass); BasicWorkFlow.jinit_2(this, jp1, jp2); this }

BasicWorkFlow.jvm_getName_0 <- function(this) {
        return(JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(WorkFlowData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getName_0", BasicWorkFlow.jvm_getName_0)

BasicWorkFlow.jvm_getPropertiesHashMap_0 <- function(this) {
        return(this$propertiesHashMap)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getPropertiesHashMap_0", BasicWorkFlow.jvm_getPropertiesHashMap_0)

BasicWorkFlow.jvm_getPageContext_0 <- function(this) {
        return(this$pageContext)
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_getPageContext_0", BasicWorkFlow.jvm_getPageContext_0)

BasicWorkFlow.jvm_process_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "WORKFLOW"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "PROCESS"))
        }
        if (JR.send(JR.send(this$validationDomNodeInterface, "jm_isValid_0"), "jm_booleanValue_0")) {
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this$validationDomNodeInterface, "jm_view_0"))
            return(Integer.jm_valueOf_1(TagSupport.jstatic_EVAL_BODY_INCLUDE()))
        } else {
            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this$validationDomNodeInterface, "jm_validationInfo_0"))
            return(Integer.jm_valueOf_1(TagSupport.jstatic_SKIP_BODY()))
        }
}
JR.defineMethod(BasicWorkFlow.jclass, "jm_process_0", BasicWorkFlow.jvm_process_0)



