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

internal import std.core.{Iterable, Iterator}
internal import std.collection.{ArrayList, Map, HashMap, EquatableCollection, map, collectString, collectArrayList}
internal import std.collection.concurrent.{ConcurrentHashMap}
internal import std.sync.{AtomicUInt64}
internal import std.time.{DateTime, DateTimeFormat, Duration, DurationExtension, TimeZone}
internal import std.io.{InputStream, OutputStream, ByteArrayStream, StringWriter, StringReader}
internal import std.unicode.UnicodeExtension
internal import std.format.Formatter
internal import std.crypto.digest.{Digest}
internal import std.reflect.{TypeInfo}
internal import encoding.hex.{toHexString, fromHexString}
internal import encoding.base64.{toBase64String}
internal import crypto.crypto.SecureRandom
internal import crypto.digest.{MD5, SHA1, SHA256}
