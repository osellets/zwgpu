const std = @import("std");
const wgpu = @import("wgpu");

pub fn main() !void {
    const instance = wgpu.createInstance(null) orelse return error.NoInstance;
    defer wgpu.instanceRelease(instance);

    var adapter: ?*wgpu.Adapter = null;
    _ = wgpu.instanceRequestAdapter(instance, null, .{
        .mode = .allow_spontaneous,
        .callback = struct {
            fn cb(status: wgpu.RequestAdapterStatus, adp: ?*wgpu.Adapter, msg: wgpu.StringView, ud1: ?*anyopaque, _: ?*anyopaque) callconv(.c) void {
                if (status == .success) {
                    const out: *?*wgpu.Adapter = @ptrCast(@alignCast(ud1.?));
                    out.* = adp;
                } else if (msg.data) |ptr| {
                    std.debug.print("Adapter error: {s}\n", .{ptr[0..msg.length]});
                }
            }
        }.cb,
        .userdata1 = @ptrCast(&adapter),
    });

    const adp = adapter orelse return error.NoAdapter;
    defer wgpu.adapterRelease(adp);

    var info: wgpu.AdapterInfo = .{};
    _ = wgpu.adapterGetInfo(adp, &info);
    defer wgpu.adapterInfoFreeMembers(info);

    if (info.device.data) |ptr| {
        std.debug.print("Found GPU: {s}\n", .{ptr[0..info.device.length]});
    }
}
