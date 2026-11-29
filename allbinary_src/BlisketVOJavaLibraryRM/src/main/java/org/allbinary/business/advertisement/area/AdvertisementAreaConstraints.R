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
# package org.allbinary.business.advertisement.area

AdvertisementAreaConstraints.jclass <- JR.newClass("AdvertisementAreaConstraints", function() JObject.jclass, function() list(AdvertisementAreaConstraintsInterface.jclass),
    list(displayInBrowserContraintsInterface = NULL, twoDimensionConstraintsInterface = NULL), FALSE)
AdvertisementAreaConstraints.jclinitDone <- FALSE
AdvertisementAreaConstraints.jclinit <- function() {
    if (!AdvertisementAreaConstraints.jclinitDone) {
        AdvertisementAreaConstraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementAreaConstraints.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvertisementAreaConstraints.jinit_1 <- function(this, document) {
    JObject.jinit_0(this)
    AdvertisementAreaConstraints.jfields(this)
        node <- DomSearchHelper.jm_getNode_2(JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME"), JR.send(document, "jm_getChildNodes_0"))
        this$displayInBrowserContraintsInterface <- DisplayInBrowserContraints.jnew_1(node)
        this$twoDimensionConstraintsInterface <- TwoDimensionalConstraint.jnew_1(node)
    invisible(this)
}
AdvertisementAreaConstraints.jnew_1 <- function(jp1) { this <- JR.newObject(AdvertisementAreaConstraints.jclass); AdvertisementAreaConstraints.jinit_1(this, jp1); this }

AdvertisementAreaConstraints.jvm_setDisplayInBrowserContraints_1 <- function(this, displayInBrowserContraintsInterface) {
        this$displayInBrowserContraintsInterface <- displayInBrowserContraintsInterface
}
JR.defineMethod(AdvertisementAreaConstraints.jclass, "jm_setDisplayInBrowserContraints_1", AdvertisementAreaConstraints.jvm_setDisplayInBrowserContraints_1)

AdvertisementAreaConstraints.jvm_getTwoDimensionContraints_1 <- function(this, twoDimensionConstraintsInterface) {
        this$twoDimensionConstraintsInterface <- twoDimensionConstraintsInterface
}
JR.defineMethod(AdvertisementAreaConstraints.jclass, "jm_getTwoDimensionContraints_1", AdvertisementAreaConstraints.jvm_getTwoDimensionContraints_1)

AdvertisementAreaConstraints.jvm_getDisplayInBrowserContraints_0 <- function(this) {
        return(this$displayInBrowserContraintsInterface)
}
JR.defineMethod(AdvertisementAreaConstraints.jclass, "jm_getDisplayInBrowserContraints_0", AdvertisementAreaConstraints.jvm_getDisplayInBrowserContraints_0)

AdvertisementAreaConstraints.jvm_getTwoDimensionContraints_0 <- function(this) {
        return(this$twoDimensionConstraintsInterface)
}
JR.defineMethod(AdvertisementAreaConstraints.jclass, "jm_getTwoDimensionContraints_0", AdvertisementAreaConstraints.jvm_getTwoDimensionContraints_0)



