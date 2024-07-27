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

macro package s3client.macros

/*
 *
 * @author: wangwb
 * @date: 2024-03-06
 */
from std import ast.{Tokens, Token, TokenKind, UnsafeCallPtr, UnsafePtr, ToBytes}
from std import fs.{File, OpenOption}
from std import time.{DateTime, FormatStyle, TimeZone}
from std import io.{InputStream, StringReader}
from std import os.process.*
from std import os.*
from std import collection.{Map, HashMap}

let build_info = get_build_info()
var module = Module(
    name: build_info.get("name").getOrDefault({=> "unkonwn"}),
    version: build_info.get("version").getOrDefault({=> "unkonwn"}),
    cjc_version: get_cjc_version()
)

public macro MSdkModule(attr: Tokens, _: Tokens): Tokens {
    let field = attr[0].value
    return Tokens() + Token(STRING_LITERAL, module.get(field))
}

class Module {
    Module(
        let name!: String,
        let version!: String,
        let cjc_version!: String,
        let info!: String = "${name}/${version} (Cangjie/${cjc_version})"
    ) {
        println("[s3client4cj module info]: ${info}")
    }

    func get(field: String): String {
        return match (field) {
            case "cjc_version" => cjc_version
            case "name" => name
            case "version" => version
            case "info" => info
            case _ => "${field}(unkonwn)"
        }
    }
}

func get_build_info(): Map<String, String> {
    let infoMap = HashMap<String, String>()
    let path = "./cjpm.toml"
    if (!File.exists(path)) {
        println(
            "'${path}' may not exist or not a file, currentDir: '${currentDir().info.path.toString()}', homeDir: '${homeDir().info.path.toString()}'"
        )
        return infoMap
    }
    let bytes = File.readFrom(path)
    let lines = String.fromUtf8(bytes).split("\n")
    for (line in lines) {
        match (line.indexOf("=")) {
            case Some(idx) =>
                let name = line[0..idx].trimAscii()
                let value = line[idx + 1..line.size].trimAscii().replace("\"", "")
                infoMap.put(name, value)
            case None => ()
        }
    }
    return infoMap
}

func get_cjc_version(): String {
    let process = Process.start("cjc", "--version".split(" "), stdOut: ProcessRedirect.Pipe)
    let stdOut = StringReader(process.stdOut).readToEnd()
    let prefix = "Cangjie Compiler: "
    let beginIdx = stdOut.indexOf(prefix).getOrThrow() + prefix.size
    let endIdx = stdOut.indexOf(" ", beginIdx).getOrThrow()
    let cjc_version = stdOut[beginIdx..endIdx]
    return cjc_version
}

// func git_commit_id(): String {
//     let remoteUrl = StringReader(
//         Process.start("git", "remote get-url origin".split(" "), stdOut: ProcessRedirect.Pipe).stdOut).readToEnd()
//     if (!remoteUrl.contains("s3client4cj.git")) {
//         println("** Please compile in the git directory of s3client4cj")
//         throw IllegalStateException("Please compile in the git directory of s3client4cj, but current is: ${remoteUrl}")
//     }
//     let process = Process.start("git", "log -1 --oneline --decorate=short".split(" "), stdOut: ProcessRedirect.Pipe)
//     let stdOut = StringReader(process.stdOut).readToEnd()
//     // let endIdx = stdOut.indexOf(")").getOrThrow()
//     // let git_commit_id = stdOut[0..=endIdx]
//     // 只返回提交hash, 不返回分支信息
//     let endIdx = stdOut.indexOf(" (").getOrThrow()
//     let git_commit_id = stdOut[0..endIdx]
//     return git_commit_id
// }
