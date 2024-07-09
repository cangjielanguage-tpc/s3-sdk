from std import time.Duration
from std import sync.sleep
from s3client4cj import s3client.*
from s3client4cj import s3client.action.*
from s3client4cj import s3client.core.*

main(): Int64 {
    let s3 = S3Client.builder() //
        .credentials("${accessKeyId}", "${secretAccessKey}") //
        .build()
    let createReq = CreateBucketRequest(bucket: "async-oldsix")
    s3.createBucketAsync(createReq).thenAsync<Unit>() {
        rsp, ex => match (rsp) {
            case Some(createRsp) => println(createRsp)
            case None => println("*** EX: ${ex.getOrThrow()}")
        }
    }
    println("After CreateBucketAsync")
    sleep(Duration.second * 1)
    println("After sleep 1 second")
    s3.close()
    return 0
}
