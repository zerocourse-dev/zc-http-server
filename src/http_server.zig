// http_server.zig — HTTP/1.1 Server
//
// Implement in order:
//   1. parseMethod — parse HTTP method from request line
//   2. parseRequestLine — parse method, path, version
//   3. parseHeaders — parse header key-value pairs
//   4. parseRequest — parse a complete HTTP request
//   5. statusText — status code to reason phrase
//   6. buildResponse — construct an HTTP response
//   7. routeRequest — match path to handler
//   8. handleRequest — full request → response pipeline
//   9. serveFile — serve a static file (simulated)
//  10. buildErrorResponse — error responses (404, 405, 500)

const std = @import("std");

// ── Types ──

pub const Method = enum {
    GET,
    POST,
    PUT,
    DELETE,
    HEAD,
    OPTIONS,
    UNKNOWN,
};

pub const Header = struct {
    name: []const u8,
    value: []const u8,
};

pub const Request = struct {
    method: Method,
    path: []const u8,
    version: []const u8,
    headers: [32]Header,
    header_count: usize,
    body: []const u8,
};

pub const Response = struct {
    status_code: u16,
    reason: []const u8,
    headers: [32]Header,
    header_count: usize,
    body: []const u8,
};

pub const Route = struct {
    method: Method,
    path: []const u8,
    handler: *const fn (*const Request) Response,
};

// ── Constants ──

pub const MAX_HEADERS = 32;
pub const MAX_ROUTES = 16;

// ── Request Parsing ──

/// Parse an HTTP method string into a Method enum.
/// "GET" → .GET, "POST" → .POST, etc.
pub fn parseMethod(method_str: []const u8) Method {
    _ = method_str;
    return .UNKNOWN; // TODO: implement
}

/// Parse the first line of an HTTP request: "GET /path HTTP/1.1"
/// Returns method, path, and version as a tuple.
pub fn parseRequestLine(line: []const u8) struct { method: Method, path: []const u8, version: []const u8 } {
    _ = line;
    return .{ .method = .UNKNOWN, .path = "", .version = "" }; // TODO: implement
}

/// Parse HTTP headers from the header section (after request line, before body).
/// Each header is "Name: Value\r\n". Returns array and count.
pub fn parseHeaders(header_section: []const u8) struct { headers: [MAX_HEADERS]Header, count: usize } {
    _ = header_section;
    var headers: [MAX_HEADERS]Header = undefined;
    for (&headers) |*h| {
        h.* = .{ .name = "", .value = "" };
    }
    return .{ .headers = headers, .count = 0 }; // TODO: implement
}

/// Find the value of a header by name (case-insensitive).
/// Returns null if not found.
pub fn getHeader(headers: []const Header, count: usize, name: []const u8) ?[]const u8 {
    _ = headers;
    _ = count;
    _ = name;
    return null; // TODO: implement
}

/// Parse a complete HTTP request from raw bytes.
pub fn parseRequest(raw: []const u8) ?Request {
    _ = raw;
    return null; // TODO: implement
}

// ── Response Building ──

/// Return the standard reason phrase for an HTTP status code.
/// 200 → "OK", 404 → "Not Found", etc.
pub fn statusText(code: u16) []const u8 {
    _ = code;
    return ""; // TODO: implement
}

/// Build an HTTP response string from a Response struct.
/// Format: "HTTP/1.1 {code} {reason}\r\n{headers}\r\n\r\n{body}"
pub fn buildResponse(response: *const Response, buf: []u8) usize {
    _ = response;
    _ = buf;
    return 0; // TODO: implement
}

/// Build a simple response with status, content-type, and body.
pub fn simpleResponse(status_code: u16, content_type: []const u8, body: []const u8) Response {
    _ = status_code;
    _ = content_type;
    _ = body;
    return .{
        .status_code = 0,
        .reason = "",
        .headers = undefined,
        .header_count = 0,
        .body = "",
    }; // TODO: implement
}

/// Build an error response (404, 405, 500, etc.) with a plain text body.
pub fn buildErrorResponse(status_code: u16) Response {
    _ = status_code;
    return .{
        .status_code = 0,
        .reason = "",
        .headers = undefined,
        .header_count = 0,
        .body = "",
    }; // TODO: implement
}

// ── Routing ──

/// Match a request to a route. Returns the matching route index, or null.
pub fn routeRequest(routes: []const Route, method: Method, path: []const u8) ?usize {
    _ = routes;
    _ = method;
    _ = path;
    return null; // TODO: implement
}

/// Handle a full request: parse, route, generate response.
/// If no route matches, returns 404. If method doesn't match, returns 405.
pub fn handleRequest(raw: []const u8, routes: []const Route) Response {
    _ = raw;
    _ = routes;
    return .{
        .status_code = 0,
        .reason = "",
        .headers = undefined,
        .header_count = 0,
        .body = "",
    }; // TODO: implement
}

// ── Utility ──

/// Parse a URL path to extract the file extension.
/// "/index.html" → "html", "/style.css" → "css", "/data" → ""
pub fn pathExtension(path: []const u8) []const u8 {
    _ = path;
    return ""; // TODO: implement
}

/// Return the MIME type for a file extension.
/// "html" → "text/html", "json" → "application/json", etc.
pub fn mimeType(ext: []const u8) []const u8 {
    _ = ext;
    return "application/octet-stream"; // TODO: implement
}

/// URL-decode a percent-encoded string into a buffer.
/// "%20" → " ", "%2F" → "/", etc.
pub fn urlDecode(encoded: []const u8, buf: []u8) usize {
    _ = encoded;
    _ = buf;
    return 0; // TODO: implement
}
