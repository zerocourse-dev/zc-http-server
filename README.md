# HTTP/1.1 Server

A ZeroCourse capstone project for Quarter 7: Computer Networks.

## What You'll Build

An HTTP/1.1 server in Zig that parses requests, builds responses, routes URLs to handlers, and serves content. You'll implement the protocol from scratch — request parsing, header handling, status codes, content types, and URL decoding.

### Functions

| Function | Description |
|----------|-------------|
| `parseMethod(str)` | Parse "GET"/"POST"/etc. to Method enum |
| `parseRequestLine(line)` | Extract method, path, version from first line |
| `parseHeaders(section)` | Parse "Name: Value\r\n" headers |
| `getHeader(headers, count, name)` | Find header value (case-insensitive) |
| `parseRequest(raw)` | Parse complete HTTP request |
| `statusText(code)` | Status code to reason phrase ("OK", "Not Found") |
| `buildResponse(response, buf)` | Serialize response struct to HTTP bytes |
| `simpleResponse(code, type, body)` | Build a response with content-type and body |
| `buildErrorResponse(code)` | Build 404/500 error response |
| `routeRequest(routes, method, path)` | Match request to route |
| `handleRequest(raw, routes)` | Full request-to-response pipeline |
| `pathExtension(path)` | Extract file extension from path |
| `mimeType(ext)` | Extension to MIME type |
| `urlDecode(encoded, buf)` | Decode percent-encoded URL |

## Getting Started

1. Run the tests (they will all fail initially):
   ```bash
   zig build test
   ```

2. Open `src/http_server.zig` and implement each function.

## Tips

- Start with `parseMethod`: use `std.mem.eql` to compare strings.
- `parseRequestLine`: split on " " (space) using `std.mem.indexOf`.
- `parseHeaders`: split on "\r\n", then split each line on ": ".
- `getHeader`: compare names case-insensitively with `std.ascii.eqlIgnoreCase`.
- `buildResponse`: use `std.fmt.bufPrint` to format "HTTP/1.1 {d} {s}\r\n...".
- `routeRequest`: iterate routes, match both method and path.
- `urlDecode`: scan for '%', read next 2 chars as hex digit. Also convert '+' to space.

## HTTP/1.1 Request Format

```
GET /path HTTP/1.1\r\n
Host: example.com\r\n
Content-Type: text/html\r\n
\r\n
[optional body]
```

## Running Tests

```bash
zig build test              # Human-readable test output
zig build test-json         # JSON output for CI
```
