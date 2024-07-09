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

from std import unittest.*
from std import unittest.testmacro.*

/*
 *
 * @author: wangwb
 * @date: 2024-01-12
 */
@Test
public class S3ExceptionTest {
    @TestCase
    public func testClientException(): Unit {
        println(S3ClientException("S3ClientException"))
        // println(AbortedException("AbortedException"))
        println(ApiCallAttemptTimeoutException("ApiCallAttemptTimeoutException"))
        // println(ApiCallTimeoutException("ApiCallTimeoutException"))
        // println(NonRetryableException("NonRetryableException"))
        // println(RetryableException("RetryableException"))
    }

    @TestCase
    public func testServiceException(): Unit {
        let errorRsp = ErrorResponse(
            requestId: "test1",
            request: "request",
        )
        println(S3ServiceException(errorRsp))
        println(BucketAlreadyExistsException(errorRsp))
        println(BucketAlreadyOwnedByYouException(errorRsp))
        println(InvalidObjectStateException(errorRsp))
        println(NoSuchBucketException(errorRsp))
        println(NoSuchKeyException(errorRsp))
        println(NoSuchUploadException(errorRsp))
        println(ObjectAlreadyInActiveTierErrorException(errorRsp))
        println(ObjectNotInActiveTierErrorException(errorRsp))
    }
}
