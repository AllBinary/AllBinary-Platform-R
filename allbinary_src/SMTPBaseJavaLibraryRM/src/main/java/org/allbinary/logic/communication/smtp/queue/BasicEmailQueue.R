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
# package org.allbinary.logic.communication.smtp.queue

BasicEmailQueue.jclass <- JR.newClass("BasicEmailQueue", function() BasicQueue.jclass, function() list(EmailQueueInterface.jclass),
    list(logUtil = NULL), FALSE)
BasicEmailQueue.jcell_instance <- NULL
BasicEmailQueue.jcell_basicEmailQueue <- NULL
BasicEmailQueue.jclinitDone <- FALSE
BasicEmailQueue.jclinit <- function() {
    if (!BasicEmailQueue.jclinitDone) {
        BasicEmailQueue.jclinitDone <<- TRUE
        BasicEmailQueue.jcell_instance <<- BasicEmailQueue.jnew_0()
    }
    invisible(NULL)
}
BasicEmailQueue.jstatic_instance <- function() { BasicEmailQueue.jclinit(); BasicEmailQueue.jcell_instance }
BasicEmailQueue.jsetstatic_instance <- function(jvalue) { BasicEmailQueue.jclinit(); BasicEmailQueue.jcell_instance <<- jvalue; invisible(jvalue) }
BasicEmailQueue.jstatic_basicEmailQueue <- function() { BasicEmailQueue.jclinit(); BasicEmailQueue.jcell_basicEmailQueue }
BasicEmailQueue.jsetstatic_basicEmailQueue <- function(jvalue) { BasicEmailQueue.jclinit(); BasicEmailQueue.jcell_basicEmailQueue <<- jvalue; invisible(jvalue) }

BasicEmailQueue.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

BasicEmailQueue.jinit_0 <- function(this) {
    BasicQueue.jinit_0(this)
    BasicEmailQueue.jfields(this)
    invisible(this)
}
BasicEmailQueue.jnew_0 <- function() { this <- JR.newObject(BasicEmailQueue.jclass); BasicEmailQueue.jinit_0(this); this }

BasicEmailQueue.jm_getInstance_0 <- function() {
        if (is.null(BasicEmailQueue.jstatic_basicEmailQueue())) {
            BasicEmailQueue.jsetstatic_basicEmailQueue(BasicEmailQueue.jnew_0())
        }
        return(BasicEmailQueue.jstatic_basicEmailQueue())
}

BasicEmailQueue.jvm_offer_1 <- function(this, emailInterface) {
        JR.send(this, "jm_offer_1", emailInterface)
        JR.send(this, "jm_post_1", emailInterface)
        return(TRUE)
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_offer_1", BasicEmailQueue.jvm_offer_1)

BasicEmailQueue.jvm_remove_1 <- function(this, emailInterface) {
        JR.send(this, "jm_remove_1", emailInterface)
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_remove_1", BasicEmailQueue.jvm_remove_1)

BasicEmailQueue.jvm_remove_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_remove_0", BasicEmailQueue.jvm_remove_0)

BasicEmailQueue.jvm_post_1 <- function(this, emailInterface) {
        if (JR.send(this, "jm_send_1", emailInterface)) {
            JR.send(this, "jm_remove_1", emailInterface)
            JR.send(this, "jm_processAllUnsent_0")
        }
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_post_1", BasicEmailQueue.jvm_post_1)

BasicEmailQueue.jvm_processAllUnsent_0 <- function(this) {
        size <- JR.send(this$queueVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            emailInterface <- JR.send(this$queueVector, "jm_get_1", index)
            if (JR.send(this, "jm_send_1", emailInterface)) {
                JR.send(this, "jm_remove_1", emailInterface)
                JR.send(this, "jm_processAllUnsent_0")
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_processAllUnsent_0", BasicEmailQueue.jvm_processAllUnsent_0)

BasicEmailQueue.jvm_send_1 <- function(this, emailInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Sending: ", JR.str(JR.send(emailInterface, "jm_log_0"))), this, "send")
            }
            Transport.jm_send_1(JR.send(emailInterface, "jm_getMimeMessage_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Email Send Debug: ", JR.str(JR.send(emailInterface, "jm_getDebugInfo_0"))), this, "send")
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Failed Email Send Debug: ", JR.str(JR.send(emailInterface, "jm_getDebugInfo_0"))), this, "send", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicEmailQueue.jclass, "jm_send_1", BasicEmailQueue.jvm_send_1)



