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

from std import unittest.*
from std import unittest.testmacro.*

/*
 *
 * @author: wangwb
 * @date: 2023-11-17
 */
@Test
public class DigestUtilsTest {
    @TestCase
    public func test1(): Unit {
        let hex = DigestUtils.digestAsHex(ALGO_HMAC_SHA256("oldsix".toArray()), "This is old six".toArray())
        println(hex)
        @Expect(hex, "0144c8325e1b2547869b9f7e83ea8b46a2351c94a57cfe2dc3b28603a3747a70")

        DigestUtils.digestAsHex(ALGO_HMAC_SHA1("oldsix".toArray()), "This is old six".toArray())
        DigestUtils.digestAsHex(ALGO_HMAC_MD5("oldsix".toArray()), "This is old six".toArray())

        DigestUtils.digestAsHex(ALGO_SHA256, "This is old six".toArray())
        DigestUtils.digestAsHex(ALGO_SHA1, "This is old six".toArray())
        DigestUtils.digestAsHex(ALGO_MD5, "This is old six".toArray())

        println(ALGO_HMAC_SHA256("oldsix".toArray()))
        println(ALGO_HMAC_SHA1("oldsix".toArray()))
        println(ALGO_HMAC_MD5("oldsix".toArray()))
        println(ALGO_SHA256)
        println(ALGO_SHA1)
        println(ALGO_MD5)
    }
}
