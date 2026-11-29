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
# package org.allbinary.business.context.modules.storefronts

BasicStoreFrontsEntity.jclass <- JR.newClass("BasicStoreFrontsEntity", function() InitSql.jclass, function() list(),
    list(logUtil = NULL, tableName = NULL), FALSE)
BasicStoreFrontsEntity.jclinitDone <- FALSE
BasicStoreFrontsEntity.jclinit <- function() {
    if (!BasicStoreFrontsEntity.jclinitDone) {
        BasicStoreFrontsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicStoreFrontsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "storefronts"
    invisible(NULL)
}

BasicStoreFrontsEntity.jinit_0 <- function(this) {
        InitSql.jinit_1(this, UserDbInitInfo.jnew_0())
        BasicStoreFrontsEntity.jfields(this)
        JR.send(this, "jm_setTable_1", this$tableName)
    invisible(this)
}
BasicStoreFrontsEntity.jnew_0 <- function() { this <- JR.newObject(BasicStoreFrontsEntity.jclass); BasicStoreFrontsEntity.jinit_0(this); this }

BasicStoreFrontsEntity.jvm_getStoreFrontInterface_1 <- function(this, name) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), name)
        storeHashMap <- JR.sendSuper(BasicStoreFrontsEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (is.null(storeHashMap)) {
            JR.throw(Exception.jnew_1(JR.concat("No Such Store: ", JR.str(name))))
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("StoreFront: ", JR.str(JR.toString(storeHashMap))), this, "getStore()")
        }
        return(BasicStoreFront.jnew_1(storeHashMap))
}
JR.defineMethod(BasicStoreFrontsEntity.jclass, "jm_getStoreFrontInterface_1", BasicStoreFrontsEntity.jvm_getStoreFrontInterface_1)



