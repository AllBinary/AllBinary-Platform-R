# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.env

RuntimeEnvironmentVariables.jclass <- JR.newClass("RuntimeEnvironmentVariables", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
RuntimeEnvironmentVariables.jclinitDone <- FALSE
RuntimeEnvironmentVariables.jclinit <- function() {
    if (!RuntimeEnvironmentVariables.jclinitDone) {
        RuntimeEnvironmentVariables.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RuntimeEnvironmentVariables.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

RuntimeEnvironmentVariables.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RuntimeEnvironmentVariables.jfields(this)
    invisible(this)
}
RuntimeEnvironmentVariables.jnew_0 <- function() { this <- JR.newObject(RuntimeEnvironmentVariables.jclass); RuntimeEnvironmentVariables.jinit_0(this); this }

RuntimeEnvironmentVariables.jvm_getTest1_0 <- function(this) {
        return(System.jm_getProperty_1("java.java.home"))
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getTest1_0", RuntimeEnvironmentVariables.jvm_getTest1_0)

RuntimeEnvironmentVariables.jvm_getVariable_1 <- function(this, var) {
        environmentVariables <- JR.send(this, "jm_get_0")
        return(JR.send(environmentVariables, "jm_getProperty_1", var))
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getVariable_1", RuntimeEnvironmentVariables.jvm_getVariable_1)

RuntimeEnvironmentVariables.jvm_get_0 <- function(this) {
        jcaught1 <- tryCatch({
            process <- NULL
            environmentVariables <- Properties.jnew_0()
            operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
            osName <- JR.send(operatingSystemInterface, "jm_getName_0")
            linuxCommand <- "env"
            windowsCommand <- "cmd.exe /c set"
            solarisCommand <- linuxCommand
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            if (JR.compareTo(osName, JR.get(operatingSystems, "LINUX")) == 0) {
                process <- JR.send(Runtime.jm_getRuntime_0(), "jm_exec_1", linuxCommand)
            } else if (JR.indexOf(osName, JR.get(operatingSystems, "WINDOWS")) >= 0) {
                process <- JR.send(Runtime.jm_getRuntime_0(), "jm_exec_1", windowsCommand)
            } else if (JR.compareTo(osName, JR.get(operatingSystems, "SOLARIS")) == 0) {
                process <- JR.send(Runtime.jm_getRuntime_0(), "jm_exec_1", solarisCommand)
            } else {
                JR.throw(Exception.jnew_0())
            }
            processInputStreamReader <- InputStreamReader.jnew_1(JR.send(process, "jm_getInputStream_0"))
            bufferedReader <- BufferedReader.jnew_1(processInputStreamReader)
            keyValuePair <- NULL
            while (!is.null(({ jvalue <- JR.send(bufferedReader, "jm_readLine_0"); keyValuePair <- jvalue; jvalue }))) {
                index <- JR.indexOf(keyValuePair, utf8ToInt("="))
                key <- JR.substring(keyValuePair, 0, index)
                value <- JR.substring(keyValuePair, JR.i32(index + 1))
                JR.send(environmentVariables, "jm_put_2", key, value)
            }
            return(environmentVariables)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "get()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_get_0", RuntimeEnvironmentVariables.jvm_get_0)

RuntimeEnvironmentVariables.jvm_getTempDir_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(System.jm_getProperty_1("java.io.tmpdir"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getTempDir()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getTempDir_0", RuntimeEnvironmentVariables.jvm_getTempDir_0)

RuntimeEnvironmentVariables.jvm_getLibraryPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(System.jm_getProperty_1("java.library.path"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getLibraryPath()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getLibraryPath_0", RuntimeEnvironmentVariables.jvm_getLibraryPath_0)

RuntimeEnvironmentVariables.jvm_getClassPath_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(System.jm_getProperty_1("java.class.path"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getClassPath()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getClassPath_0", RuntimeEnvironmentVariables.jvm_getClassPath_0)

RuntimeEnvironmentVariables.jvm_updateLibraryPath_1 <- function(this, libPath) {
        jcaught1 <- tryCatch({
            existingPath <- JR.send(this, "jm_getLibraryPath_0")
            System.jm_setProperty_2("java.library.path", JR.concat(JR.str(JR.concat(JR.str(libPath), ":")), JR.str(existingPath)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "updateLibraryPath()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_updateLibraryPath_1", RuntimeEnvironmentVariables.jvm_updateLibraryPath_1)

RuntimeEnvironmentVariables.jvm_getUserHome_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(System.jm_getProperty_1("user.home"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getUserHome()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getUserHome_0", RuntimeEnvironmentVariables.jvm_getUserHome_0)

RuntimeEnvironmentVariables.jvm_getUserDir_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(System.jm_getProperty_1("user.dir"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getUserDir()", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_getUserDir_0", RuntimeEnvironmentVariables.jvm_getUserDir_0)

RuntimeEnvironmentVariables.jvm_set_0 <- function(this) {
        jcaught1 <- tryCatch({
            invisible(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "get()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_set_0", RuntimeEnvironmentVariables.jvm_set_0)

RuntimeEnvironmentVariables.jvm_setVariable_2 <- function(this, var, val) {
        jcaught1 <- tryCatch({
            process <- NULL
            operatingSystemInterface <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
            operatingSystems <- OperatingSystems.jm_getInstance_0()
            osName <- JR.send(operatingSystemInterface, "jm_getName_0")
            windowsCommand <- JR.concat(JR.str(JR.concat(JR.str(JR.concat("cmd.exe /c set", JR.str(var))), "=")), JR.str(val))
            if (JR.compareTo(osName, JR.get(operatingSystems, "LINUX")) == 0) {
                JR.throw(Exception.jnew_0())
            } else if (JR.indexOf(osName, JR.get(operatingSystems, "WINDOWS")) >= 0) {
                process <- JR.send(Runtime.jm_getRuntime_0(), "jm_exec_1", windowsCommand)
            } else if (JR.compareTo(osName, JR.get(operatingSystems, "SOLARIS")) == 0) {
                JR.throw(Exception.jnew_0())
            } else {
                JR.throw(Exception.jnew_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "OSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setVariable()", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RuntimeEnvironmentVariables.jclass, "jm_setVariable_2", RuntimeEnvironmentVariables.jvm_setVariable_2)



