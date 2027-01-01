const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const wgpu_mod = b.createModule(.{
        .root_source_file = b.path("src/wgpu.zig"),
        .target = target,
        .optimize = optimize,
    });

    wgpu_mod.addObjectFile(b.path("libs/wgpu/lib/libwgpu_native.a"));
    wgpu_mod.link_libc = true;

    switch (target.result.os.tag) {
        .linux => wgpu_mod.linkSystemLibrary("unwind", .{}),
        .windows => {
            for ([_][]const u8{ "userenv", "ws2_32", "winpthread", "unwind" }) |lib| {
                wgpu_mod.linkSystemLibrary(lib, .{});
            }
        },
        .macos => {
            wgpu_mod.linkFramework("Metal", .{});
            wgpu_mod.linkFramework("QuartzCore", .{});
            wgpu_mod.linkFramework("Foundation", .{});
        },
        else => {},
    }

    const exe = b.addExecutable(.{
        .name = "wgpu",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{
                    .name = "wgpu",
                    .module = wgpu_mod,
                },
            },
        }),
    });
    b.installArtifact(exe);

    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);

    const wgpu_tests = b.addTest(.{
        .root_module = wgpu_mod,
    });
    const run_wgpu_test = b.addRunArtifact(wgpu_tests);
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_wgpu_test.step);
}
