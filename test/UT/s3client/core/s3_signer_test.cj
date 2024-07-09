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
 * @date: 2023-11-16
 */
@Test
public class SignerTest {
    @TestCase
    public func test1(): Unit {
        println(S3Signer.v2())
        println(S3Signer.v4())
    }

    @TestCase
    public func testV4Signer(): Unit {
        println("\n===== SignerTest.testV4Signer")
        let request = S3HttpRequest.builder().setMethod("GET").setBaseUrl("https://s3.cn-north-1.amazonaws.com.cn").
            addHeader("amz-sdk-invocation-id", IdUtils.id())

        let credentials = BasicS3Credentials("accessKeyId", "secretAccessKey")
        let signerProps = S3SignerProperties(credentials, "cn-north-1", "s3")

        let signedRequest = S3Signer.v4().sign(request, signerProps)
        println(signedRequest)

        let signerProps2 = S3SignerProperties(credentials, "cn-north-1", "s3", authLocation: AuthLocation.QUERY)
        let signedRequest2 = S3Signer.v4().sign(request, signerProps2)
        println(signedRequest2)

        let signerProps3 = S3SignerProperties(
            credentials,
            "cn-north-1",
            "s3",
            authLocation: AuthLocation.QUERY,
            expirationDuration: Duration.second * 10
        )
        let signedRequest3 = S3Signer.v4().sign(request, signerProps3)
        println(signedRequest3)
    }

    @TestCase
    public func testV2Signer(): Unit {
        println("\n===== SignerTest.testV2Signer")
        let request = S3HttpRequest.builder(). //
                    setMethod("POST"). //
                setBaseUrl("https://s3.cn-north-1.amazonaws.com.cn"). //
            addHeader("amz-sdk-invocation-id", "123").addQueryParam("acl", "")

        let credentials = BasicS3Credentials("accessKeyId", "secretAccessKey")
        let signerProps = S3SignerProperties(credentials, "cn-north-1", "s3", resourcePath: "/cj-test1/")

        let signedRequest = S3Signer.v2().sign(request, signerProps)
        println(signedRequest)

        let signerProps2 = S3SignerProperties(
            credentials,
            "cn-north-1",
            "s3",
            resourcePath: "/cj-test1/",
            authLocation: AuthLocation.QUERY
        )
        let signedRequest2 = S3Signer.v2().sign(request, signerProps2)
        println(signedRequest2)

        let signerProps3 = S3SignerProperties(
            credentials,
            "cn-north-1",
            "s3",
            resourcePath: "/cj-test1/",
            authLocation: AuthLocation.QUERY,
            expirationDuration: Duration.second * 10
        )
        let signedRequest3 = S3Signer.v2().sign(request, signerProps3)
        println(signedRequest3)
    }
}
