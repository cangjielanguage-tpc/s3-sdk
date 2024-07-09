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
 * @date: 2023-11-24
 */
@Test
public class S3FutureTest {
    @TestCase
    public func test1(): Unit {
        println("0. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
        let result = S3Future<String>.sync() {
            println("1sync. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            return "Old Six"
        }.thenAsync<String>() {
            str =>
            println("2async. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            sleep(1 * Duration.second)
            return "老六 (${str})"
        }.thenAsync<Unit>() {
            str =>
            println("3async. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            sleep(1 * Duration.second)
            println(str)
        }.thenAsync<String>() {
            _, ex =>
            println("ex??? => ${ex}")
            println("4async. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            return "New Old Six"
        }.then<Unit>() {
            str =>
            println("5sync. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            println(str)
        }
        sleep(Duration.second * 5)
    }

    @TestCase
    public func test2(): Unit {
        try {
            println("0. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
            let result = S3Future<String>.sync() {
                println("1. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
                return "Old Six"
            }.thenAsync<String>(
                {
                    str, ex => match (ex) {
                        case Some(_ex) =>
                            println("Catch exception: ${ex}")
                            return "error"
                        case None =>
                            println("2. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
                            throw UnsupportedException("123")
                    }
                }
            ).thenAsync<Unit>() {
                str =>
                println("3. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
                println(str)
                throw UnsupportedException("456")
            }.thenAsync<String>() {
                _ =>
                println("4. ${Thread.currentThread.id} | ${Thread.currentThread.name}")
                return "New Old Six"
            }.get()
            println(result)
        } catch (ex: Exception) {
            return
        }
        throw IllegalStateException("Expect exception")
    }
}
