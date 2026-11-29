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

BasicStoreWorkFlow.jclass <- JR.newClass("BasicStoreWorkFlow", function() BasicWorkFlow.jclass, function() list(StoreWorkFlowInterface.jclass),
    list(), FALSE)
BasicStoreWorkFlow.jclinitDone <- FALSE
BasicStoreWorkFlow.jclinit <- function() {
    if (!BasicStoreWorkFlow.jclinitDone) {
        BasicStoreWorkFlow.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicStoreWorkFlow.jfields <- function(this) {
    invisible(NULL)
}

BasicStoreWorkFlow.jinit_2 <- function(this, propertiesHashMap, pageContext) {
        BasicWorkFlow.jinit_2(this, propertiesHashMap, pageContext)
        BasicStoreWorkFlow.jfields(this)
    invisible(this)
}
BasicStoreWorkFlow.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicStoreWorkFlow.jclass); BasicStoreWorkFlow.jinit_2(this, jp1, jp2); this }

BasicStoreWorkFlow.jvm_getStoreName_0 <- function(this) {
        return(JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(BasicStoreWorkFlow.jclass, "jm_getStoreName_0", BasicStoreWorkFlow.jvm_getStoreName_0)



