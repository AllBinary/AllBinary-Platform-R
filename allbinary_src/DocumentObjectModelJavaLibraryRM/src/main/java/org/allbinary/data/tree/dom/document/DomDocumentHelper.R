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
# package org.allbinary.data.tree.dom.document

DomDocumentHelper.jclass <- JR.newClass("DomDocumentHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
DomDocumentHelper.jclinitDone <- FALSE
DomDocumentHelper.jclinit <- function() {
    if (!DomDocumentHelper.jclinitDone) {
        DomDocumentHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DomDocumentHelper.jfields <- function(this) {
    invisible(NULL)
}

DomDocumentHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomDocumentHelper.jfields(this)
    invisible(this)
}
DomDocumentHelper.jnew_0 <- function() { this <- JR.newObject(DomDocumentHelper.jclass); DomDocumentHelper.jinit_0(this); this }

DomDocumentHelper.jm_init_0 <- function() {
        commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
        System.jm_setProperty_2("jdk.xml.maxElementDepth", JR.get(commonPhoneStrings, "ZERO"))
        System.jm_setProperty_2("jdk.xml.xpathExprOpLimit", JR.get(commonPhoneStrings, "ZERO"))
        System.jm_setProperty_2("jdk.xml.xpathTotalOpLimit", JR.get(commonPhoneStrings, "ZERO"))
        LIMIT <- "500000"
        System.jm_setProperty_2("jdk.xml.maxGeneralEntitySizeLimit", LIMIT)
        System.jm_setProperty_2("jdk.xml.totalEntitySizeLimit", LIMIT)
}

DomDocumentHelper.jm_create_0 <- function() {
        jcaught1 <- tryCatch({
            factory <- DocumentBuilderFactory.jm_newInstance_0()
            builder <- JR.send(factory, "jm_newDocumentBuilder_0")
            document <- JR.send(builder, "jm_newDocument_0")
            return(document)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(NULL)
            } else JR.throw(jcaught1)
        }
}

DomDocumentHelper.jm_create_1 <- function(jp1) {
}



