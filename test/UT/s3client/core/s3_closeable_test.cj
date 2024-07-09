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
 * @date: 2024-03-08
 */
@Test
public class S3CloseableTest {
    @TestCase
    public func test1(): Unit {
        S3CloseUtils.close("")
        S3CloseUtils.close(ResourceMock())
        S3CloseUtils.close(CloseableMock())
    }
}

class ResourceMock <: Resource {
    public func isClosed(): Bool {
        return false
    }

    public func close(): Unit {
        println("============= Resource close")
    }
}

class CloseableMock <: S3Closeable {
    public func isClosed(): Bool {
        return false
    }

    public func close(): Unit {
        println("============= S3Closeable close")
    }
}
