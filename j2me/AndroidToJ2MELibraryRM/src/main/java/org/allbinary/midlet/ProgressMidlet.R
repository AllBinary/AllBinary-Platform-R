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
# package org.allbinary.midlet

#AndroidToJ2ME
ProgressMidlet.jclass <- JR.newClass("ProgressMidlet", function() AllBinaryMidlet.jclass, function() list(),
    list(abeClientInformation = NULL), FALSE)
ProgressMidlet.jclinitDone <- FALSE
ProgressMidlet.jclinit <- function() {
    if (!ProgressMidlet.jclinitDone) {
        ProgressMidlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProgressMidlet.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ProgressMidlet.jinit_1 <- function(this, clientInformationFactory) {
    AllBinaryMidlet.jinit_0(this)
    ProgressMidlet.jfields(this)
        JR.send(Globals.jm_getInstance_0(), "jm_init_2", JR.send(TsUtil.jm_getInstance_0(), "jm_getClassClassLoader_1", this), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this, "jm_preInit_0")
        this$abeClientInformation <- JR.send(clientInformationFactory, "jm_getInstance_0")
    invisible(this)
}
ProgressMidlet.jnew_1 <- function(jp1) { this <- JR.newObject(ProgressMidlet.jclass); ProgressMidlet.jinit_1(this, jp1); this }

ProgressMidlet.jvm_preInit_0 <- function(this) {
}
JR.defineMethod(ProgressMidlet.jclass, "jm_preInit_0", ProgressMidlet.jvm_preInit_0)

ProgressMidlet.jvm_exitProgress_1 <- function(this, isProgress) {
        processor <- JR.send(MidletExitProcessorFactory.jm_getInstance_0(), "jm_getExitInstance_1", this)
        jcaught1 <- tryCatch({
            primaryThreadPool <- PrimaryThreadPool.jm_getInstance_0()
            runnable <- ExitRunnable.jnew_3(this, processor, isProgress)
            JR.send(primaryThreadPool, "jm_runTask_1", runnable)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "exit", e)
            jcaught2 <- tryCatch({
                JR.send(processor, "jm_process_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e2 <- jcaught2
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "exit", e)
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ProgressMidlet.jclass, "jm_exitProgress_1", ProgressMidlet.jvm_exitProgress_1)



