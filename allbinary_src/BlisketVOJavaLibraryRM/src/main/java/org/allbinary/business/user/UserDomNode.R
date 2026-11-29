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
# package org.allbinary.business.user

UserDomNode.jclass <- JR.newClass("UserDomNode", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(dataMappingInterface = NULL), FALSE)
UserDomNode.jclinitDone <- FALSE
UserDomNode.jclinit <- function() {
    if (!UserDomNode.jclinitDone) {
        UserDomNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserDomNode.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UserDomNode.jinit_1 <- function(this, dataMappingInterface) {
    JObject.jinit_0(this)
    UserDomNode.jfields(this)
        this$dataMappingInterface <- dataMappingInterface
    invisible(this)
}
UserDomNode.jnew_1 <- function(jp1) { this <- JR.newObject(UserDomNode.jclass); UserDomNode.jinit_1(this, jp1); this }

UserDomNode.jvm_toXmlNode_1 <- function(this, document) {
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        hashMap <- JR.send(this$dataMappingInterface, "jm_toHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"), EMPTY_STRING)
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ENCRYPTION"), EMPTY_STRING)
        JR.send(hashMap, "jm_put_2", UserData.jstatic_PASSWORD(), EMPTY_STRING)
        return(ModDomHelper.jm_createNameValueNodes_3(document, UserData.jstatic_NAME(), hashMap))
}
JR.defineMethod(UserDomNode.jclass, "jm_toXmlNode_1", UserDomNode.jvm_toXmlNode_1)

UserDomNode.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UserDomNode.jclass, "jm_toXmlDoc_0", UserDomNode.jvm_toXmlDoc_0)

UserDomNode.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UserDomNode.jclass, "jm_view_0", UserDomNode.jvm_view_0)



