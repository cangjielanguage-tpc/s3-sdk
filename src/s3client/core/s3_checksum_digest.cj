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
 * @date: 2023-11-13
 */
abstract class DigestS3Checksum <: S3Checksum {
    var d: Digest

    public init(fn: () -> Digest) {
        this.d = fn()
    }

    public func update(bytes: Array<Byte>): S3Checksum {
        d.write(bytes)
        return this
    }

    public func result(): Array<Byte> {
        let bytes = d.finish()
        return bytes
    }

    public func reset(): S3Checksum {
        d.reset()
        return this
    }
}

class MD5Checksum <: DigestS3Checksum {
    public init() {
        super({=> MD5()})
    }

    public prop algorithm: S3ChecksumAlgorithm {
        get() {
            return S3ChecksumAlgorithm.ALGO_MD5
        }
    }
}

class SHA256Checksum <: DigestS3Checksum {
    public init() {
        super({=> SHA256()})
    }

    public prop algorithm: S3ChecksumAlgorithm {
        get() {
            return S3ChecksumAlgorithm.ALGO_SHA256
        }
    }
}

class SHA1Checksum <: DigestS3Checksum {
    public init() {
        super({=> SHA1()})
    }

    public prop algorithm: S3ChecksumAlgorithm {
        get() {
            return S3ChecksumAlgorithm.ALGO_SHA1
        }
    }
}
