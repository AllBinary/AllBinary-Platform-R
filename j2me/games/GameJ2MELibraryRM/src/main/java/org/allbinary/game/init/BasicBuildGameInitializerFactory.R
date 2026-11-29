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
# package org.allbinary.game.init

BasicBuildGameInitializerFactory.jclass <- JR.newClass("BasicBuildGameInitializerFactory", function() JObject.jclass, function() list(GameInitializationInterfaceFactoryInterface.jclass),
    list(), FALSE)
BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY <- NULL
BasicBuildGameInitializerFactory.jclinitDone <- FALSE
BasicBuildGameInitializerFactory.jclinit <- function() {
    if (!BasicBuildGameInitializerFactory.jclinitDone) {
        BasicBuildGameInitializerFactory.jclinitDone <<- TRUE
        BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY <<- BasicBuildGameInitializerFactory.jnew_0()
    }
    invisible(NULL)
}
BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY <- function() { BasicBuildGameInitializerFactory.jclinit(); BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY }
BasicBuildGameInitializerFactory.jsetstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY <- function(jvalue) { BasicBuildGameInitializerFactory.jclinit(); BasicBuildGameInitializerFactory.jcell_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY <<- jvalue; invisible(jvalue) }

BasicBuildGameInitializerFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicBuildGameInitializerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicBuildGameInitializerFactory.jfields(this)
    invisible(this)
}
BasicBuildGameInitializerFactory.jnew_0 <- function() { this <- JR.newObject(BasicBuildGameInitializerFactory.jclass); BasicBuildGameInitializerFactory.jinit_0(this); this }

BasicBuildGameInitializerFactory.jvm_getInstance_0 <- function(this) {
        return(BaseGameInitialization.jstatic_NULL_BASE_GAME_INITIALIZATION())
}
JR.defineMethod(BasicBuildGameInitializerFactory.jclass, "jm_getInstance_0", BasicBuildGameInitializerFactory.jvm_getInstance_0)



