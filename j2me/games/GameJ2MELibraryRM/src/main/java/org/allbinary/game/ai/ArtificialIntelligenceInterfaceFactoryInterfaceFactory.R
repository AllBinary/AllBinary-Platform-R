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
# package org.allbinary.game.ai

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclass <- JR.newClass("ArtificialIntelligenceInterfaceFactoryInterfaceFactory", function() JObject.jclass, function() list(),
    list(list = NULL), FALSE)
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON <- NULL
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitDone <- FALSE
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit <- function() {
    if (!ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitDone) {
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinitDone <<- TRUE
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON <<- ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON <- function() { ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit(); ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON }
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jsetstatic_SINGLETON <- function(jvalue) { ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit(); ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jfields <- function(this) {
    this$list <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    invisible(NULL)
}
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jfields(this)
    invisible(this)
}
ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclass); ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jinit_0(this); this }

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_clear_0 <- function(this) {
        this$list <- BasicArrayListD.jnew_0()
}
JR.defineMethod(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclass, "jm_clear_0", ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_clear_0)

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0 <- function() {
        return(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jstatic_SINGLETON())
}

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_getInstanceFromCollection_1 <- function(this, hashtable) {
        typeInteger <- JR.send(hashtable, "jm_get_1", BasicAI.jstatic_ID())
        type <- JR.send(typeInteger, "jm_intValue_0")
        artificialIntelligenceInterfaceFactoryInterface <- JR.aget(JR.get(this$list, "objectArray"), JR.i32(type - 1))
        return(artificialIntelligenceInterfaceFactoryInterface)
}
JR.defineMethod(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclass, "jm_getInstanceFromCollection_1", ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_getInstanceFromCollection_1)

ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_add_1 <- function(this, artificialIntelligenceInterfaceFactoryInterface) {
        JR.send(this$list, "jm_add_1", artificialIntelligenceInterfaceFactoryInterface)
}
JR.defineMethod(ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclass, "jm_add_1", ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jvm_add_1)



