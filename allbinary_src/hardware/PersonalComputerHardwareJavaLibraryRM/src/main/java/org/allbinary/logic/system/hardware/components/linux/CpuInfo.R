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
# package org.allbinary.logic.system.hardware.components.linux

CpuInfo.jclass <- JR.newClass("CpuInfo", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
CpuInfo.jcell_PROCESSOR <- NULL
CpuInfo.jcell_VENDORID <- NULL
CpuInfo.jcell_CPUFAMILY <- NULL
CpuInfo.jcell_MODEL <- NULL
CpuInfo.jcell_MODELNAME <- NULL
CpuInfo.jcell_STEPPING <- NULL
CpuInfo.jcell_CPUMHZ <- NULL
CpuInfo.jcell_CACHESIZE <- NULL
CpuInfo.jcell_FDIVBUG <- NULL
CpuInfo.jcell_HLTBUG <- NULL
CpuInfo.jcell_F00FBUG <- NULL
CpuInfo.jcell_COMABUG <- NULL
CpuInfo.jcell_FPU <- NULL
CpuInfo.jcell_FPUEXCEPTION <- NULL
CpuInfo.jcell_CPUIDLEVEL <- NULL
CpuInfo.jcell_WP <- NULL
CpuInfo.jcell_FLAGS <- NULL
CpuInfo.jcell_BOGOMIPS <- NULL
CpuInfo.jclinitDone <- FALSE
CpuInfo.jclinit <- function() {
    if (!CpuInfo.jclinitDone) {
        CpuInfo.jclinitDone <<- TRUE
        CpuInfo.jcell_PROCESSOR <<- CpuInfo.jnew_1("processor")
        CpuInfo.jcell_VENDORID <<- CpuInfo.jnew_1("vendor_id")
        CpuInfo.jcell_CPUFAMILY <<- CpuInfo.jnew_1("cpu family")
        CpuInfo.jcell_MODEL <<- CpuInfo.jnew_1("model")
        CpuInfo.jcell_MODELNAME <<- CpuInfo.jnew_1("model name")
        CpuInfo.jcell_STEPPING <<- CpuInfo.jnew_1("stepping")
        CpuInfo.jcell_CPUMHZ <<- CpuInfo.jnew_1("cpu MHz")
        CpuInfo.jcell_CACHESIZE <<- CpuInfo.jnew_1("cache size")
        CpuInfo.jcell_FDIVBUG <<- CpuInfo.jnew_1("fdiv_bug")
        CpuInfo.jcell_HLTBUG <<- CpuInfo.jnew_1("hlt_bug")
        CpuInfo.jcell_F00FBUG <<- CpuInfo.jnew_1("f00f_bug")
        CpuInfo.jcell_COMABUG <<- CpuInfo.jnew_1("coma_bug")
        CpuInfo.jcell_FPU <<- CpuInfo.jnew_1("fpu")
        CpuInfo.jcell_FPUEXCEPTION <<- CpuInfo.jnew_1("fpu_exception")
        CpuInfo.jcell_CPUIDLEVEL <<- CpuInfo.jnew_1("cache size")
        CpuInfo.jcell_WP <<- CpuInfo.jnew_1("yes")
        CpuInfo.jcell_FLAGS <<- CpuInfo.jnew_1("flags")
        CpuInfo.jcell_BOGOMIPS <<- CpuInfo.jnew_1("bogomips")
    }
    invisible(NULL)
}
CpuInfo.jstatic_PROCESSOR <- function() { CpuInfo.jclinit(); CpuInfo.jcell_PROCESSOR }
CpuInfo.jsetstatic_PROCESSOR <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_PROCESSOR <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_VENDORID <- function() { CpuInfo.jclinit(); CpuInfo.jcell_VENDORID }
CpuInfo.jsetstatic_VENDORID <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_VENDORID <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_CPUFAMILY <- function() { CpuInfo.jclinit(); CpuInfo.jcell_CPUFAMILY }
CpuInfo.jsetstatic_CPUFAMILY <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_CPUFAMILY <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_MODEL <- function() { CpuInfo.jclinit(); CpuInfo.jcell_MODEL }
CpuInfo.jsetstatic_MODEL <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_MODEL <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_MODELNAME <- function() { CpuInfo.jclinit(); CpuInfo.jcell_MODELNAME }
CpuInfo.jsetstatic_MODELNAME <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_MODELNAME <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_STEPPING <- function() { CpuInfo.jclinit(); CpuInfo.jcell_STEPPING }
CpuInfo.jsetstatic_STEPPING <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_STEPPING <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_CPUMHZ <- function() { CpuInfo.jclinit(); CpuInfo.jcell_CPUMHZ }
CpuInfo.jsetstatic_CPUMHZ <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_CPUMHZ <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_CACHESIZE <- function() { CpuInfo.jclinit(); CpuInfo.jcell_CACHESIZE }
CpuInfo.jsetstatic_CACHESIZE <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_CACHESIZE <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_FDIVBUG <- function() { CpuInfo.jclinit(); CpuInfo.jcell_FDIVBUG }
CpuInfo.jsetstatic_FDIVBUG <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_FDIVBUG <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_HLTBUG <- function() { CpuInfo.jclinit(); CpuInfo.jcell_HLTBUG }
CpuInfo.jsetstatic_HLTBUG <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_HLTBUG <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_F00FBUG <- function() { CpuInfo.jclinit(); CpuInfo.jcell_F00FBUG }
CpuInfo.jsetstatic_F00FBUG <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_F00FBUG <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_COMABUG <- function() { CpuInfo.jclinit(); CpuInfo.jcell_COMABUG }
CpuInfo.jsetstatic_COMABUG <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_COMABUG <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_FPU <- function() { CpuInfo.jclinit(); CpuInfo.jcell_FPU }
CpuInfo.jsetstatic_FPU <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_FPU <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_FPUEXCEPTION <- function() { CpuInfo.jclinit(); CpuInfo.jcell_FPUEXCEPTION }
CpuInfo.jsetstatic_FPUEXCEPTION <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_FPUEXCEPTION <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_CPUIDLEVEL <- function() { CpuInfo.jclinit(); CpuInfo.jcell_CPUIDLEVEL }
CpuInfo.jsetstatic_CPUIDLEVEL <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_CPUIDLEVEL <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_WP <- function() { CpuInfo.jclinit(); CpuInfo.jcell_WP }
CpuInfo.jsetstatic_WP <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_WP <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_FLAGS <- function() { CpuInfo.jclinit(); CpuInfo.jcell_FLAGS }
CpuInfo.jsetstatic_FLAGS <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_FLAGS <<- jvalue; invisible(jvalue) }
CpuInfo.jstatic_BOGOMIPS <- function() { CpuInfo.jclinit(); CpuInfo.jcell_BOGOMIPS }
CpuInfo.jsetstatic_BOGOMIPS <- function(jvalue) { CpuInfo.jclinit(); CpuInfo.jcell_BOGOMIPS <<- jvalue; invisible(jvalue) }

CpuInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CpuInfo.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    CpuInfo.jfields(this)
        this$name <- name
    invisible(this)
}
CpuInfo.jnew_1 <- function(jp1) { this <- JR.newObject(CpuInfo.jclass); CpuInfo.jinit_1(this, jp1); this }

CpuInfo.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(CpuInfo.jclass, "jm_toString_0", CpuInfo.jvm_toString_0)



