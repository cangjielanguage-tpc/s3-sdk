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

from std import core.{Iterable, Iterator, CharExtension, ThreadLocal}
from std import collection.{Map, HashMap, HashSet, ArrayList, LinkedList, EquatableCollection, map, forEach, collectString, collectArrayList, collectArrayList}
from std import collection.concurrent.{ConcurrentHashMap}
from std import time.{DateTime, FormatStyle, Duration, DurationExtension, TimeZone}
from std import io.{InputStream, OutputStream, ByteArrayStream, StringReader, StringWriter}
from std import sync.{AtomicBool, AtomicUInt64, sleep}
from std import fs.{Path, File, Directory, OpenOption, FileInfo}
from std import log.{Logger, SimpleLogger, LogLevel}
from std import convert.*
from std import unicode.UnicodeExtension
from std import format.Formatter
from std import crypto.digest.{Digest}
from std import math.max
from std import console.{Console}
from std import reflect.{TypeInfo}
from encoding import url.{URL, Form}
from encoding import hex.{toHexString, fromHexString}
from encoding import base64.{toBase64String}
from encoding import xml.{XmlParser, SaxHandler, XmlElement, XmlAttr}
from crypto import crypto.SecureRandom
from crypto import digest.{MD5, SHA1, SHA256}
from net import http.{ClientBuilder, HttpRequestBuilder, Client, HttpRequest, HttpResponse, HttpHeaders, Protocol, HttpStatusCode}
from net import tls.{TlsClientConfig, CertificateVerifyMode}

import s3client.macros.*
import s3client.util.*
