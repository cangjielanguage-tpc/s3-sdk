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

internal import std.core.{Iterable, Iterator, ThreadLocal}
internal import std.collection.{Map, HashMap, HashSet, ArrayList, LinkedList, EquatableCollection, map, forEach, collectString, collectArrayList, collectArrayList}
internal import std.collection.concurrent.{ConcurrentHashMap}
internal import std.time.{DateTime, Duration, DurationExtension, TimeZone}
internal import std.io.{InputStream, OutputStream, ByteArrayStream, StringReader, StringWriter}
internal import std.sync.{AtomicBool, AtomicUInt64, sleep}
internal import std.fs.{Path, File, Directory, OpenOption, FileInfo}
internal import std.log.{Logger, SimpleLogger, LogLevel}
internal import std.convert.*
internal import std.unicode.UnicodeExtension
internal import std.format.Formatter
internal import std.crypto.digest.{Digest}
internal import std.math.max
internal import std.console.{Console}
internal import std.reflect.{TypeInfo}
internal import encoding.url.{URL, Form}
internal import encoding.hex.{toHexString, fromHexString}
internal import encoding.base64.{toBase64String}
internal import crypto.crypto.SecureRandom
internal import crypto.digest.{MD5, SHA1, SHA256}
internal import net.http.{ClientBuilder, HttpRequestBuilder, Client, HttpRequest, HttpResponse, HttpHeaders, Protocol, HttpStatusCode}
internal import net.tls.{TlsClientConfig, CertificateVerifyMode}

@When[cjc_version < "0.53.13"]
internal import encoding.xml.{XmlParser, SaxHandler, XmlElement, XmlAttr}

internal import s3client.util.*
