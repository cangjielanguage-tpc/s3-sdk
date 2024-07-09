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
@Test
public class S3LoggerTest {
    @TestCase
    public func test1(): Unit {
        println(S3LoggerFactory.DEFAULT_LOG_LEVEL)
        S3LoggerFactory.DEFAULT_LOG_LEVEL = LogLevel.ALL
        println(S3LoggerFactory.DEFAULT_LOG_LEVEL)

        let logger = S3LoggerFactory.getLogger("test")

        logger.trace() {"This is trace"}
        logger.debug() {"This is debug"}
        logger.info() {"This is info"}
        logger.warn() {"This is warn"}
        logger.error() {"This is error"}

        let ex = NoneValueException()
        logger.trace(ex)
        logger.debug(ex)
        logger.info(ex)
        logger.warn(ex)
        logger.error(ex)

        logger.trace(ex, {=> "This is trace"})
        logger.debug(ex, {=> "This is debug"})
        logger.info(ex, {=> "This is info"})
        logger.warn(ex, {=> "This is warn"})
        logger.error(ex, {=> "This is error"})

        logger.trace("This is trace")
        logger.debug("This is debug")
        logger.info("This is info")
        logger.warn("This is warn")
        logger.error("This is error")

        println(logger.isTraceEnabled())
        println(logger.isDebugEnabled())
        println(logger.isInfoEnabled())
        println(logger.isWarnEnabled())
        println(logger.isErrorEnabled())

        let logger2 = S3LoggerFactory.getLogger("six", level: LogLevel.ERROR)
        logger2.error() {"error level: error"}
        logger2.info() {"error level: info"}
        logger2.level = LogLevel.INFO
        logger2.info() {"info level: info"}
        logger2.setOutput(Console.stdOut)
    }
}
