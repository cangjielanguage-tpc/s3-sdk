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
 * @date: 2023-11-17
 */
@Test
public class S3MultiValueMapTest {
    @TestCase
    public func test1(): Unit {
        println("===== S3MultiValueMapTest.test1")
        let valueMap = S3MultiValueMap<String, String>.create()
        valueMap.addAll("a", ArrayList<String>(["A1", "A2"]))
        @Expect(valueMap.contains("a"), true)
        @Expect(valueMap.size, 1)
        @Expect(valueMap.keys().size, 1)
        valueMap.set("b", "B")
        println(valueMap.toString())
        valueMap.remove("a")
        valueMap.removeAll(ArrayList<String>(["b", "c"]))
        @Expect(valueMap.size, 0)
        valueMap.clear()
    }
}
