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
# package org.allbinary.game.resource

FeatureResourceInitializationUtil.jclass <- JR.newClass("FeatureResourceInitializationUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
FeatureResourceInitializationUtil.jcell_instance <- NULL
FeatureResourceInitializationUtil.jclinitDone <- FALSE
FeatureResourceInitializationUtil.jclinit <- function() {
    if (!FeatureResourceInitializationUtil.jclinitDone) {
        FeatureResourceInitializationUtil.jclinitDone <<- TRUE
        FeatureResourceInitializationUtil.jcell_instance <<- FeatureResourceInitializationUtil.jnew_0()
    }
    invisible(NULL)
}
FeatureResourceInitializationUtil.jstatic_instance <- function() { FeatureResourceInitializationUtil.jclinit(); FeatureResourceInitializationUtil.jcell_instance }
FeatureResourceInitializationUtil.jsetstatic_instance <- function(jvalue) { FeatureResourceInitializationUtil.jclinit(); FeatureResourceInitializationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

FeatureResourceInitializationUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
FeatureResourceInitializationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FeatureResourceInitializationUtil.jfields(this)
    invisible(this)
}
FeatureResourceInitializationUtil.jnew_0 <- function() { this <- JR.newObject(FeatureResourceInitializationUtil.jclass); FeatureResourceInitializationUtil.jinit_0(this); this }

FeatureResourceInitializationUtil.jm_getInstance_0 <- function() {
        return(FeatureResourceInitializationUtil.jstatic_instance())
}

FeatureResourceInitializationUtil.jvm_init_1 <- function(this, level) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "INIT"))
        featuredResourceFactory <- FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0()
        JR.send(featuredResourceFactory, "jm_init_1", level)
        JR.send(FeaturedResourceRelativeRelationshipFactory.jm_getInstance_0(), "jm_init_1", level)
}
JR.defineMethod(FeatureResourceInitializationUtil.jclass, "jm_init_1", FeatureResourceInitializationUtil.jvm_init_1)



