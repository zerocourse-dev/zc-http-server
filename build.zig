const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Library module (what students implement)
    const lib_mod = b.addModule("http_server", .{
        .root_source_file = b.path("src/http_server.zig"),
        .target = target,
        .optimize = optimize,
    });

    // ── Standard test step: `zig build test` ──
    const unit_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("test/http_server_test.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "http_server", .module = lib_mod },
            },
        }),
    });

    const run_unit_tests = b.addRunArtifact(unit_tests);
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_unit_tests.step);

    // ── JSON test step: `zig build test-json` ──
    const json_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("test/http_server_test.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "http_server", .module = lib_mod },
            },
        }),
        .test_runner = .{ .path = b.path("test_runner.zig"), .mode = .simple },
    });

    const run_json_tests = b.addRunArtifact(json_tests);
    const json_test_step = b.step("test-json", "Run tests with JSON output");
    json_test_step.dependOn(&run_json_tests.step);
}
