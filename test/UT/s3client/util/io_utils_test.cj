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

package s3client.util

/*
 *
 * @author: wangwb
 * @date: 2023-11-23
 */
@Test
public class IOUtilsTest {
    @TestCase
    public func test1(): Unit {
        let text = """
line 1
line 2
"""
        let bas1 = ByteArrayStream()
        bas1.write(text.toArray())
        IOUtils.copyToBytes(bas1)

        let bas2 = ByteArrayStream()
        bas2.write(text.toArray())
        println(IOUtils.copyToString(bas2))

        let bas3 = ByteArrayStream()
        bas3.write(text.toArray())
        println(IOUtils.readLines(bas3))
    }
}
