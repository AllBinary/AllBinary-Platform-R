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
# package org.allbinary.game.displayable.canvas

DemoLimitedCommandTextItemArrayFactory.jclass <- JR.newClass("DemoLimitedCommandTextItemArrayFactory", function() JObject.jclass, function() list(),
    list(commandTextItemArrayFactory = NULL), FALSE)
DemoLimitedCommandTextItemArrayFactory.jcell_instance <- NULL
DemoLimitedCommandTextItemArrayFactory.jclinitDone <- FALSE
DemoLimitedCommandTextItemArrayFactory.jclinit <- function() {
    if (!DemoLimitedCommandTextItemArrayFactory.jclinitDone) {
        DemoLimitedCommandTextItemArrayFactory.jclinitDone <<- TRUE
        DemoLimitedCommandTextItemArrayFactory.jcell_instance <<- DemoLimitedCommandTextItemArrayFactory.jnew_0()
    }
    invisible(NULL)
}
DemoLimitedCommandTextItemArrayFactory.jstatic_instance <- function() { DemoLimitedCommandTextItemArrayFactory.jclinit(); DemoLimitedCommandTextItemArrayFactory.jcell_instance }
DemoLimitedCommandTextItemArrayFactory.jsetstatic_instance <- function(jvalue) { DemoLimitedCommandTextItemArrayFactory.jclinit(); DemoLimitedCommandTextItemArrayFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DemoLimitedCommandTextItemArrayFactory.jfields <- function(this) {
    this$commandTextItemArrayFactory <- CommandTextItemArrayFactory.jnew_1(LimitCommandsVisitor.jnew_0())
    invisible(NULL)
}
DemoLimitedCommandTextItemArrayFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DemoLimitedCommandTextItemArrayFactory.jfields(this)
    invisible(this)
}
DemoLimitedCommandTextItemArrayFactory.jnew_0 <- function() { this <- JR.newObject(DemoLimitedCommandTextItemArrayFactory.jclass); DemoLimitedCommandTextItemArrayFactory.jinit_0(this); this }

DemoLimitedCommandTextItemArrayFactory.jm_getInstance_0 <- function() {
        return(DemoLimitedCommandTextItemArrayFactory.jstatic_instance())
}

DemoLimitedCommandTextItemArrayFactory.jvm_getCommandTextItemArrayFactory_0 <- function(this) {
        return(this$commandTextItemArrayFactory)
}
JR.defineMethod(DemoLimitedCommandTextItemArrayFactory.jclass, "jm_getCommandTextItemArrayFactory_0", DemoLimitedCommandTextItemArrayFactory.jvm_getCommandTextItemArrayFactory_0)



