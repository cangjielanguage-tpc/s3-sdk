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
 * @date: 2024-01-10
 */
@Test
public class S3RetryerTest {
    @TestCase
    public func test1(): Unit {
        let retryPolicy: (S3RetryAttempt<Unit>) -> Bool = {attempt => attempt.attempts <= attempt.maxAttempts}
        let backoffPolicy: (S3RetryAttempt<Unit>) -> Duration = {_ => return Duration.second * 1}
        let retryer = S3Retryer<Unit>.builder() //
            .maxAttempts(3).retryPolicy(retryPolicy) //
            .backoffPolicy(backoffPolicy) //
            .
            build()
        retryer.call() {
            attempt =>
            println("${attempt.maxAttempts}, ${attempt.attempts}")
            println(DateTime.now())
        }

        println("===== Test Retryer Timeout =====")
        let attemptWithResult = retryer.mutate().timeout(Duration.second).build().call() {
            attempt =>
            println("test mutate")
            println(DateTime.now())
            sleep(Duration.second * 2)
            println(DateTime.now())
        }
        try {
            attemptWithResult.getResultOrThrow()
            @Expect(false)
        } catch (ex: Exception) {
            println(ex)
        }
    }
}
