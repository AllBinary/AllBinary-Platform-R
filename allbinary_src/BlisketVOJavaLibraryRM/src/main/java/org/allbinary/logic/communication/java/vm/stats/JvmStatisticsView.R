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
# package org.allbinary.logic.communication.java.vm.stats

JvmStatisticsView.jclass <- JR.newClass("JvmStatisticsView", function() JvmStatisticsMapping.jclass, function() list(DomNodeInterface.jclass),
    list(), FALSE)
JvmStatisticsView.jclinitDone <- FALSE
JvmStatisticsView.jclinit <- function() {
    if (!JvmStatisticsView.jclinitDone) {
        JvmStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JvmStatisticsView.jfields <- function(this) {
    invisible(NULL)
}

JvmStatisticsView.jinit_0 <- function(this) {
        JvmStatisticsMapping.jinit_0(this)
        JvmStatisticsView.jfields(this)
    invisible(this)
}
JvmStatisticsView.jnew_0 <- function() { this <- JR.newObject(JvmStatisticsView.jclass); JvmStatisticsView.jinit_0(this); this }

JvmStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JvmStatisticsData.jstatic_NAME(), hashMap)
        return(node)
}
JR.defineMethod(JvmStatisticsView.jclass, "jm_toXmlNode_1", JvmStatisticsView.jvm_toXmlNode_1)



