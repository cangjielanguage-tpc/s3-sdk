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
 * @date: 2024-01-12
 */
@Test
public class StringUtilsTest {
    @TestCase
    public func test1(): Unit {
        let bytes = StringUtils.toByteArray("oldsix")
        @Expect("oldsix", StringUtils.toString(bytes))

        @Expect("OLDSIX", StringUtils.toUpperCase("oldsix"))

        println(StringUtils.toCharArray("oldsix"))

        // @Expect("A_B", StringUtils.toUnderscore("a.b"))
        // @Expect("AA_BB", StringUtils.toUnderscore("aaBb"))
        // @Expect("A_BB_CC", StringUtils.toUnderscore("a.bbCc"))
        // @Expect("A_B_C", StringUtils.toUnderscore("a-b-c"))

        @Expect("", StringUtils.repeat("a", 0))
        @Expect("a", StringUtils.repeat("a", 1))
        @Expect("aaa", StringUtils.repeat("a", 3))

        let map = HashMap<String, String>([("a", "A"), ("b", "B")])
        println(ToStringUtils.mapToString(map))
    }
}
