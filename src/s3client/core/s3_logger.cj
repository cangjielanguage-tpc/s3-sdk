/*
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package s3client.core

/*
 *
 * @author: wangwb
 * @date: 2023-10-31
 */
public class S3LoggerFactory {
    public static var DEFAULT_LOG_LEVEL: LogLevel = LogLevel.INFO

    public static func getLogger(name: String, level!: LogLevel = DEFAULT_LOG_LEVEL): S3Logger {
        // Process.current.stdOut 应该和 Console.stdOut 差不多, 除非以后可以支持设置 Process.current.stdOut
        let delegate = SimpleLogger("", level, Console.stdOut) // 把name设为 "" 为了方便日志输出的对齐, [CANGJIE]0.49.2上可以
        let logger: S3Logger = DefaultS3Logger(name, delegate)
        return logger
    }
}

public interface S3Logger <: Logger {
    // --- 标准库 Logger 接口
    func trace(msg: String): Unit {
        log(LogLevel.TRACE, msg)
    }
    func debug(msg: String): Unit {
        log(LogLevel.DEBUG, msg)
    }
    func info(msg: String): Unit {
        log(LogLevel.INFO, msg)
    }
    func warn(msg: String): Unit {
        log(LogLevel.WARN, msg)
    }
    func error(msg: String): Unit {
        log(LogLevel.ERROR, msg)
    }
    func log(level: LogLevel, msg: String): Unit {
        log(level) {=> msg}
    }
    // ---

    func isEnabled(level: LogLevel): Bool
    func log(level: LogLevel, ex: ?Exception, msg: ?() -> String): Unit
    func log(level: LogLevel, msg: () -> String): Unit {
        log(level, None, msg)
    }

    func isTraceEnabled(): Bool {
        return isEnabled(LogLevel.TRACE)
    }
    func trace(msg_fn: () -> String): Unit {
        log(LogLevel.TRACE, None, msg_fn)
    }
    func trace(ex: Exception): Unit {
        log(LogLevel.TRACE, ex, None)
    }
    func trace(ex: Exception, msg_fn: ?() -> String): Unit {
        log(LogLevel.TRACE, ex, msg_fn)
    }

    func isDebugEnabled(): Bool {
        return isEnabled(LogLevel.DEBUG)
    }
    func debug(msg_fn: () -> String): Unit {
        log(LogLevel.DEBUG, None, msg_fn)
    }
    func debug(ex: Exception): Unit {
        log(LogLevel.DEBUG, ex, None)
    }
    func debug(ex: Exception, msg_fn: ?() -> String): Unit {
        log(LogLevel.DEBUG, ex, msg_fn)
    }

    func isInfoEnabled(): Bool {
        return isEnabled(LogLevel.INFO)
    }
    func info(msg_fn: () -> String): Unit {
        log(LogLevel.INFO, None, msg_fn)
    }
    func info(ex: Exception): Unit {
        log(LogLevel.INFO, ex, None)
    }
    func info(ex: Exception, msg_fn: ?() -> String): Unit {
        log(LogLevel.DEBUG, ex, msg_fn)
    }

    func isWarnEnabled(): Bool {
        return isEnabled(LogLevel.WARN)
    }
    func warn(msg_fn: () -> String): Unit {
        log(LogLevel.WARN, None, msg_fn)
    }
    func warn(ex: Exception): Unit {
        log(LogLevel.WARN, ex, None)
    }
    func warn(ex: Exception, msg_fn: ?() -> String): Unit {
        log(LogLevel.WARN, ex, msg_fn)
    }

    func isErrorEnabled(): Bool {
        return isEnabled(LogLevel.ERROR)
    }
    func error(msg_fn: () -> String): Unit {
        log(LogLevel.ERROR, None, msg_fn)
    }
    func error(ex: Exception): Unit {
        log(LogLevel.ERROR, ex, None)
    }
    func error(ex: Exception, msg_fn: ?() -> String): Unit {
        log(LogLevel.ERROR, ex, msg_fn)
    }
}

class DefaultS3Logger <: S3Logger {
    private let name: String
    private let delegate: Logger

    public init(name: String, delegate: Logger) {
        this.name = name
        this.delegate = delegate
    }

    // --- 标准库 Logger 接口
    public mut prop level: LogLevel {
        get() {
            delegate.level
        }
        set(v) {
            delegate.level = v
        }
    }

    public func setOutput(output: OutputStream): Unit {
        delegate.setOutput(output)
    }
    // --- 

    public func isEnabled(level: LogLevel): Bool {
        return this.delegate.level >= level
    }

    public func log(level: LogLevel, ex: ?Exception, msg_fn: ?() -> String): Unit {
        if (!isEnabled(level)) {
            return
        }
        var msg = match (msg_fn) {
            case Some(fn) => fn()
            case None => ""
        }
        if (let Some(ex) <- ex) {
            if (msg == "") {
                msg = ToStringUtils.exceptionToString(ex)
            } else {
                msg = msg + IOUtils.LINE_SEPARATOR + ToStringUtils.exceptionToString(ex)
            }
        }
        if (let Some(context) <- S3RequestContext.current()) {
            msg = "<${context.id}, ${context.action}> " + msg
        }
        // level 最长是5
        msg = StringUtils.repeat(" ", 5 - level.toString().size) + "[${name}] " + msg
        delegate.log(level, msg)
    }
}
