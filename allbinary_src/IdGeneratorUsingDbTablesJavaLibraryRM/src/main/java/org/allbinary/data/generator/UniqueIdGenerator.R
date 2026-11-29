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
# package org.allbinary.data.generator

UniqueIdGenerator.jclass <- JR.newClass("UniqueIdGenerator", function() JObject.jclass, function() list(IdGeneratorInterface.jclass),
    list(logUtil = NULL, idGeneratorEntity = NULL, name = NULL), FALSE)
UniqueIdGenerator.jcell_EXT <- NULL
UniqueIdGenerator.jclinitDone <- FALSE
UniqueIdGenerator.jclinit <- function() {
    if (!UniqueIdGenerator.jclinitDone) {
        UniqueIdGenerator.jclinitDone <<- TRUE
        UniqueIdGenerator.jcell_EXT <<- ".unq"
    }
    invisible(NULL)
}
UniqueIdGenerator.jstatic_EXT <- function() { UniqueIdGenerator.jclinit(); UniqueIdGenerator.jcell_EXT }
UniqueIdGenerator.jsetstatic_EXT <- function(jvalue) { UniqueIdGenerator.jclinit(); UniqueIdGenerator.jcell_EXT <<- jvalue; invisible(jvalue) }

UniqueIdGenerator.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UniqueIdGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UniqueIdGenerator.jfields(this)
        this$idGeneratorEntity <- IdGeneratorEntityFactory.jm_getInstance_0()
    invisible(this)
}
UniqueIdGenerator.jnew_0 <- function() { this <- JR.newObject(UniqueIdGenerator.jclass); UniqueIdGenerator.jinit_0(this); this }

UniqueIdGenerator.jvm_initialize_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            vector <- BasicArrayListD.jnew_0()
            JR.send(vector, "jm_add_1", this$name)
            JR.send(vector, "jm_add_1", JR.toString(Long.jm_valueOf_1(value)))
            JR.send(this$idGeneratorEntity, "jm_insert_1", vector)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "initialize", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_initialize_1", UniqueIdGenerator.jvm_initialize_1)

UniqueIdGenerator.jvm_setFile_2 <- function(this, filePathName, name) {
        this$name <- name
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_setFile_2", UniqueIdGenerator.jvm_setFile_2)

UniqueIdGenerator.jvm_getNext_0 <- function(this) {
        jcaught1 <- tryCatch({
            idLong <- JR.send(this$idGeneratorEntity, "jm_get_1", this$name)
            newValue <- Long.jm_valueOf_1(JR.i64(JR.send(idLong, "jm_longValue_0") + 1))
            JR.send(this$idGeneratorEntity, "jm_update_2", this$name, newValue)
            return(JR.toString(idLong))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "IDLOGGING"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getNext", e)
            }
            return("Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UniqueIdGenerator.jclass, "jm_getNext_0", UniqueIdGenerator.jvm_getNext_0)



