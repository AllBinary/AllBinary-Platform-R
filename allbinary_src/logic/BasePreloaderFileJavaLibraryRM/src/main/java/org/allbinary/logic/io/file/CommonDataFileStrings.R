# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic.io.file

CommonDataFileStrings.jclass <- JR.newClass("CommonDataFileStrings", function() JObject.jclass, function() list(),
    list(XML = NULL, j_XML = NULL, JSON = NULL, j_JSON = NULL, XSL = NULL, j_XSL = NULL, JAVA = NULL, j_JAVA = NULL, KT = NULL, j_KT = NULL, TS = NULL, j_TS = NULL, JS = NULL, j_JS = NULL, CPP = NULL, j_CPP = NULL, H = NULL, j_H = NULL, PY = NULL, j_PY = NULL, GO = NULL, j_GO = NULL, CS = NULL, j_CS = NULL, ADB = NULL, j_ADB = NULL, ADS = NULL, j_ADS = NULL, ADA = NULL, j_ADA = NULL, RUST = NULL, j_RUST = NULL, C = NULL, j_C = NULL, CSHARP = NULL, j_CSHARP = NULL, ERL = NULL, j_ERL = NULL, HS = NULL, j_HS = NULL, HX = NULL, j_HX = NULL, LUA = NULL, j_LUA = NULL, PAS = NULL, j_PAS = NULL, ML = NULL, j_ML = NULL, PL = NULL, j_PL = NULL, RB = NULL, j_RB = NULL, ZIG = NULL, j_ZIG = NULL, PM = NULL, j_PM = NULL, KTS = NULL, j_KTS = NULL, CBL = NULL, j_CBL = NULL, COB = NULL, j_COB = NULL, F90 = NULL, j_F90 = NULL, F = NULL, j_F = NULL, DART = NULL, j_DART = NULL, EX = NULL, j_EX = NULL, EXS = NULL, j_EXS = NULL, M = NULL, j_M = NULL, SWIFT = NULL, j_SWIFT = NULL, ASM = NULL, j_ASM = NULL, S = NULL, j_S = NULL, NIM = NULL, j_NIM = NULL, VALA = NULL, j_VALA = NULL, LISP = NULL, j_LISP = NULL, RKT = NULL, j_RKT = NULL, SCM = NULL, j_SCM = NULL, AS = NULL, j_AS = NULL, OBX = NULL, j_OBX = NULL, SCALA = NULL, j_SCALA = NULL, GROOVY = NULL, j_GROOVY = NULL, JL = NULL, j_JL = NULL, TCL = NULL, j_TCL = NULL, WREN = NULL, j_WREN = NULL, JANET = NULL, j_JANET = NULL, GR = NULL, j_GR = NULL, ELM = NULL, j_ELM = NULL, KOTLIN = NULL, TYPESCRIPT = NULL, JAVASCRIPT = NULL, C_PLUS_PLUS = NULL, PYTHON = NULL, C_SHARP = NULL, RUST_NAME = NULL, RUBY = NULL, PERL = NULL, OBJECT_PASCAL = NULL, OCAML = NULL, HASKELL = NULL, HAXE = NULL, ERLANG = NULL, COBOL = NULL, FORTRAN = NULL, ELIXIR = NULL, OBJECTIVE_C = NULL, RACKET = NULL, SCHEME = NULL, ACTIONSCRIPT = NULL, OBERON_PLUS = NULL, JULIA = NULL, GRAIN = NULL, CPLUSPLUS = NULL, GOLANG = NULL, CSHARP_ALIAS = NULL, C23 = NULL, PASCAL = NULL, OBJECT_PASCAL_ALIAS = NULL, OBJC = NULL, OBJECTIVE_C_ALIAS = NULL, ASSEMBLY = NULL, COMMON_LISP = NULL, OBERON = NULL, OBERON_PLUS_ALIAS = NULL, KT_SHORT_NAME = NULL, TS_SHORT_NAME = NULL, JS_SHORT_NAME = NULL, CPP_SHORT_NAME = NULL, PY_SHORT_NAME = NULL, GO_SHORT_NAME = NULL, CS_SHORT_NAME = NULL, ADA_SHORT_NAME = NULL, RUST_SHORT_NAME = NULL, LUA_SHORT_NAME = NULL, C_SHORT_NAME = NULL, ZIG_SHORT_NAME = NULL, RB_SHORT_NAME = NULL, PL_SHORT_NAME = NULL, PAS_SHORT_NAME = NULL, ML_SHORT_NAME = NULL, HS_SHORT_NAME = NULL, HX_SHORT_NAME = NULL, ERL_SHORT_NAME = NULL, CBL_SHORT_NAME = NULL, F90_SHORT_NAME = NULL, DART_SHORT_NAME = NULL, EX_SHORT_NAME = NULL, OBJC_SHORT_NAME = NULL, SWIFT_SHORT_NAME = NULL, ASM_SHORT_NAME = NULL, NIM_SHORT_NAME = NULL, VALA_SHORT_NAME = NULL, LISP_SHORT_NAME = NULL, RKT_SHORT_NAME = NULL, SCM_SHORT_NAME = NULL, AS_SHORT_NAME = NULL, OBX_SHORT_NAME = NULL, SCALA_SHORT_NAME = NULL, GROOVY_SHORT_NAME = NULL, JL_SHORT_NAME = NULL, TCL_SHORT_NAME = NULL, WREN_SHORT_NAME = NULL, JANET_SHORT_NAME = NULL, GR_SHORT_NAME = NULL, ELM_SHORT_NAME = NULL, UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
CommonDataFileStrings.jcell_instance <- NULL
CommonDataFileStrings.jclinitDone <- FALSE
CommonDataFileStrings.jclinit <- function() {
    if (!CommonDataFileStrings.jclinitDone) {
        CommonDataFileStrings.jclinitDone <<- TRUE
        CommonDataFileStrings.jcell_instance <<- CommonDataFileStrings.jnew_0()
    }
    invisible(NULL)
}
CommonDataFileStrings.jstatic_instance <- function() { CommonDataFileStrings.jclinit(); CommonDataFileStrings.jcell_instance }
CommonDataFileStrings.jsetstatic_instance <- function(jvalue) { CommonDataFileStrings.jclinit(); CommonDataFileStrings.jcell_instance <<- jvalue; invisible(jvalue) }

CommonDataFileStrings.jfields <- function(this) {
    this$XML <- "xml"
    this$j_XML <- ".xml"
    this$JSON <- "json"
    this$j_JSON <- ".json"
    this$XSL <- "xsl"
    this$j_XSL <- ".xsl"
    this$JAVA <- "java"
    this$j_JAVA <- ".java"
    this$KT <- "kt"
    this$j_KT <- ".kt"
    this$TS <- "ts"
    this$j_TS <- ".ts"
    this$JS <- "js"
    this$j_JS <- ".js"
    this$CPP <- "cpp"
    this$j_CPP <- ".cpp"
    this$H <- "h"
    this$j_H <- ".h"
    this$PY <- "py"
    this$j_PY <- ".py"
    this$GO <- "go"
    this$j_GO <- ".go"
    this$CS <- "cs"
    this$j_CS <- ".cs"
    this$ADB <- "adb"
    this$j_ADB <- ".adb"
    this$ADS <- "ads"
    this$j_ADS <- ".ads"
    this$ADA <- "ada"
    this$j_ADA <- ".ada"
    this$RUST <- "rs"
    this$j_RUST <- ".rs"
    this$C <- "c"
    this$j_C <- ".c"
    this$CSHARP <- "cs"
    this$j_CSHARP <- ".cs"
    this$ERL <- "erl"
    this$j_ERL <- ".erl"
    this$HS <- "hs"
    this$j_HS <- ".hs"
    this$HX <- "hx"
    this$j_HX <- ".hx"
    this$LUA <- "lua"
    this$j_LUA <- ".lua"
    this$PAS <- "pas"
    this$j_PAS <- ".pas"
    this$ML <- "ml"
    this$j_ML <- ".ml"
    this$PL <- "pl"
    this$j_PL <- ".pl"
    this$RB <- "rb"
    this$j_RB <- ".rb"
    this$ZIG <- "zig"
    this$j_ZIG <- ".zig"
    this$PM <- "pm"
    this$j_PM <- ".pm"
    this$KTS <- "kts"
    this$j_KTS <- ".kts"
    this$CBL <- "cbl"
    this$j_CBL <- ".cbl"
    this$COB <- "cob"
    this$j_COB <- ".cob"
    this$F90 <- "f90"
    this$j_F90 <- ".f90"
    this$F <- "f"
    this$j_F <- ".f"
    this$DART <- "dart"
    this$j_DART <- ".dart"
    this$EX <- "ex"
    this$j_EX <- ".ex"
    this$EXS <- "exs"
    this$j_EXS <- ".exs"
    this$M <- "m"
    this$j_M <- ".m"
    this$SWIFT <- "swift"
    this$j_SWIFT <- ".swift"
    this$ASM <- "asm"
    this$j_ASM <- ".asm"
    this$S <- "s"
    this$j_S <- ".s"
    this$NIM <- "nim"
    this$j_NIM <- ".nim"
    this$VALA <- "vala"
    this$j_VALA <- ".vala"
    this$LISP <- "lisp"
    this$j_LISP <- ".lisp"
    this$RKT <- "rkt"
    this$j_RKT <- ".rkt"
    this$SCM <- "scm"
    this$j_SCM <- ".scm"
    this$AS <- "as"
    this$j_AS <- ".as"
    this$OBX <- "obx"
    this$j_OBX <- ".obx"
    this$SCALA <- "scala"
    this$j_SCALA <- ".scala"
    this$GROOVY <- "groovy"
    this$j_GROOVY <- ".groovy"
    this$JL <- "jl"
    this$j_JL <- ".jl"
    this$TCL <- "tcl"
    this$j_TCL <- ".tcl"
    this$WREN <- "wren"
    this$j_WREN <- ".wren"
    this$JANET <- "janet"
    this$j_JANET <- ".janet"
    this$GR <- "gr"
    this$j_GR <- ".gr"
    this$ELM <- "elm"
    this$j_ELM <- ".elm"
    this$KOTLIN <- "kotlin"
    this$TYPESCRIPT <- "typescript"
    this$JAVASCRIPT <- "javascript"
    this$C_PLUS_PLUS <- "c++"
    this$PYTHON <- "python"
    this$C_SHARP <- "c#"
    this$RUST_NAME <- "rust"
    this$RUBY <- "ruby"
    this$PERL <- "perl"
    this$OBJECT_PASCAL <- "objectpascal"
    this$OCAML <- "ocaml"
    this$HASKELL <- "haskell"
    this$HAXE <- "haxe"
    this$ERLANG <- "erlang"
    this$COBOL <- "cobol"
    this$FORTRAN <- "fortran"
    this$ELIXIR <- "elixir"
    this$OBJECTIVE_C <- "objective-c"
    this$RACKET <- "racket"
    this$SCHEME <- "scheme"
    this$ACTIONSCRIPT <- "actionscript"
    this$OBERON_PLUS <- "oberon+"
    this$JULIA <- "julia"
    this$GRAIN <- "grain"
    this$CPLUSPLUS <- "cplusplus"
    this$GOLANG <- "golang"
    this$CSHARP_ALIAS <- "csharp"
    this$C23 <- "c23"
    this$PASCAL <- "pascal"
    this$OBJECT_PASCAL_ALIAS <- "object pascal"
    this$OBJC <- "objc"
    this$OBJECTIVE_C_ALIAS <- "objectivec"
    this$ASSEMBLY <- "assembly"
    this$COMMON_LISP <- "common lisp"
    this$OBERON <- "oberon"
    this$OBERON_PLUS_ALIAS <- "oberonplus"
    this$KT_SHORT_NAME <- "Kt"
    this$TS_SHORT_NAME <- "Ts"
    this$JS_SHORT_NAME <- "Js"
    this$CPP_SHORT_NAME <- "Cpp"
    this$PY_SHORT_NAME <- "Py"
    this$GO_SHORT_NAME <- "Go"
    this$CS_SHORT_NAME <- "Cs"
    this$ADA_SHORT_NAME <- "Ada"
    this$RUST_SHORT_NAME <- "Rust"
    this$LUA_SHORT_NAME <- "Lua"
    this$C_SHORT_NAME <- "C"
    this$ZIG_SHORT_NAME <- "Zig"
    this$RB_SHORT_NAME <- "Rb"
    this$PL_SHORT_NAME <- "Pl"
    this$PAS_SHORT_NAME <- "Pas"
    this$ML_SHORT_NAME <- "Ml"
    this$HS_SHORT_NAME <- "Hs"
    this$HX_SHORT_NAME <- "Hx"
    this$ERL_SHORT_NAME <- "Erl"
    this$CBL_SHORT_NAME <- "Cbl"
    this$F90_SHORT_NAME <- "F90"
    this$DART_SHORT_NAME <- "Dart"
    this$EX_SHORT_NAME <- "Ex"
    this$OBJC_SHORT_NAME <- "ObjC"
    this$SWIFT_SHORT_NAME <- "Swift"
    this$ASM_SHORT_NAME <- "Asm"
    this$NIM_SHORT_NAME <- "Nim"
    this$VALA_SHORT_NAME <- "Vala"
    this$LISP_SHORT_NAME <- "Lisp"
    this$RKT_SHORT_NAME <- "Rkt"
    this$SCM_SHORT_NAME <- "Scm"
    this$AS_SHORT_NAME <- "As"
    this$OBX_SHORT_NAME <- "Obx"
    this$SCALA_SHORT_NAME <- "Scala"
    this$GROOVY_SHORT_NAME <- "Groovy"
    this$JL_SHORT_NAME <- "Jl"
    this$TCL_SHORT_NAME <- "Tcl"
    this$WREN_SHORT_NAME <- "Wren"
    this$JANET_SHORT_NAME <- "Janet"
    this$GR_SHORT_NAME <- "Gr"
    this$ELM_SHORT_NAME <- "Elm"
    this$UNCRYPTED_EXTENSION <- this$XML
    this$ENCRYPTED_EXTENSION <- "abd"
    invisible(NULL)
}
CommonDataFileStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonDataFileStrings.jfields(this)
    invisible(this)
}
CommonDataFileStrings.jnew_0 <- function() { this <- JR.newObject(CommonDataFileStrings.jclass); CommonDataFileStrings.jinit_0(this); this }

CommonDataFileStrings.jm_getInstance_0 <- function() {
        return(CommonDataFileStrings.jstatic_instance())
}



