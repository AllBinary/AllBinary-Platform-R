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
# package org.allbinary.logic.visual.transform.info.objectConfig

OverrideStoreTransformInfoObjectConfig.jclass <- JR.newClass("OverrideStoreTransformInfoObjectConfig", function() GenericStoreTransformInfoObjectConfig.jclass, function() list(),
    list(), FALSE)
OverrideStoreTransformInfoObjectConfig.jclinitDone <- FALSE
OverrideStoreTransformInfoObjectConfig.jclinit <- function() {
    if (!OverrideStoreTransformInfoObjectConfig.jclinitDone) {
        OverrideStoreTransformInfoObjectConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OverrideStoreTransformInfoObjectConfig.jfields <- function(this) {
    invisible(NULL)
}

OverrideStoreTransformInfoObjectConfig.jinit_2 <- function(this, abeClientInformation, transformInfoInterface) {
        GenericStoreTransformInfoObjectConfig.jinit_2(this, abeClientInformation, transformInfoInterface)
        OverrideStoreTransformInfoObjectConfig.jfields(this)
    invisible(this)
}
OverrideStoreTransformInfoObjectConfig.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OverrideStoreTransformInfoObjectConfig.jclass); OverrideStoreTransformInfoObjectConfig.jinit_2(this, jp1, jp2); this }

OverrideStoreTransformInfoObjectConfig.jinit_3 <- function(this, abeClientInformation, transformInfoInterface, document) {
        GenericStoreTransformInfoObjectConfig.jinit_3(this, abeClientInformation, transformInfoInterface, document)
        OverrideStoreTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
OverrideStoreTransformInfoObjectConfig.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OverrideStoreTransformInfoObjectConfig.jclass); OverrideStoreTransformInfoObjectConfig.jinit_3(this, jp1, jp2, jp3); this }

OverrideStoreTransformInfoObjectConfig.jinit_4 <- function(this, abeClientInformation, transformInfoInterface, name, type) {
        GenericStoreTransformInfoObjectConfig.jinit_4(this, abeClientInformation, transformInfoInterface, name, type)
        OverrideStoreTransformInfoObjectConfig.jfields(this)
        JR.send(this, "jm_setDocument_1", JR.send(this, "jm_generate_1", JR.send(this, "jm_toXmlDoc_0")))
    invisible(this)
}
OverrideStoreTransformInfoObjectConfig.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(OverrideStoreTransformInfoObjectConfig.jclass); OverrideStoreTransformInfoObjectConfig.jinit_4(this, jp1, jp2, jp3, jp4); this }

OverrideStoreTransformInfoObjectConfig.jvm_generate_1 <- function(this, objectConfigDocument) {
        newObjectConfigDocument <- JR.sendSuper(OverrideStoreTransformInfoObjectConfig.jclass, this, "jm_generate_1", objectConfigDocument)
        return(newObjectConfigDocument)
}
JR.defineMethod(OverrideStoreTransformInfoObjectConfig.jclass, "jm_generate_1", OverrideStoreTransformInfoObjectConfig.jvm_generate_1)



