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

@Test
public class HttpClientTest {
    @TestCase
    public func test1(): Unit {
        println("===== HttpClientTest.test1")
        let client = DefaultS3HttpClient.builder().setMaxPerHost(100).setReadTimeout(Duration.second * 10).build()
        println(client.toString())
        let request = S3HttpRequest.builder() //
                    .setMethod("GET") //
                    .setBaseUrl("https://www.baidu.com") //
                    .addQueryParam("a", "A") //
                    .addHeader("a", "A") //
                    .addHeader("a", "A2") // 
                    .build()
        println("=================: ${request.url}")
        let response = client.callAsync(request).get()
        println(response)
        let bytes = response.body.toBytes()
        @Expect(bytes.size > 0)
        println(String.fromUtf8(bytes))

        client.close()
    }

    @TestCase
    public func test11(): Unit {
        println("===== HttpClientTest.test11")
        let client = DefaultS3HttpClient.builder().build()
        println(client.toString())
        let request = S3HttpRequest.builder() //
                        .setMethod("POST") //
                        .setBaseUrl("http://nono") //
                        .addQueryParam("a", "A") //
                        .addHeader("a", "A") //
                        .addHeader("a", "A2") // 
                        .setBody(S3Content.fromString("oldsix"))
                        .build()
        try {
            let response = client.callAsync(request).get()
            // 期望发生异常
            @Expect(false)
        } catch (ex: Exception) {
            // expect
        } finally {
            client.close()
        }
    }

    @TestCase
    public func test2(): Unit {
        println("===== HttpClientTest.test2")
        // var url = URL.parse("http://www.example.com:80/path%E4%BB%93%E9%A2%89?key=value%E4%BB%93%E9%A2%89#%E4%BD%A0%E5%A5%BD")
        var url = URL.parse("http://www.example.com:80/path仓颉?key=value仓颉#你好")
        println("url.scheme = ${url.scheme}")
        println("url.opaque = ${url.opaque}")
        println("url.userInfo = ${url.userInfo}")
        println("url.rawUserInfo = ${url.rawUserInfo}")
        println("url.hostName = ${url.hostName}")
        println("url.port = ${url.port}")
        println("url.path = ${url.path}")
        println("url.rawPath = ${url.rawPath}")
        println("url.query = ${url.query.getOrThrow()}")
        println("url.rawQuery = ${url.rawQuery.getOrThrow()}")
        println("url.fragment = ${url.fragment.getOrThrow()}")
        println("url.rawfragment = ${url.rawFragment.getOrThrow()}")
        println("url = ${url}")
    }

    @TestCase
    public func test3(): Unit {
        println("===== HttpClientTest.test3")
        var url = URL.parse("/path仓颉?key=value仓颉#你好")
        println("url = ${url}")
        println(url.rawPath)
    }

    @TestCase
    public func test4(): Unit {
        println("===== HttpClientTest.test4")
        let form = Form()
        form.add("a", "中文+english /a/b/c")
        let encodeStr = form.toEncodeString()
        println(encodeStr)
        let form2 = Form(encodeStr)
        println(form2.get("a"))
        let form3 = Form("a=中文+english /a/b/c")
        println(form3.get("a"))
    }
}
