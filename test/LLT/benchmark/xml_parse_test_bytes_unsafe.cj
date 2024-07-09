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

package benchmark

from std import core.{Iterable, Iterator, CharExtension, ThreadLocal}
from std import collection.{Map, HashMap, HashSet, ArrayList, LinkedList, EquatableCollection, map, forEach, 
    collectString, collectArrayList, collectArrayList}
from std import time.{DateTime, FormatStyle, Duration, DurationExtension, TimeZone}
from std import time.{Duration, DurationExtension}
from std import unittest.*
from std import unittest.testmacro.*

/*
 *
 * @author: wangwb
 * @date: 2024-03-27
 */

// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
main(): Int64 {
    let tester = XmlParseTest_BytesUnsafe()
    tester.execute()
    tester.printResult()
    tester.getTestInfo().errorCount + tester.getTestInfo().failedCount
    0
}

@Test
public class XmlParseTest_BytesUnsafe {
    @TestCase
    public func test_array_byte_unchecked(): Unit {
        let beginTime = DateTime.nowUTC()
        let xml = xml()
        for (_ in 0..100) {
            let ele = S3XmlElement_BytesUnsafe.fromXml(xml)
        }
        println("===== XmlParse (Array<Byte> unsafe): ${Duration.since(beginTime)}")
    }
}

// Array<Byte> unchecked 处理
class S3XmlElement_BytesUnsafe <: ToString {
    public var name: String = ""
    public var content: String = ""
    private let attrMap = HashMap<String, String>()
    private let childs = ArrayList<S3XmlElement_BytesUnsafe>()
    private var parent: ?S3XmlElement_BytesUnsafe = None

    public static func fromXml(xml: String): S3XmlElement_BytesUnsafe {
        // let bytes = xml.toArray()
        let bytes = unsafe { xml.rawData() } // 不可修改 byte
        return parse(bytes)
    }

    private static func parse(bytes: Array<Byte>): S3XmlElement_BytesUnsafe {
        var root = S3XmlElement_BytesUnsafe()
        var current = root

        var flag = 0 // 1: start element; 2: start attr; 3: end attr; 4: closing element; 5: end element
        var textBegin = 0
        var attrName = ""
        var attrValue = ""
        var quotes = 0 // 1: single; 2: double 
        var pos = 0
        let len = bytes.size
        while (pos < len) {
            let rune = bytes[pos]
            pos++
            match (rune) {
                case b'<' => if (bytes[pos] != b'/') {
                    let child = S3XmlElement_BytesUnsafe()
                    current.addChild(child)
                    current = child
                    flag = 1
                    textBegin = pos
                } else {
                    // 结束节点
                    current.content = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 1]) }
                    current = current.parent.getOrThrow()
                    flag = 0
                }
                case b' ' => if (flag == 1) {
                    // 节点名称
                    current.name = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 2]) }
                    textBegin = pos
                    flag = 2
                }
                case b'=' => if (flag == 2) {
                    if (quotes == 0) {
                        let next = bytes[pos]
                        if (next == b'\'') {
                            quotes = 1
                            attrName = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 1]) }
                            textBegin = pos
                            pos++
                        } else if (next == b'"') {
                            quotes = 2
                            attrName = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 1]) }
                            textBegin = pos
                            pos++
                        }
                    }
                }
                case b'\'' => if (quotes == 1) {
                    attrValue = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos]) }
                    textBegin = pos
                    current.attrMap.put(attrName, attrValue)
                }
                case b'"' => if (quotes == 2) {
                    attrValue = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos]) }
                    textBegin = pos
                    current.attrMap.put(attrName, attrValue)
                }
                case b'/' => if (bytes[pos] == b'>') {
                    // 结束节点
                    // 类似于 "<test/>"
                    if (current.name == "") {
                        current.name = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 2]) }
                    }
                    current = current.parent.getOrThrow()
                    flag = 0
                    textBegin = pos
                }
                case b'>' =>
                    if (flag == 1) {
                        current.name = unsafe { String.fromUtf8Unchecked(bytes[textBegin..pos - 1]) }
                    }
                    textBegin = pos
                    flag = 4
                case _ => ()
            }
        }
        return root.childs[0]
    }

    init() {
    }

    private func addChild(child: S3XmlElement_BytesUnsafe): Unit {
        childs.append(child)
        child.parent = this
    }

    public func toString(): String {
        let childsXml = childs |> map<S3XmlElement_BytesUnsafe, String> {child => child.toString()} |> collectString<String>()
        let attrsXml = attrMap |> map<(String, String), String> {kv => kv[0] + "=" + kv[1]} |> collectString<(String)>(
            delimiter: " ")
        if (attrsXml != "") {
            return "<${name} ${attrsXml}>${content}${childsXml}</${name}>"
        } else {
            return "<${name}>${content}${childsXml}</${name}>"
        }
    }
}

func xml(): String {
    let contents = StringBuilder();
    for (i in 0..100) {
        contents.append(
            """
<Contents>
    <Key>mock_key_${i}</Key>
    <LastModified>2024-03-22T08:04:59.000Z</LastModified>
    <ETag>&quot;1d0f249c316092c34288a77d779eeaba-${i}&quot;</ETag>
    <ChecksumAlgorithm>SHA256</ChecksumAlgorithm>
    <Size>5</Size>
    <StorageClass>STANDARD</StorageClass>
</Contents>
"""
        )
    }
    return """
<ListBucketResult
    xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
    <Name>cj-test11</Name>
    <Prefix></Prefix>
    <KeyCount>100</KeyCount>
    <MaxKeys>100</MaxKeys>
    <IsTruncated>false</IsTruncated>
    ${contents}
</ListBucketResult>
"""
}
