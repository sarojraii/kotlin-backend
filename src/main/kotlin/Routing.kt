package com.example

import io.ktor.http.ContentType
import io.ktor.server.application.*
import io.ktor.server.response.*
import io.ktor.server.routing.*

fun Application.configureRouting() {
    routing {
        get("/") {
            call.respondText("Hello, World!")
        }
        
        get("/api/notice") {
            call.respondText(
                text = """{"message": "this is kotlin backend test api data"}""",
                contentType = ContentType.Application.Json
            )
        }
    }
}