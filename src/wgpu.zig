const std = @import("std");

// Constants
pub const wgpu_true: u32 = 1;
pub const wgpu_false: u32 = 0;
pub const array_layer_count_undefined: u32 = std.math.maxInt(u32);
pub const copy_stride_undefined: u32 = std.math.maxInt(u32);
pub const depth_clear_value_undefined: f32 = std.math.nan(f32);
pub const depth_slice_undefined: u32 = std.math.maxInt(u32);
pub const limit_u32_undefined: u32 = std.math.maxInt(u32);
pub const limit_u64_undefined: u64 = std.math.maxInt(u64);
pub const mip_level_count_undefined: u32 = std.math.maxInt(u32);
pub const query_set_index_undefined: u32 = std.math.maxInt(u32);
pub const strlen: usize = std.math.maxInt(usize);
pub const whole_map_size: usize = std.math.maxInt(usize);
pub const whole_size: u64 = std.math.maxInt(u64);

// UtilityTypes
pub const StringView = extern struct {
    data: ?[*]const u8 = null,
    length: usize = strlen,
};
pub const Flags = u64;
pub const Bool = u32;

// Objects
pub const Adapter = opaque {};
pub const BindGroup = opaque {};
pub const BindGroupLayout = opaque {};
pub const Buffer = opaque {};
pub const CommandBuffer = opaque {};
pub const CommandEncoder = opaque {};
pub const ComputePassEncoder = opaque {};
pub const ComputePipeline = opaque {};
pub const Device = opaque {};
pub const ExternalTexture = opaque {};
pub const Instance = opaque {};
pub const PipelineLayout = opaque {};
pub const QuerySet = opaque {};
pub const Queue = opaque {};
pub const RenderBundle = opaque {};
pub const RenderBundleEncoder = opaque {};
pub const RenderPassEncoder = opaque {};
pub const RenderPipeline = opaque {};
pub const Sampler = opaque {};
pub const ShaderModule = opaque {};
pub const Surface = opaque {};
pub const Texture = opaque {};
pub const TextureView = opaque {};

// Enums
pub const AdapterType = enum(u32) {
    discrete_gpu = 0x00000001,
    integrated_gpu = 0x00000002,
    cpu = 0x00000003,
    unknown = 0x00000004,
    force32 = 0x7FFFFFFF,
    _,
};
pub const AddressMode = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    clamp_to_edge = 0x00000001,
    repeat = 0x00000002,
    mirror_repeat = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const BackendType = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    nil = 0x00000001, // null -> nil
    web_gpu = 0x00000002,
    d3d11 = 0x00000003,
    d3d12 = 0x00000004,
    metal = 0x00000005,
    vulkan = 0x00000006,
    open_gl = 0x00000007,
    open_gles = 0x00000008,
    force32 = 0x7FFFFFFF,
};
pub const BlendFactor = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    zero = 0x00000001,
    one = 0x00000002,
    src = 0x00000003,
    one_minus_src = 0x00000004,
    src_alpha = 0x00000005,
    one_minus_src_alpha = 0x00000006,
    dst = 0x00000007,
    one_minus_dst = 0x00000008,
    dst_alpha = 0x00000009,
    one_minus_dst_alpha = 0x0000000A,
    src_alpha_saturated = 0x0000000B,
    constant = 0x0000000C,
    one_minus_constant = 0x0000000D,
    src1 = 0x0000000E,
    one_minus_src1 = 0x0000000F,
    src1_alpha = 0x00000010,
    one_minus_src1_alpha = 0x00000011,
    force32 = 0x7FFFFFFF,
};
pub const BlendOperation = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    add = 0x00000001,
    subtract = 0x00000002,
    reverse_subtract = 0x00000003,
    min = 0x00000004,
    max = 0x00000005,
    force32 = 0x7FFFFFFF,
};
pub const BufferBindingType = enum(u32) {
    binding_not_used = 0x00000000,
    undef = 0x00000001, // undefined -> undef
    uniform = 0x00000002,
    storage = 0x00000003,
    read_only_storage = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const BufferMapState = enum(u32) {
    unmapped = 0x00000001,
    pending = 0x00000002,
    mapped = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const CallbackMode = enum(u32) {
    wait_any_only = 0x00000001,
    allow_process_events = 0x00000002,
    allow_spontaneous = 0x00000003,
    force32 = 0x7FFFFFFF,
    _,
};
pub const CompareFunction = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    never = 0x00000001,
    less = 0x00000002,
    equal = 0x00000003,
    less_equal = 0x00000004,
    greater = 0x00000005,
    not_equal = 0x00000006,
    greater_equal = 0x00000007,
    always = 0x00000008,
    force32 = 0x7FFFFFFF,
};
pub const CompilationInfoRequestStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const CompilationMessageType = enum(u32) {
    err = 0x00000001, // error -> err
    warning = 0x00000002,
    info = 0x00000003,
    force32 = 0x7FFFFFFF,
    _,
};
pub const ComponentSwizzle = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    zero = 0x00000001,
    one = 0x00000002,
    r = 0x00000003,
    g = 0x00000004,
    b = 0x00000005,
    a = 0x00000006,
    force32 = 0x7FFFFFFF,
};
pub const CompositeAlphaMode = enum(u32) {
    auto = 0x00000000,
    opaq = 0x00000001, // opaque -> opaq
    premultiplied = 0x00000002,
    unpremultiplied = 0x00000003,
    inherit = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const CreatePipelineAsyncStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    validation_error = 0x00000003,
    internal_error = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const CullMode = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    none = 0x00000001,
    front = 0x00000002,
    back = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const DeviceLostReason = enum(u32) {
    unknown = 0x00000001,
    destroyed = 0x00000002,
    callback_cancelled = 0x00000003,
    failed_creation = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const ErrorFilter = enum(u32) {
    validation = 0x00000001,
    out_of_memory = 0x00000002,
    internal = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const ErrorType = enum(u32) {
    no_error = 0x00000001,
    validation = 0x00000002,
    out_of_memory = 0x00000003,
    internal = 0x00000004,
    unknown = 0x00000005,
    force32 = 0x7FFFFFFF,
};
pub const FeatureLevel = enum(u32) {
    undef = 0x00000000,
    compatibility = 0x00000001,
    core = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const FeatureName = enum(u32) {
    core_features_and_limits = 0x00000001,
    depth_clip_control = 0x00000002,
    depth32_float_stencil8 = 0x00000003,
    texture_compression_bc = 0x00000004,
    texture_compression_bc_sliced_3d = 0x00000005,
    texture_compression_etc2 = 0x00000006,
    texture_compression_astc = 0x00000007,
    texture_compression_astc_sliced_3d = 0x00000008,
    timestamp_query = 0x00000009,
    indirect_first_instance = 0x0000000A,
    shader_f16 = 0x0000000B,
    rg11b10ufloat_renderable = 0x0000000C,
    bgra8unorm_storage = 0x0000000D,
    float32_filterable = 0x0000000E,
    float32_blendable = 0x0000000F,
    clip_distances = 0x00000010,
    dual_source_blending = 0x00000011,
    subgroups = 0x00000012,
    texture_formats_tier1 = 0x00000013,
    texture_formats_tier2 = 0x00000014,
    primitive_index = 0x00000015,
    texture_component_swizzle = 0x00000016,
    force32 = 0x7FFFFFFF,
};
pub const FilterMode = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    nearest = 0x00000001,
    linear = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const FrontFace = enum(u32) {
    undef = 0x00000000,
    ccw = 0x00000001,
    cw = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const IndexFormat = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    uint16 = 0x00000001,
    uint32 = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const InstanceFeatureName = enum(u32) {
    timed_wait_any = 0x00000001,
    shader_source_spirv = 0x00000002,
    multiple_devices_per_adapter = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const LoadOp = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    load = 0x00000001,
    clear = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const MapAsyncStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    err = 0x00000003, // error -> err
    aborted = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const MipmapFilterMode = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    nearest = 0x00000001,
    linear = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const OptionalBool = enum(u32) {
    c_false = 0x00000000, // false -> c_false
    c_true = 0x00000001, // true -> c_true
    undef = 0x00000002, // undefined -> undef
    force32 = 0x7FFFFFFF,
};
pub const PopErrorScopeStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    err = 0x00000003, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const PowerPreference = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    low_power = 0x00000001,
    high_performance = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const PredefinedColorSpace = enum(u32) {
    srgb = 0x00000001,
    display_p3 = 0x00000002,
    force32 = 0x7FFFFFFF,
    _,
};
pub const PresentMode = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    fifo = 0x00000001,
    fifo_relaxed = 0x00000002,
    immediate = 0x00000003,
    mailbox = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const PrimitiveTopology = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    point_list = 0x00000001,
    line_list = 0x00000002,
    line_strip = 0x00000003,
    triangle_list = 0x00000004,
    triangle_strip = 0x00000005,
    force32 = 0x7FFFFFFF,
};
pub const QueryType = enum(u32) {
    occlusion = 0x00000001,
    timestamp = 0x00000002,
    force32 = 0x7FFFFFFF,
    _,
};
pub const QueueWorkDoneStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    err = 0x00000003, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const RequestAdapterStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    unavailable = 0x00000003,
    err = 0x00000004, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const RequestDeviceStatus = enum(u32) {
    success = 0x00000001,
    callback_cancelled = 0x00000002,
    err = 0x00000003, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const SamplerBindingType = enum(u32) {
    binding_not_used = 0x00000000,
    undef = 0x00000001, // undefined -> undef
    filtering = 0x00000002,
    non_filtering = 0x00000003,
    comparison = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const Status = enum(u32) {
    success = 0x00000001,
    err = 0x00000002, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const StencilOperation = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    keep = 0x00000001,
    zero = 0x00000002,
    replace = 0x00000003,
    invert = 0x00000004,
    increment_clamp = 0x00000005,
    decrement_clamp = 0x00000006,
    increment_wrap = 0x00000007,
    decrement_wrap = 0x00000008,
    force32 = 0x7FFFFFFF,
};
pub const StorageTextureAccess = enum(u32) {
    binding_not_used = 0x00000000,
    undef = 0x00000001, // undefined -> undef
    write_only = 0x00000002,
    read_only = 0x00000003,
    read_write = 0x00000004,
    force32 = 0x7FFFFFFF,
};
pub const StoreOp = enum(u32) {
    undef = 0x00000000,
    store = 0x00000001,
    discard = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const SType = enum(u32) {
    shader_source_spirv = 0x00000001,
    shader_source_wgsl = 0x00000002,
    render_pass_max_draw_count = 0x00000003,
    surface_source_metal_layer = 0x00000004,
    surface_source_windows_hwnd = 0x00000005,
    surface_source_xlib_window = 0x00000006,
    surface_source_wayland_surface = 0x00000007,
    surface_source_android_native_window = 0x00000008,
    surface_source_xcb_window = 0x00000009,
    surface_color_management = 0x0000000A,
    request_adapter_webxr_options = 0x0000000B,
    texture_component_swizzle_descriptor = 0x0000000C,
    external_texture_binding_layout = 0x0000000D,
    external_texture_binding_entry = 0x0000000E,
    compatibility_mode_limits = 0x0000000F,
    texture_binding_view_dimension = 0x00000010,
    force32 = 0x7FFFFFFF,
};
pub const SurfaceGetCurrentTextureStatus = enum(u32) {
    success_pptimal = 0x00000001,
    success_suboptimal = 0x00000002,
    timeout = 0x00000003,
    outdated = 0x00000004,
    lost = 0x00000005,
    err = 0x00000006, // error -> err
    force32 = 0x7FFFFFFF,
    _,
};
pub const TextureAspect = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    all = 0x00000001,
    stencil_only = 0x00000002,
    depth_only = 0x00000003,
    force32 = 0x7FFFFFFF,
};
pub const TextureDimension = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    _1d = 0x00000001, // 1d -> _1d
    _2d = 0x00000002, // 2d -> _2d
    _3d = 0x00000003, // 3d -> _3d
    force32 = 0x7FFFFFFF,
};
pub const TextureFormat = enum(u32) {
    undef = 0x00000000,
    r8unorm = 0x00000001,
    r8snorm = 0x00000002,
    r8uint = 0x00000003,
    r8sint = 0x00000004,
    r16unorm = 0x00000005,
    r16snorm = 0x00000006,
    r16uint = 0x00000007,
    r16sint = 0x00000008,
    r16float = 0x00000009,
    rg8unorm = 0x0000000A,
    rg8snorm = 0x0000000B,
    rg8uint = 0x0000000C,
    rg8sint = 0x0000000D,
    r32float = 0x0000000E,
    r32uint = 0x0000000F,
    r32sint = 0x00000010,
    rg16unorm = 0x00000011,
    rg16snorm = 0x00000012,
    rg16uint = 0x00000013,
    rg16sint = 0x00000014,
    rg16float = 0x00000015,
    rgba8unorm = 0x00000016,
    rgba8unorm_srgb = 0x00000017,
    rgba8snorm = 0x00000018,
    rgba8uint = 0x00000019,
    rgba8sint = 0x0000001A,
    bgra8unorm = 0x0000001B,
    bgra8unorm_srgb = 0x0000001C,
    rgb10a2uint = 0x0000001D,
    rgb10a2unorm = 0x0000001E,
    rg11b10ufloat = 0x0000001F,
    rgb9e5ufloat = 0x00000020,
    rg32float = 0x00000021,
    rg32uint = 0x00000022,
    rg32sint = 0x00000023,
    rgba16unorm = 0x00000024,
    rgba16snorm = 0x00000025,
    rgba16uint = 0x00000026,
    rgba16sint = 0x00000027,
    rgba16float = 0x00000028,
    rgba32float = 0x00000029,
    rgba32uint = 0x0000002A,
    rgba32sint = 0x0000002B,
    stencil8 = 0x0000002C,
    depth16unorm = 0x0000002D,
    depth24plus = 0x0000002E,
    depth24plus_stencil8 = 0x0000002F,
    depth32float = 0x00000030,
    depth32float_stencil8 = 0x00000031,
    bc1_rgba_unorm = 0x00000032,
    bc1_rgba_unorm_srgb = 0x00000033,
    bc2_rgba_unorm = 0x00000034,
    bc2_rgba_unorm_srgb = 0x00000035,
    bc3_rgba_unorm = 0x00000036,
    bc3_rgba_unorm_srgb = 0x00000037,
    bc4_r_unorm = 0x00000038,
    bc4_r_snorm = 0x00000039,
    bc5_rg_unorm = 0x0000003A,
    bc5_rg_snorm = 0x0000003B,
    bc6h_rgb_ufloat = 0x0000003C,
    bc6h_rgb_float = 0x0000003D,
    bc7_rgba_unorm = 0x0000003E,
    bc7_rgba_unorm_srgb = 0x0000003F,
    etc2_rgb8unorm = 0x00000040,
    etc2_rgb8unorm_srgb = 0x00000041,
    etc2_rgb8a1unorm = 0x00000042,
    etc2_rgb8a1unorm_srgb = 0x00000043,
    etc2_rgba8unorm = 0x00000044,
    etc2_rgba8unorm_srgb = 0x00000045,
    eac_r11unorm = 0x00000046,
    eac_r11snorm = 0x00000047,
    eac_rg11unorm = 0x00000048,
    eac_rg11snorm = 0x00000049,
    astc_4x4_unorm = 0x0000004A,
    astc_4x4_unorm_srgb = 0x0000004B,
    astc_5x4_unorm = 0x0000004C,
    astc_5x4_unorm_srgb = 0x0000004D,
    astc_5x5_unorm = 0x0000004E,
    astc_5x5_unorm_srgb = 0x0000004F,
    astc_6x5_unorm = 0x00000050,
    astc_6x5_unorm_srgb = 0x00000051,
    astc_6x6_unorm = 0x00000052,
    astc_6x6_unorm_srgb = 0x00000053,
    astc_8x5_unorm = 0x00000054,
    astc_8x5_unorm_srgb = 0x00000055,
    astc_8x6_unorm = 0x00000056,
    astc_8x6_unorm_srgb = 0x00000057,
    astc_8x8_unorm = 0x00000058,
    astc_8x8_unorm_srgb = 0x00000059,
    astc_10x5_unorm = 0x0000005A,
    astc_10x5_unorm_srgb = 0x0000005B,
    astc_10x6_unorm = 0x0000005C,
    astc_10x6_unorm_srgb = 0x0000005D,
    astc_10x8_unorm = 0x0000005E,
    astc_10x8_unorm_srgb = 0x0000005F,
    astc_10x10_unorm = 0x00000060,
    astc_10x10_unorm_srgb = 0x00000061,
    astc_12x10_unorm = 0x00000062,
    astc_12x10_unorm_srgb = 0x00000063,
    astc_12x12_unorm = 0x00000064,
    astc_12x12_unorm_srgb = 0x00000065,
    force32 = 0x7FFFFFFF,
};
pub const TextureSampleType = enum(u32) {
    binding_not_used = 0x00000000,
    undef = 0x00000001, // undefined -> undef
    float = 0x00000002,
    unfilterable_float = 0x00000003,
    depth = 0x00000004,
    sint = 0x00000005,
    uint = 0x00000006,
    force32 = 0x7FFFFFFF,
};
pub const TextureViewDimension = enum(u32) {
    undef = 0x00000000, // undefined -> undef
    _1d = 0x00000001,
    _2d = 0x00000002,
    _2d_array = 0x00000003,
    cube = 0x00000004,
    cube_array = 0x00000005,
    _3d = 0x00000006,
    force32 = 0x7FFFFFFF,
};
pub const ToneMappingMode = enum(u32) {
    standard = 0x00000001,
    extended = 0x00000002,
    force32 = 0x7FFFFFFF,
    _,
};
pub const VertexFormat = enum(u32) {
    uint8 = 0x00000001,
    Uint8x2 = 0x00000002,
    Uint8x4 = 0x00000003,
    Sint8 = 0x00000004,
    Sint8x2 = 0x00000005,
    Sint8x4 = 0x00000006,
    Unorm8 = 0x00000007,
    Unorm8x2 = 0x00000008,
    Unorm8x4 = 0x00000009,
    Snorm8 = 0x0000000A,
    Snorm8x2 = 0x0000000B,
    Snorm8x4 = 0x0000000C,
    Uint16 = 0x0000000D,
    Uint16x2 = 0x0000000E,
    Uint16x4 = 0x0000000F,
    Sint16 = 0x00000010,
    Sint16x2 = 0x00000011,
    Sint16x4 = 0x00000012,
    Unorm16 = 0x00000013,
    Unorm16x2 = 0x00000014,
    Unorm16x4 = 0x00000015,
    Snorm16 = 0x00000016,
    Snorm16x2 = 0x00000017,
    Snorm16x4 = 0x00000018,
    Float16 = 0x00000019,
    Float16x2 = 0x0000001A,
    Float16x4 = 0x0000001B,
    Float32 = 0x0000001C,
    Float32x2 = 0x0000001D,
    Float32x3 = 0x0000001E,
    Float32x4 = 0x0000001F,
    Uint32 = 0x00000020,
    Uint32x2 = 0x00000021,
    Uint32x3 = 0x00000022,
    Uint32x4 = 0x00000023,
    Sint32 = 0x00000024,
    Sint32x2 = 0x00000025,
    Sint32x3 = 0x00000026,
    Sint32x4 = 0x00000027,
    Unorm10_10_10_2 = 0x00000028,
    Unorm8x4BGRA = 0x00000029,
    Force32 = 0x7FFFFFFF,
    _,
};
pub const VertexStepMode = enum(u32) {
    undef = 0x00000000,
    vertex = 0x00000001,
    instance = 0x00000002,
    force32 = 0x7FFFFFFF,
};
pub const WaitStatus = enum(u32) {
    success = 0x00000001,
    timed_out = 0x00000002,
    err = 0x00000003, // error -> err
    force32 = 0x7FFFFFFF,
};
pub const WGSLLanguageFeatureName = enum(u32) {
    readonly_and_readwrite_storage_textures = 0x00000001,
    packed_4x8_integer_dot_product = 0x00000002,
    UnrestrictedPointerParameters = 0x00000003,
    PointerCompositeAccess = 0x00000004,
    UniformBufferStandardLayout = 0x00000005,
    SubgroupId = 0x00000006,
    TextureAndSamplerLet = 0x00000007,
    SubgroupUniformity = 0x00000008,
    TextureFormatsTier1 = 0x00000009,
    LinearIndexing = 0x0000000A,
    Force32 = 0x7FFFFFFF,
};

// BitFlags

pub const BufferUsage = packed struct(u64) {
    pub const none: BufferUsage = .{};

    map_read: bool = false,
    map_write: bool = false,
    copy_src: bool = false,
    copy_dst: bool = false,
    index: bool = false,
    vertex: bool = false,
    uniform: bool = false,
    storage: bool = false,
    indirect: bool = false,
    query_resolve: bool = false,

    _pad: u54 = 0,
};

pub const ColorWriteMask = packed struct(u64) {
    pub const none: ColorWriteMask = .{};
    pub const all: ColorWriteMask = .{
        .red = true,
        .green = true,
        .blue = true,
        .alpha = true,
    };

    red: bool = false,
    green: bool = false,
    blue: bool = false,
    alpha: bool = false,

    _pad: u60 = 0,
};

pub const MapMode = packed struct(u64) {
    pub const none: MapMode = .{};

    read: bool = false,
    write: bool = false,

    _pad: u62 = 0,
};

pub const ShaderStage = packed struct(u64) {
    pub const none: ShaderStage = .{};

    vertex: bool = false,
    fragment: bool = false,
    compute: bool = false,

    _pad: u61 = 0,
};

pub const TextureUsage = packed struct(u64) {
    pub const none: TextureUsage = .{};

    copy_src: bool = false,
    copy_dst: bool = false,
    texture_binding: bool = false,
    storage_binding: bool = false,
    render_attachment: bool = false,
    transient_attachment: bool = false,

    _pad: u58 = 0,
};

pub const Proc = *const fn () callconv(.c) void;

// Callbacks

pub const BufferMapCallback = *const fn (
    status: MapAsyncStatus,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const CompilationInfoCallback = *const fn (
    status: CompilationInfoRequestStatus,
    compilation_info: *const CompilationInfo,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const CreateComputePipelineAsyncCallback = *const fn (
    status: CreatePipelineAsyncStatus,
    pipeline: ?*ComputePipeline,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const CreateRenderPipelineAsyncCallback = *const fn (
    status: CreatePipelineAsyncStatus,
    pipeline: ?*RenderPipeline,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const DeviceLostCallback = *const fn (
    device: *const ?*Device,
    reason: DeviceLostReason,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const PopErrorScopeCallback = *const fn (
    status: PopErrorScopeStatus,
    type: ErrorType,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const QueueWorkDoneCallback = *const fn (
    status: QueueWorkDoneStatus,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const RequestAdapterCallback = *const fn (
    status: RequestAdapterStatus,
    adapter: ?*Adapter,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const RequestDeviceCallback = *const fn (
    status: RequestDeviceStatus,
    device: ?*Device,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

pub const UncapturedErrorCallback = *const fn (
    device: *const ?*Device,
    type: ErrorType,
    message: StringView,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
) callconv(.c) void;

// Structs

pub const ChainedStruct = extern struct {
    next: ?*ChainedStruct = null,
    s_type: SType,
};

pub const BufferMapCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?BufferMapCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const CompilationInfoCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?CompilationInfoCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const CreateComputePipelineAsyncCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?CreateComputePipelineAsyncCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const CreateRenderPipelineAsyncCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?CreateRenderPipelineAsyncCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const DeviceLostCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?DeviceLostCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const PopErrorScopeCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?PopErrorScopeCallback = null,
    userdata1: ?*anyopaque,
    userdata2: ?*anyopaque,
};

pub const QueueWorkDoneCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?QueueWorkDoneCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const RequestAdapterCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?RequestAdapterCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const RequestDeviceCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    mode: CallbackMode = @fromBackingInt(0),
    callback: ?RequestDeviceCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const UncapturedErrorCallbackInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    callback: ?UncapturedErrorCallback = null,
    userdata1: ?*anyopaque = null,
    userdata2: ?*anyopaque = null,
};

pub const AdapterInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    vendor: StringView = .{},
    architecture: StringView = .{},
    device: StringView = .{},
    description: StringView = .{},
    backend_type: BackendType = .undef,
    adapter_type: AdapterType = @fromBackingInt(0),
    vendor_id: u32 = 0,
    device_id: u32 = 0,
    subgroup_min_size: u32 = 0,
    subgroup_max_size: u32 = 0,
};

pub const BlendComponent = extern struct {
    operation: BlendOperation = .undef,
    src_factor: BlendFactor = .undef,
    dst_factor: BlendFactor = .undef,
};

pub const BufferBindingLayout = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    type: BufferBindingType = .undef,
    has_dynamic_offset: u32 = wgpu_false,
    min_binding_size: u64 = 0,
};

pub const BufferDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    usage: BufferUsage = .none,
    size: u64 = 0,
    mapped_at_creation: Bool = wgpu_false,
};

pub const Color = extern struct {
    r: f64 = 0.0,
    g: f64 = 0.0,
    b: f64 = 0.0,
    a: f64 = 0.0,
};

pub const CommandBufferDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const CommandEncoderDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const CompatabilityModeLimits = extern struct {
    chain: ChainedStruct,
    max_storage_buffers_in_vertex_stage: u32 = limit_u32_undefined,
    max_storage_textures_in_vertex_stage: u32 = limit_u32_undefined,
    max_storage_buffers_in_fragment_stage: u32 = limit_u32_undefined,
    max_storage_textures_in_fragment_stage: u32 = limit_u32_undefined,
};

pub const CompilationMessage = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    message: StringView = .{},
    type: CompilationMessageType = @fromBackingInt(0),
    line_num: u64 = 0,
    line_pos: u64 = 0,
    offset: u64 = 0,
    length: u64 = 0,
};

pub const ConstantEntry = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    key: StringView = .{},
    value: f64 = 0.0,
};

pub const Extent3D = extern struct {
    width: u32 = 0,
    height: u32 = 1,
    depth_or_array_layers: u32 = 1,
};

pub const ExternalTextureBindingEntry = extern struct {
    chain: ChainedStruct = .{ .s_type = .external_texture_binding_entry },
    external_texture: ?*ExternalTexture = null,
};

pub const ExternalTextureBindingLayout = extern struct {
    chain: ChainedStruct = .{ .s_type = .external_texture_binding_layout },
};

pub const Future = extern struct {
    id: u64 = 0,
};

pub const InstanceLimits = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    timed_wait_any_max_count: usize = 0,
};

pub const MultisampleState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    count: u32 = 1,
    mask: u32 = 0xFFFFFFFF,
    alpha_to_coverage_enabled: Bool = wgpu_false,
};

pub const Origin3D = extern struct {
    x: u32 = 0,
    y: u32 = 0,
    z: u32 = 0,
};

pub const PassTimestampWrites = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    query_set: ?*QuerySet = null,
    beginning_of_pass_write_index: u32 = query_set_index_undefined,
    end_of_pass_write_index: u32 = query_set_index_undefined,
};

pub const PipelineLayoutDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    bind_group_layout_count: usize = 0,
    bind_group_layouts: ?[*]const *BindGroupLayout = null,
    immediate_size: u32 = 0,
};

pub const PrimitiveState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    topology: PrimitiveTopology = .undef,
    strip_index_format: IndexFormat = .undef,
    front_face: FrontFace = .undef,
    cull_mode: CullMode = .undef,
    unclipped_depth: Bool = wgpu_false,
};

pub const QuerySetDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    type: QueryType = @fromBackingInt(0),
    count: u32 = 0,
};

pub const QueueDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const RenderBundleDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const RenderBundleEncoderDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    color_format_count: usize = 0,
    color_formats: ?[*]const TextureFormat = null,
    depth_stencil_format: TextureFormat = .undef,
    sample_count: u32 = 1,
    depth_read_only: Bool = wgpu_false,
    stencil_read_only: Bool = wgpu_false,
};

pub const RenderPassDepthStencilAttachment = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    view: ?*TextureView = null,
    depth_load_op: LoadOp = .undef,
    depth_store_op: StoreOp = .undef,
    depth_clear_value: f32 = depth_clear_value_undefined,
    depth_read_only: Bool = wgpu_false,
    stencil_load_op: LoadOp = .undef,
    stencil_store_op: StoreOp = .undef,
    stencil_clear_value: u32 = 0,
    stencil_read_only: Bool = wgpu_false,
};

pub const RenderPassMaxDrawCount = extern struct {
    chain: ChainedStruct,
    max_draw_count: u64 = 50000000,
};

pub const RequestAdapterWebXROptions = extern struct {
    chain: ChainedStruct,
    xr_compatible: Bool = wgpu_false,
};

pub const SamplerBindingLayout = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    type: SamplerBindingType = .undef,
};

pub const SamplerDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    address_mode_u: AddressMode = .undef,
    address_mode_v: AddressMode = .undef,
    address_mode_w: AddressMode = .undef,
    mag_filter: FilterMode = .undef,
    min_filter: FilterMode = .undef,
    mipmap_filter: MipmapFilterMode = .undef,
    lod_min_clamp: f32 = 0.0,
    lod_max_clamp: f32 = 32.0,
    compare: CompareFunction = .undef,
    max_anisotropy: u16 = 1,
};

pub const ShaderSourceSpirv = extern struct {
    chain: ChainedStruct = .{ .s_type = .shader_source_spirv },
    code_size: u32 = 0,
    code: ?[*]const u32 = null,
};

pub const ShaderSourceWGSL = extern struct {
    chain: ChainedStruct,
    code: StringView = .{},
};

pub const StencilFaceState = extern struct {
    compare: CompareFunction = .undef,
    fail_op: StencilOperation = .undef,
    depth_fail_op: StencilOperation = .undef,
    pass_op: StencilOperation = .undef,
};

pub const StorageTextureBindingLayout = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    access: StorageTextureAccess = .undef,
    format: TextureFormat = .undef,
    view_dimension: TextureViewDimension = .undef,
};

pub const SupportedFeatures = extern struct {
    feature_count: usize = 0,
    features: ?[*]const FeatureName = null,
};

pub const SupportedInstanceFeatures = extern struct {
    feature_count: usize = 0,
    features: ?[*]const InstanceFeatureName = null,
};

pub const SupportedWGSLLanguageFeatures = extern struct {
    feature_count: usize = 0,
    features: ?[*]const WGSLLanguageFeatureName = null,
};

pub const SurfaceCapabilities = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    usages: TextureUsage = .none,
    format_count: usize = 0,
    formats: ?[*]const TextureFormat = null,
    present_mode_count: usize = 0,
    present_modes: ?[*]const PresentMode = null,
    alpha_mode_count: usize = 0,
    alpha_modes: ?[*]const CompositeAlphaMode = null,
};

pub const SurfaceColorManagement = extern struct {
    chain: ChainedStruct,
    color_space: PredefinedColorSpace = @fromBackingInt(0),
    tone_mapping_mode: ToneMappingMode = @fromBackingInt(0),
};

pub const SurfaceConfiguration = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    device: ?*Device = null,
    format: TextureFormat = .undef,
    usage: TextureUsage = .{ .render_attachment = true },
    width: u32 = 0,
    height: u32 = 0,
    view_format_count: usize = 0,
    view_formats: ?[*]const TextureFormat = null,
    alpha_mode: CompositeAlphaMode = .auto,
    present_mode: PresentMode = .undef,
};

pub const SurfaceSourceAndroidNativeWindow = extern struct {
    chain: ChainedStruct,
    window: ?*anyopaque = null,
};

pub const SurfaceSourceMetalLayer = extern struct {
    chain: ChainedStruct,
    layer: ?*anyopaque = null,
};

pub const SurfaceSourceWaylandSurface = extern struct {
    chain: ChainedStruct,
    display: ?*anyopaque = null,
    surface: ?*anyopaque = null,
};

pub const SurfaceSourceWindowsHWND = extern struct {
    chain: ChainedStruct,
    hinstance: ?*anyopaque = null,
    hwnd: ?*anyopaque = null,
};

pub const SurfaceSourceXCBWindow = extern struct {
    chain: ChainedStruct,
    connection: ?*anyopaque = null,
    window: u32 = 0,
};

pub const SurfaceSourceXlibWindow = extern struct {
    chain: ChainedStruct,
    display: ?*anyopaque = null,
    window: u64 = 0,
};

pub const SurfaceTexture = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    texture: ?*Texture = null,
    status: SurfaceGetCurrentTextureStatus = @fromBackingInt(0),
};

pub const TexelCopyBufferLayout = extern struct {
    offset: u64 = 0,
    bytes_per_row: u32 = copy_stride_undefined,
    rows_per_image: u32 = copy_stride_undefined,
};

pub const TextureBindingLayout = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    sample_type: TextureSampleType = .undef,
    view_dimension: TextureViewDimension = .undef,
    multisampled: Bool = wgpu_false,
};

pub const TextureBindingViewDimension = extern struct {
    chain: ChainedStruct,
    texture_binding_view_dimension: TextureViewDimension = .undef,
};

pub const TextureComponentSwizzle = extern struct {
    r: ComponentSwizzle = .undef,
    g: ComponentSwizzle = .undef,
    b: ComponentSwizzle = .undef,
    a: ComponentSwizzle = .undef,
};

pub const VertexAttribute = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    format: VertexFormat = @fromBackingInt(0),
    offset: u64 = 0,
    shader_location: u32 = 0,
};

pub const BindGroupEntry = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    binding: u32 = 0,
    buffer: ?*Buffer = null,
    offset: u64 = 0,
    size: u64 = whole_size,
    sampler: ?*Sampler = null,
    texture_view: ?*TextureView = null,
};

pub const BindGroupLayoutEntry = extern struct {
    next_in_Chain: ?*ChainedStruct = null,
    binding: u32 = 0,
    visibility: ShaderStage = .none,
    binding_array_size: u32 = 0,
    buffer: BufferBindingLayout = .{ .type = .binding_not_used },
    sampler: SamplerBindingLayout = .{ .type = .binding_not_used },
    texture: TextureBindingLayout = .{ .sample_type = .binding_not_used },
    storage_texture: StorageTextureBindingLayout = .{ .access = .binding_not_used },
};

pub const BlendState = extern struct {
    color: BlendComponent = .{},
    alpha: BlendComponent = .{},
};

pub const CompilationInfo = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    message_count: usize = 0,
    messages: ?[*]const CompilationMessage = null,
};

pub const ComputePassDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    timestamp_writes: ?[*]const PassTimestampWrites = null,
};

pub const ComputeState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    module: ?*ShaderModule = null,
    entry_point: StringView = .{},
    constant_count: usize = 0,
    constants: ?*const ConstantEntry = null,
};

pub const DepthStencilState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    format: TextureFormat = .undef,
    depth_write_enabled: OptionalBool = .undef,
    depth_compare: CompareFunction = .undef,
    stencil_front: StencilFaceState = .{},
    stencil_back: StencilFaceState = .{},
    stencil_read_mask: u32 = 0xFFFFFFFF,
    stencil_write_mask: u32 = 0xFFFFFFFF,
    depth_bias: i32 = 0,
    depth_bias_slope_scale: f32 = 0.0,
    depth_bias_clamp: f32 = 0.0,
};

pub const FutureWaitInfo = extern struct {
    future: Future = .{},
    completed: Bool = wgpu_false,
};

pub const InstanceDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    required_feature_count: usize = 0,
    required_features: ?[*]const InstanceFeatureName = null,
    required_limits: ?*const InstanceLimits = null,
};

pub const Limits = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    max_texture_dimension_1d: u32 = limit_u32_undefined,
    max_texture_dimension_2d: u32 = limit_u32_undefined,
    max_texture_dimension_3d: u32 = limit_u32_undefined,
    max_texture_array_layers: u32 = limit_u32_undefined,
    max_bind_groups: u32 = limit_u32_undefined,
    max_bind_groups_plus_vertex_buffers: u32 = limit_u32_undefined,
    max_bindings_per_bind_group: u32 = limit_u32_undefined,
    max_dynamic_uniform_buffers_per_pipeline_layout: u32 = limit_u32_undefined,
    max_dynamic_storage_buffers_per_pipeline_layout: u32 = limit_u32_undefined,
    max_sampled_textures_per_shader_stage: u32 = limit_u32_undefined,
    max_samplers_per_shader_stage: u32 = limit_u32_undefined,
    max_storage_buffers_per_shader_stage: u32 = limit_u32_undefined,
    max_storage_textures_per_shader_stage: u32 = limit_u32_undefined,
    max_uniform_buffers_per_shader_stage: u32 = limit_u32_undefined,
    max_uniform_buffer_binding_size: u64 = limit_u64_undefined,
    max_storage_buffer_binding_size: u64 = limit_u64_undefined,
    min_uniform_buffer_offset_alignment: u32 = limit_u32_undefined,
    min_storage_buffer_offset_alignment: u32 = limit_u32_undefined,
    max_vertex_buffers: u32 = limit_u32_undefined,
    max_buffer_size: u64 = limit_u64_undefined,
    max_vertex_attributes: u32 = limit_u32_undefined,
    max_vertex_buffer_array_stride: u32 = limit_u32_undefined,
    max_inter_stage_shader_variables: u32 = limit_u32_undefined,
    max_color_attachments: u32 = limit_u32_undefined,
    max_color_attachment_bytes_per_sample: u32 = limit_u32_undefined,
    max_compute_workgroup_storage_size: u32 = limit_u32_undefined,
    max_compute_invocations_per_workgroup: u32 = limit_u32_undefined,
    max_compute_workgroup_sizeX: u32 = limit_u32_undefined,
    max_compute_workgroup_sizeY: u32 = limit_u32_undefined,
    max_compute_workgroup_sizeZ: u32 = limit_u32_undefined,
    max_compute_workgroups_per_dimension: u32 = limit_u32_undefined,
    max_immediate_size: u32 = limit_u32_undefined,
};

pub const RenderPassColorAttachment = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    view: ?*TextureView = null,
    depth_slice: u32 = depth_slice_undefined,
    resolve_target: ?*TextureView = null,
    load_op: LoadOp = .undef,
    store_op: StoreOp = .undef,
    clear_value: Color = .{},
};

pub const RequestAdapterOptions = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    feature_level: FeatureLevel = .undef,
    power_preference: PowerPreference = .undef,
    force_fallback_adapter: Bool = wgpu_false,
    backend_type: BackendType = .undef,
    compatible_surface: ?*Surface = null,
};

pub const ShaderModuleDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const SurfaceDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
};

pub const TexelCopyBufferInfo = extern struct {
    layout: TexelCopyBufferLayout = .{},
    buffer: ?*Buffer = null,
};

pub const TexelCopyTextureInfo = extern struct {
    texture: ?*Texture = null,
    mip_level: u32 = 0,
    origin: Origin3D = .{},
    aspect: TextureAspect = .undef,
};

pub const TextureComponentSwizzleDescriptor = extern struct {
    chain: ChainedStruct,
    swizzle: TextureComponentSwizzle = .{},
};

pub const TextureDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    usage: TextureUsage = .none,
    dimension: TextureDimension = .undef,
    size: Extent3D = .{},
    format: TextureFormat = .undef,
    mip_level_count: u32 = 1,
    sample_count: u32 = 1,
    view_format_count: usize = 0,
    view_formats: ?[*]const TextureFormat = null,
};

pub const VertexBufferLayout = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    step_mode: VertexStepMode = .undef,
    array_stride: u64 = 0,
    attribute_count: usize = 0,
    attributes: ?[*]const VertexAttribute = null,
};

pub const BindGroupDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    layout: ?*BindGroupLayout = null,
    entry_count: usize = 0,
    entries: ?[*]const BindGroupEntry = null,
};

pub const BindGroupLayoutDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    entry_count: usize = 0,
    entries: ?[*]const BindGroupLayoutEntry = null,
};

pub const ColorTargetState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    format: TextureFormat = .undef,
    blend: ?*const BlendState = null,
    write_mask: ColorWriteMask = .all,
};

pub const ComputePipelineDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    layout: ?*PipelineLayout = null,
    compute: ComputeState = .{},
};

pub const DeviceDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    required_feature_count: usize = 0,
    required_features: ?[*]const FeatureName = null,
    required_limits: ?*const Limits = null,
    default_queue: QueueDescriptor = .{},
    device_lost_callback_info: DeviceLostCallbackInfo = .{},
    uncaptured_error_callback_info: UncapturedErrorCallbackInfo = .{},
};

pub const RenderPassDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    color_attachment_count: usize = 0,
    color_attachments: ?[*]const RenderPassColorAttachment = null,
    depth_stencil_attachment: ?*const RenderPassDepthStencilAttachment = null,
    occlusion_query_set: ?*QuerySet = null,
    timestamp_writes: ?*const PassTimestampWrites = null,
};

pub const TextureViewDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    format: TextureFormat = .undef,
    dimension: TextureViewDimension = .undef,
    base_mip_level: u32 = 0,
    mil_level_count: u32 = mip_level_count_undefined,
    base_array_layer: u32 = 0,
    array_layer_count: u32 = array_layer_count_undefined,
    aspect: TextureAspect = .undef,
    usage: TextureUsage = .none,
};

pub const VertexState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    module: ?*ShaderModule = null,
    entry_point: StringView = .{},
    constant_count: usize = 0,
    constants: ?[*]const ConstantEntry = null,
    buffer_count: usize = 0,
    buffers: ?[*]const VertexBufferLayout = null,
};

pub const FragmentState = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    module: ?*ShaderModule = null,
    entry_point: StringView = .{},
    constant_count: usize = 0,
    constants: ?[*]const ConstantEntry = null,
    target_count: usize = 0,
    targets: ?[*]const ColorTargetState = null,
};

pub const RenderPipelineDescriptor = extern struct {
    next_in_chain: ?*ChainedStruct = null,
    label: StringView = .{},
    layout: ?*PipelineLayout = null,
    vertex: VertexState = .{},
    primitive: PrimitiveState = .{},
    depth_stencil: ?*const DepthStencilState = null,
    multisample: MultisampleState = .{},
    fragment: ?*const FragmentState = null,
};

// Global functions

pub const createInstance = @extern(*const fn (descriptor: ?*const InstanceDescriptor) callconv(.c) ?*Instance, .{ .name = "wgpuCreateInstance" });
pub const getInstanceFeatures = @extern(*const fn (features: *SupportedFeatures) callconv(.c) void, .{ .name = "wgpuGetInstanceFeatures" });
pub const getInstanceLimits = @extern(*const fn (limits: *InstanceLimits) callconv(.c) Status, .{ .name = "wgpuGetInstanceLimits" });
pub const hasInstanceFeature = @extern(*const fn (feature: InstanceFeatureName) callconv(.c) Bool, .{ .name = "wgpuHasInstanceFeature" });
pub const getProcAddress = @extern(*const fn (proc_name: StringView) callconv(.c) Proc, .{ .name = "wgpuGetProcAddress" });

// Methods

pub const adapterGetFeatures = @extern(*const fn (adapter: *Adapter, features: *SupportedFeatures) callconv(.c) void, .{ .name = "wgpuAdapterGetFeatures" });
pub const adapterGetInfo = @extern(*const fn (adapter: *Adapter, info: *AdapterInfo) callconv(.c) Status, .{ .name = "wgpuAdapterGetInfo" });
pub const adapterGetLimits = @extern(*const fn (adapter: *Adapter, limits: *Limits) callconv(.c) Status, .{ .name = "wgpuAdapterGetLimits" });
pub const adapterHasFeature = @extern(*const fn (adapter: *Adapter, feature: FeatureName) callconv(.c) Bool, .{ .name = "wgpuAdapterHasFeature" });
pub const adapterRequestDevice = @extern(*const fn (adapter: *Adapter, descriptor: ?*DeviceDescriptor, callback_info: RequestDeviceCallbackInfo) callconv(.c) Future, .{ .name = "wgpuAdapterRequestDevice" });
pub const adapterAddRef = @extern(*const fn (adapter: *Adapter) callconv(.c) void, .{ .name = "wgpuAdapterAddRef" });
pub const adapterRelease = @extern(*const fn (adapter: *Adapter) callconv(.c) void, .{ .name = "wgpuAdapterRelease" });
pub const adapterInfoFreeMembers = @extern(*const fn (adapter_info: AdapterInfo) callconv(.c) void, .{ .name = "wgpuAdapterInfoFreeMembers" });
pub const bindGroupSetLabel = @extern(*const fn (bind_group: *BindGroup, label: StringView) callconv(.c) void, .{ .name = "wgpuBindGroupSetLabel" });
pub const bindGroupAddRef = @extern(*const fn (bind_groupo: *BindGroup) callconv(.c) void, .{ .name = "wgpuBindGroupAddRef" });
pub const bindGroupRelease = @extern(*const fn (bind_group: *BindGroup) callconv(.c) void, .{ .name = "wgpuBindGroupRelease" });
pub const bindGroupLayoutSetLabel = @extern(*const fn (bind_group_layout: *BindGroupLayout, label: StringView) callconv(.c) void, .{ .name = "wgpuBindGroupLayoutSetLabel" });
pub const bindGroupLayoutAddRef = @extern(*const fn (bind_group_layout: *BindGroupLayout) callconv(.c) void, .{ .name = "wgpuBindGroupLayoutAddRef" });
pub const bindGroupLayoutRelease = @extern(*const fn (bind_group_layout: *BindGroupLayout) callconv(.c) void, .{ .name = "wgpuBindGroupLayoutRelease" });
pub const bufferDestroy = @extern(*const fn (buffer: *Buffer) callconv(.c) void, .{ .name = "wgpuBufferDestroy" });
pub const bufferGetConstMappedRange = @extern(*const fn (buffer: *Buffer, offset: usize, size: usize) callconv(.c) ?*const anyopaque, .{ .name = "wgpuBufferGetConstMappedRange" });
pub const bufferGetMappedRange = @extern(*const fn (buffer: *Buffer, offset: usize, size: usize) callconv(.c) ?*anyopaque, .{ .name = "wgpuBufferGetMappedRange" });
pub const bufferGetMapState = @extern(*const fn (buffer: *Buffer) callconv(.c) BufferMapState, .{ .name = "wgpuBufferGetMapState" });
pub const bufferGetSize = @extern(*const fn (buffer: *Buffer) callconv(.c) u64, .{ .name = "wgpuBufferGetSize" });
pub const bufferGetUsage = @extern(*const fn (buffer: *Buffer) callconv(.c) BufferUsage, .{ .name = "wgpuBufferGetUsage" });
pub const bufferMapAsync = @extern(*const fn (buffer: *Buffer, mode: MapMode, offset: usize, size: usize, callback_info: BufferMapCallbackInfo) callconv(.c) Future, .{ .name = "wgpuBufferMapAsync" });
pub const bufferReadMappedRange = @extern(*const fn (buffer: *Buffer, offset: usize, data: ?*anyopaque, size: usize) callconv(.c) Status, .{ .name = "wgpuBufferReadMappedRange" });
pub const bufferSetLabel = @extern(*const fn (buffer: *Buffer, label: StringView) callconv(.c) void, .{ .name = "wgpuBufferSetLabel" });
pub const bufferUnmap = @extern(*const fn (buffer: *Buffer) callconv(.c) void, .{ .name = "wgpuBufferUnmap" });
pub const bufferWriteMappedRange = @extern(*const fn (buffer: *Buffer, offset: usize, data: ?*const anyopaque, size: usize) callconv(.c) Status, .{ .name = "wgpuBufferWriteMappedRange" });
pub const bufferAddRef = @extern(*const fn (buffer: *Buffer) callconv(.c) void, .{ .name = "wgpuBufferAddRef" });
pub const bufferRelease = @extern(*const fn (buffer: *Buffer) callconv(.c) void, .{ .name = "wgpuBufferRelease" });
pub const commandEncoderBeginComputePass = @extern(*const fn (command_encoder: *CommandEncoder, descriptor: ?*const ComputePassDescriptor) callconv(.c) *ComputePassEncoder, .{ .name = "wgpuCommandEncoderBeginComputePass" });
pub const commandEncoderBeginRenderPass = @extern(*const fn (command_encoder: *CommandEncoder, descriptor: *const RenderPassDescriptor) callconv(.c) *RenderPassEncoder, .{ .name = "wgpuCommandEncoderBeginRenderPass" });
pub const commandEncoderClearBuffer = @extern(*const fn (command_encoder: *CommandEncoder, buffer: *Buffer, offfset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuCommandEncoderClearBuffer" });
pub const commandEncoderCopyBufferToBuffer = @extern(*const fn (command_encoder: *CommandEncoder, source: *Buffer, source_offset: u64, destination: *Buffer, destination_offset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuCommandEncoderCopyBufferToBuffer" });
pub const commandEncoderCopyBufferToTexture = @extern(*const fn (command_encoder: *CommandEncoder, source: *const TexelCopyTextureInfo, destination: *const TexelCopyBufferInfo, copy_size: *const Extent3D) callconv(.c) void, .{ .name = "wgpuCommandEncoderCopyBufferToTexture" });
pub const commandEncoderCopyTextureToTexture = @extern(*const fn (command_encoder: *CommandEncoder, source: *const TexelCopyTextureInfo, destination: *const TexelCopyTextureInfo, copy_size: *const Extent3D) callconv(.c) void, .{ .name = "wgpuCommandEncoderCopyTextureToTexture" });
pub const commandEncoderFinish = @extern(*const fn (command_encoder: *CommandEncoder, descriptor: ?*const CommandBufferDescriptor) callconv(.c) *CommandBuffer, .{ .name = "wgpuCommandEncoderFinish" });
pub const commandEncoderInsertDebugMarker = @extern(*const fn (command_encoder: *CommandEncoder, marker_label: StringView) callconv(.c) void, .{ .name = "wgpuCommandEncoderInsertDebugMarker" });
pub const commandEncoderPopDebugGroup = @extern(*const fn (command_encoder: *CommandEncoder) callconv(.c) void, .{ .name = "wgpuCommandEncoderPopDebugGroup" });
pub const commandEncoderPushDebugGroup = @extern(*const fn (command_encoder: *CommandEncoder, group_label: StringView) callconv(.c) void, .{ .name = "wgpuCommandEncoderPushDebugGroup" });
pub const commandEncoderResolveQuerySet = @extern(*const fn (command_encoder: *CommandEncoder, query_set: *QuerySet, first_query: u32, query_count: u32, destination: *Buffer, destination_offset: u64) callconv(.c) void, .{ .name = "wgpuCommandEncoderResolveQuerySet" });
pub const commandEncoderSetLabel = @extern(*const fn (command_encoder: *CommandEncoder, label: StringView) callconv(.c) void, .{ .name = "wgpuCommandEncoderSetLabel" });
pub const commandEncoderWriteTimestamp = @extern(*const fn (command_encoder: *CommandEncoder, query_set: *QuerySet, query_index: u32) callconv(.c) void, .{ .name = "wgpuCommandEncoderWriteTimestamp" });
pub const commandEncoderAddRef = @extern(*const fn (command_encoder: *CommandEncoder) callconv(.c) void, .{ .name = "wgpuCommandEncoderAddRef" });
pub const commandEncoderRelease = @extern(*const fn (command_encoder: *CommandEncoder) callconv(.c) void, .{ .name = "wgpuCommandEncoderRelease" });
pub const computePassEncoderDispatchWorkgroups = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, workgroup_count_x: u32, workgroup_count_y: u32, workgroup_count_z: u32) callconv(.c) void, .{ .name = "wgpuComputePassEncoderDispatchWorkgroups" });
pub const computePassEncoderDispatchWorkgroupsIndirect = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, indirect_buffer: *Buffer, indirect_offset: u64) callconv(.c) void, .{ .name = "wgpuComputePassEncoderDispatchWorkgroupsIndirect" });
pub const computePassEncoderEnd = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder) callconv(.c) void, .{ .name = "wgpuComputePassEncoderEnd" });
pub const computePassEncoderInsertDebugMarker = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, marker_label: StringView) callconv(.c) void, .{ .name = "wgpuComputePassEncoderInsertDebugMarker" });
pub const computePassEncoderPopDebugGroup = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder) callconv(.c) void, .{ .name = "wgpuComputePassEncoderPopDebugGroup" });
pub const computePassEncoderPushDebugGroup = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, group_label: StringView) callconv(.c) void, .{ .name = "wgpuComputePassEncoderPushDebugGroup" });
pub const computePassEncoderSetBindGroup = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, group_index: u32, group: ?*BindGroup, dynamic_offset_count: usize, dynamic_offset: ?*const u32) callconv(.c) void, .{ .name = "wgpuComputePassEncoderSetBindGroup" });
pub const computePassEncoderSetImmediates = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, offset: u32, data: ?*const anyopaque, size: usize) callconv(.c) void, .{ .name = "wgpuComputePassEncoderSetImmediates" });
pub const computePassEncoderSetLabel = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, label: StringView) callconv(.c) void, .{ .name = "wgpuComputePassEncoderSetLabel" });
pub const computePassEncoderSetPipeline = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder, pipeline: *ComputePipeline) callconv(.c) void, .{ .name = "wgpuComputePassEncoderSetPipeline" });
pub const computePassEncoderAddRef = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder) callconv(.c) void, .{ .name = "wgpuComputePassEncoderAddRef" });
pub const computePassEncoderRelease = @extern(*const fn (compute_pass_encoder: *ComputePassEncoder) callconv(.c) void, .{ .name = "wgpuComputePassEncoderRelease" });
pub const computePipelineGetBindGroupLayout = @extern(*const fn (compute_pipeline: ?*ComputePipeline, group_index: u32) callconv(.c) *BindGroupLayout, .{ .name = "wgpuComputePipelineGetBindGroupLayout" });
pub const computePipelineSetLabel = @extern(*const fn (compute_pipeline: *ComputePipeline, label: StringView) callconv(.c) void, .{ .name = "wgpuComputePipelineSetLabel" });
pub const computePipelineAddRef = @extern(*const fn (compute_pipeline: *ComputePipeline) callconv(.c) void, .{ .name = "wgpuComputePipelineAddRef" });
pub const computePipelineRelease = @extern(*const fn (compute_pipeline: *ComputePipeline) callconv(.c) void, .{ .name = "wgpuComputePipelineRelease" });
pub const deviceCreateBindGroup = @extern(*const fn (device: *Device, descriptor: *const BindGroupDescriptor) callconv(.c) *BindGroup, .{ .name = "wgpuDeviceCreateBindGroup" });
pub const deviceCreateBindGroupLayout = @extern(*const fn (device: *Device, descriptor: *const BindGroupLayoutDescriptor) callconv(.c) ?*BindGroupLayout, .{ .name = "wgpuDeviceCreateBindGroupLayout" });
pub const deviceCreateBuffer = @extern(*const fn (device: *Device, descriptor: *const BufferDescriptor) callconv(.c) ?*Buffer, .{ .name = "wgpuDeviceCreateBuffer" });
pub const deviceCreateCommandEncoder = @extern(*const fn (device: *Device, descriptor: ?*const CommandEncoderDescriptor) callconv(.c) *CommandEncoder, .{ .name = "wgpuDeviceCreateCommandEncoder" });
pub const deviceCreateComputePipeline = @extern(*const fn (device: *Device, descriptor: *const ComputePipelineDescriptor) callconv(.c) *ComputePipeline, .{ .name = "wgpuDeviceCreateComputePipeline" });
pub const deviceCreateComputePipelineAsync = @extern(*const fn (device: *Device, descriptor: *const ComputePipelineDescriptor, callback_info: CreateComputePipelineAsyncCallbackInfo) callconv(.c) Future, .{ .name = "wgpuDeviceCreateComputePipelineAsync" });
pub const deviceCreatePipelineLayout = @extern(*const fn (device: *Device, descriptor: *const PipelineLayoutDescriptor) callconv(.c) *PipelineLayout, .{ .name = "wgpuDeviceCreatePipelineLayout" });
pub const deviceCreateQuerySet = @extern(*const fn (device: *Device, descriptor: *const QuerySetDescriptor) callconv(.c) *QuerySet, .{ .name = "wgpuDeviceCreateQuerySet" });
pub const deviceCreateRenderBundleEncoder = @extern(*const fn (device: *Device, descriptor: *const RenderBundleEncoderDescriptor) callconv(.c) *RenderBundleEncoder, .{ .name = "wgpuDeviceCreateRenderBundleEncoder" });
pub const deviceCreateRenderPipeline = @extern(*const fn (device: *Device, descriptor: *const RenderPipelineDescriptor) callconv(.c) *RenderPipeline, .{ .name = "wgpuDeviceCreateRenderPipeline" });
pub const deviceCreateRenderPipelineAsync = @extern(*const fn (device: *Device, descriptor: *const RenderPipelineDescriptor, callback_info: CreateRenderPipelineAsyncCallbackInfo) callconv(.c) Future, .{ .name = "wgpuDeviceCreateRenderPipelineAsync" });
pub const deviceCreateSampler = @extern(*const fn (device: *Device, descriptor: *const SamplerDescriptor) callconv(.c) *Sampler, .{ .name = "wgpuDeviceCreateSampler" });
pub const deviceCreateShaderModule = @extern(*const fn (device: *Device, descriptor: *const ShaderModuleDescriptor) callconv(.c) *ShaderModule, .{ .name = "wgpuDeviceCreateShaderModule" });
pub const deviceCreateTexture = @extern(*const fn (device: *Device, descriptor: *const TextureDescriptor) callconv(.c) *Texture, .{ .name = "wgpuDeviceCreateTexture" });
pub const deviceDestroy = @extern(*const fn (device: *Device) callconv(.c) void, .{ .name = "wgpuDeviceDestroy" });
pub const deviceGetAdapterInfo = @extern(*const fn (device: *Device, adapter_info: *AdapterInfo) callconv(.c) Status, .{ .name = "wgpuDeviceGetAdapterInfo" });
pub const deviceGetFeatures = @extern(*const fn (device: *Device, features: *SupportedFeatures) callconv(.c) void, .{ .name = "wgpuDeviceGetFeatures" });
pub const deviceGetLimits = @extern(*const fn (device: *Device, limits: *Limits) callconv(.c) Status, .{ .name = "wgpuDeviceGetLimits" });
pub const deviceGetLostFuture = @extern(*const fn (device: *Device) callconv(.c) Future, .{ .name = "wgpuDeviceGetLostFuture" });
pub const deviceGetQueue = @extern(*const fn (device: *Device) callconv(.c) *Queue, .{ .name = "wgpuDeviceGetQueue" });
pub const deviceHasFeature = @extern(*const fn (device: *Device, feature: FeatureName) callconv(.c) Bool, .{ .name = "wgpuDeviceHasFeature" });
pub const devicePopErrorScope = @extern(*const fn (device: *Device, callback_info: PopErrorScopeCallbackInfo) callconv(.c) Future, .{ .name = "wgpuDevicePopErrorScope" });
pub const devicePushErrorScope = @extern(*const fn (device: *Device, filter: ErrorFilter) callconv(.c) void, .{ .name = "wgpuDevicePushErrorScope" });
pub const deviceSetLabel = @extern(*const fn (device: *Device, label: StringView) callconv(.c) void, .{ .name = "wgpuDeviceSetLabel" });
pub const deviceAddRef = @extern(*const fn (device: *Device) callconv(.c) void, .{ .name = "wgpuDeviceAddRef" });
pub const deviceRelease = @extern(*const fn (device: *Device) callconv(.c) void, .{ .name = "wgpuDeviceRelease" });
pub const externalTextureSetLabel = @extern(*const fn (external_texture: *ExternalTexture, label: StringView) callconv(.c) void, .{ .name = "wgpuExternalTextureSetLabel" });
pub const externalTextureAddRef = @extern(*const fn (external_texture: *ExternalTexture) callconv(.c) void, .{ .name = "wgpuExternalTextureAddRef" });
pub const externalTextureRelease = @extern(*const fn (external_texture: *ExternalTexture) callconv(.c) void, .{ .name = "wgpuExternalTextureRelease" });
pub const instanceCreateSurface = @extern(*const fn (instance: *Instance, descriptor: *const SurfaceDescriptor) callconv(.c) *Surface, .{ .name = "wgpuInstanceCreateSurface" });
pub const instanceGetWGSLLanguageFeatures = @extern(*const fn (instance: *Instance, features: *SupportedWGSLLanguageFeatures) callconv(.c) void, .{ .name = "wgpuInstanceGetWGSLLanguageFeatures" });
pub const instanceHasWGSLLanguageFeature = @extern(*const fn (instance: *Instance, feature: WGSLLanguageFeatureName) callconv(.c) Bool, .{ .name = "wgpuInstanceHasWGSLLanguageFeature" });
pub const instanceProcessEvents = @extern(*const fn (instance: *Instance) callconv(.c) void, .{ .name = "wgpuInstanceProcessEvents" });
pub const instanceRequestAdapter = @extern(*const fn (instance: *Instance, options: ?*const RequestAdapterOptions, callback_info: RequestAdapterCallbackInfo) callconv(.c) Future, .{ .name = "wgpuInstanceRequestAdapter" });
pub const instanceWaitAny = @extern(*const fn (instance: *Instance, future_count: usize, futures: ?*FutureWaitInfo, timeout_ns: u64) callconv(.c) WaitStatus, .{ .name = "wgpuInstanceWaitAny" });
pub const instanceAddRef = @extern(*const fn (instance: *Instance) callconv(.c) void, .{ .name = "wgpuInstanceAddRef" });
pub const instanceRelease = @extern(*const fn (instance: *Instance) callconv(.c) void, .{ .name = "wgpuInstanceRelease" });
pub const pipelineLayoutSetLabel = @extern(*const fn (pipeline_layout: *PipelineLayout, label: StringView) callconv(.c) void, .{ .name = "wgpuPipelineLayoutSetLabel" });
pub const pipelineLayoutAddRef = @extern(*const fn (pipeline_layout: *PipelineLayout) callconv(.c) void, .{ .name = "wgpuPipelineLayoutAddRef" });
pub const pipelineLayoutRelease = @extern(*const fn (pipeline_layout: *PipelineLayout) callconv(.c) void, .{ .name = "wgpuPipelineLayoutRelease" });
pub const querySetDestroy = @extern(*const fn (query_set: *QuerySet) callconv(.c) void, .{ .name = "wgpuQuerySetDestroy" });
pub const querySetGetType = @extern(*const fn (query_set: *QuerySet) callconv(.c) QueryType, .{ .name = "wgpuQuerySetGetType" });
pub const querySetSetLabel = @extern(*const fn (query_set: *QuerySet, label: StringView) callconv(.c) void, .{ .name = "wgpuQuerySetSetLabel" });
pub const querySetAddRef = @extern(*const fn (query_set: *QuerySet) callconv(.c) void, .{ .name = "wgpuQuerySetAddRef" });
pub const querySetRelease = @extern(*const fn (query_set: *QuerySet) callconv(.c) void, .{ .name = "wgpuQuerySetRelease" });
pub const queueOnSubmittedWorkDone = @extern(*const fn (queue: *Queue, callback_info: QueueWorkDoneCallbackInfo) callconv(.c) Future, .{ .name = "wgpuQueueOnSubmittedWorkDone" });
pub const queueSetLabel = @extern(*const fn (queue: *Queue, label: StringView) callconv(.c) void, .{ .name = "wgpuQueueSetLabel" });
pub const queueSubmit = @extern(*const fn (queue: *Queue, command_count: usize, commands: [*]const *CommandBuffer) callconv(.c) void, .{ .name = "wgpuQueueSubmit" });
pub const queueWriteBuffer = @extern(*const fn (queue: *Queue, buffer: *Buffer, buffer_offset: u64, data: ?*const anyopaque, size: usize) callconv(.c) void, .{ .name = "wgpuQueueWriteBuffer" });
pub const queueWriteTexture = @extern(*const fn (queue: *Queue, destination: *const TexelCopyTextureInfo, data: *const anyopaque, data_size: usize, data_layout: *const TexelCopyBufferLayout, write_size: *const Extent3D) callconv(.c) void, .{ .name = "wgpuQueueWriteTexture" });
pub const queueAddRef = @extern(*const fn (queue: *Queue) callconv(.c) void, .{ .name = "wgpuQueueAddRef" });
pub const queueRelease = @extern(*const fn (queue: *Queue) callconv(.c) void, .{ .name = "wgpuQueueRelease" });
pub const renderBundleSetLabel = @extern(*const fn (render_bundle: *RenderBundle, label: StringView) callconv(.c) void, .{ .name = "wgpuRenderBundleSetLabel" });
pub const renderBundleAddRef = @extern(*const fn (render_bundle: *RenderBundle) callconv(.c) void, .{ .name = "wgpuRenderBundleAddRef" });
pub const renderBundleRelease = @extern(*const fn (render_bundle: *RenderBundle) callconv(.c) void, .{ .name = "wgpuRenderBundleRelease" });
pub const renderBundleEncoderDraw = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, vertex_count: u32, instance_count: u32, first_vertex: u32, first_instance: u32) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderDraw" });
pub const renderBundleEncoderDrawIndexed = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, index_count: u32, instance_count: u32, first_index: u32, base_bbvertex: i32, first_instance: u32) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderDrawIndexed" });
pub const renderBundleEncoderDrawIndexedIndirect = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, indirect_buffer: *Buffer, indirect_offset: u64) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderDrawIndexedIndirect" });
pub const renderBundleEncoderDrawIndirect = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, indirect_buffer: *Buffer, indirect_offset: u64) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderDrawIndirect" });
pub const renderBundleEncoderFinish = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, descriptor: ?*const RenderBundleDescriptor) callconv(.c) *RenderBundle, .{ .name = "wgpuRenderBundleEncoderFinish" });
pub const renderBundleEncoderInsertDebugMarker = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, marker_label: StringView) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderInsertDebugMarker" });
pub const renderBundleEncoderPopDebugGroup = @extern(*const fn (render_bundle_encpder: *RenderBundleEncoder) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderPopDebugGroup" });
pub const renderBundleEncoderPushDebugGroup = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, group_label: StringView) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderPushDebugGroup" });
pub const renderBundleEncoderSetBindGroup = @extern(*const fn (render_buhndle_encoder: *RenderBundleEncoder, group_index: u32, group: ?*BindGroup, dynamic_offset_count: usize, dynamic_offsets: *const u32) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetBindGroup" });
pub const renderBundleEncoderSetImmediates = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, offset: u32, data: *const anyopaque, size: usize) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetImmediates" });
pub const renderBundleEncoderSetIndexBuffer = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, buffer: *Buffer, format: IndexFormat, offset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetIndexBuffer" });
pub const renderBundleEncoderSetLabel = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, lable: StringView) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetLabel" });
pub const renderBundleEncoderSetPipeline = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, pipeline: *RenderPipeline) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetPipeline" });
pub const renderBundleEncoderSetVertexBuffer = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder, slot: u32, buffer: ?*Buffer, offset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderSetVertexBuffer" });
pub const renderBundleEncoderAddRef = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderAddRef" });
pub const renderBundleEncoderRelease = @extern(*const fn (render_bundle_encoder: *RenderBundleEncoder) callconv(.c) void, .{ .name = "wgpuRenderBundleEncoderRelease" });
pub const renderPassEncoderBeginOcclusionQuery = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, query_index: u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderBeginOcclusionQuery" });
pub const renderPassEncoderDraw = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, vertex_count: u32, instance_count: u32, first_vertex: u32, first_instance: u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderDraw" });
pub const renderPassEncoderDrawIndexed = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, index_count: u32, instance_count: u32, first_index: u32, base_vertex: i32, first_instance: u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderDrawIndexed" });
pub const renderPassEncoderDrawIndexedIndirect = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, indirect_buffer: *Buffer, indirect_offset: u64) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderDrawIndexedIndirect" });
pub const renderPassEncoderDrawIndirect = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, indirect_buffer: *Buffer, indirect_offset: u64) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderDrawIndirect" });
pub const renderPassEncoderEnd = @extern(*const fn (render_pass_encoder: *RenderPassEncoder) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderEnd" });
pub const renderPassEncoderEndOcclusionQuery = @extern(*const fn (render_pass_encoder: *RenderPassEncoder) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderEndOcclusionQuery" });
pub const renderPassEncoderExecuteBundles = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, bundle_count: usize, bundles: *const *RenderBundle) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderExecuteBundles" });
pub const renderPassEncoderInsertDebugMarker = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, marker_label: StringView) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderInsertDebugMarker" });
pub const renderPassEncoderPopDebugGroup = @extern(*const fn (render_pass_encoder: *RenderPassEncoder) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderPopDebugGroup" });
pub const renderPassEncoderPushDebugGroup = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, group_label: StringView) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderPushDebugGroup" });
pub const renderPassEncoderSetBindGroup = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, group_index: u32, group: ?*BindGroup, dynamic_offset_count: usize, dynamic_offsets: *const u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetBindGroup" });
pub const renderPassEncoderSetBlendConstant = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, color: *const Color) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetBlendConstant" });
pub const renderPassEncoderSetImmediates = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, offset: u32, data: *const anyopaque, size: usize) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetImmediates" });
pub const renderPassEncoderSetIndexBuffer = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, buffer: *Buffer, format: IndexFormat, offset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetIndexBuffer" });
pub const renderPassEncoderSetLabel = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, label: StringView) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetLabel" });
pub const renderPassEncoderSetPipeline = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, pipeline: *RenderPipeline) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetPipeline" });
pub const renderPassEncoderSetScissorRect = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, x: u32, y: u32, width: u32, height: u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetScissorRect" });
pub const renderPassEncoderSetStencilReference = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, reference: u32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetStencilReference" });
pub const renderPassEncoderSetVertexBuffer = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, slot: u32, buffer: ?*Buffer, offset: u64, size: u64) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetVertexBuffer" });
pub const renderPassEncoderSetViewport = @extern(*const fn (render_pass_encoder: *RenderPassEncoder, x: f32, y: f32, width: f32, height: f32, min_depth: f32, max_depth: f32) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderSetViewport" });
pub const renderPassEncoderAddRef = @extern(*const fn (render_pass_encoder: *RenderPassEncoder) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderAddRef" });
pub const renderPassEncoderRelease = @extern(*const fn (render_pass_encoder: *RenderPassEncoder) callconv(.c) void, .{ .name = "wgpuRenderPassEncoderRelease" });
pub const renderPipelineGetBindGroupLayout = @extern(*const fn (render_pipeline: *RenderPipeline, group_index: u32) callconv(.c) *BindGroupLayout, .{ .name = "wgpuRenderPipelineGetBindGroupLayout" });
pub const renderPipelineSetLabel = @extern(*const fn (render_pipeline: *RenderPipeline, lable: StringView) callconv(.c) void, .{ .name = "wgpuRenderPipelineSetLabel" });
pub const renderPipelineAddRef = @extern(*const fn (render_pipeline: *RenderPipeline) callconv(.c) void, .{ .name = "wgpuRenderPipelineAddRef" });
pub const renderPipelineRelease = @extern(*const fn (render_pipeline: *RenderPipeline) callconv(.c) void, .{ .name = "wgpuRenderPipelineRelease" });
pub const samplerSetLabel = @extern(*const fn (sampler: *Sampler, label: StringView) callconv(.c) void, .{ .name = "wgpuSamplerSetLabel" });
pub const samplerAddRef = @extern(*const fn (sampler: *Sampler) callconv(.c) void, .{ .name = "wgpuSamplerAddRef" });
pub const samplerRelease = @extern(*const fn (sampler: *Sampler) callconv(.c) void, .{ .name = "wgpuSamplerRelease" });
pub const shaderModuleGetCompilationInfo = @extern(*const fn (shader_module: *ShaderModule, callback_info: CompilationInfoCallbackInfo) callconv(.c) Future, .{ .name = "wgpuShaderModuleGetCompilationInfo" });
pub const shaderModuleSetLabel = @extern(*const fn (shader_module: *ShaderModule, label: StringView) callconv(.c) void, .{ .name = "wgpuShaderModuleSetLabel" });
pub const shaderModuleAddRef = @extern(*const fn (shader_module: *ShaderModule) callconv(.c) void, .{ .name = "wgpuShaderModuleAddRef" });
pub const shaderModuleRelease = @extern(*const fn (shader_module: *ShaderModule) callconv(.c) void, .{ .name = "wgpuShaderModuleRelease" });
pub const supportedFeaturesFreeMembers = @extern(*const fn (supported_features: SupportedFeatures) callconv(.c) void, .{ .name = "wgpuSupportedFeaturesFreeMembers" });
pub const supportedInstanceFeaturesFreeMembers = @extern(*const fn (supported_instance_features: SupportedInstanceFeatures) callconv(.c) void, .{ .name = "wgpuSupportedInstanceFeaturesFreeMembers" });
pub const supportedWGSLLanguageFeaturesFreeMembers = @extern(*const fn (supported_wgsl_language_features: SupportedWGSLLanguageFeatures) callconv(.c) void, .{ .name = "wgpuSupportedWGSLLanguageFeaturesFreeMembers" });
pub const surfaceConfigure = @extern(*const fn (surface: *Surface, config: *const SurfaceConfiguration) callconv(.c) void, .{ .name = "wgpuSurfaceConfigure" });
pub const surfaceGetCapabilities = @extern(*const fn (surface: *Surface, adapter: *Adapter, capabilities: *SurfaceCapabilities) callconv(.c) Status, .{ .name = "wgpuSurfaceGetCapabilities" });
pub const surfaceGetCurrentTexture = @extern(*const fn (surface: *Surface, surface_texture: *SurfaceTexture) callconv(.c) void, .{ .name = "wgpuSurfaceGetCurrentTexture" });
pub const surfacePresent = @extern(*const fn (surface: *Surface) callconv(.c) Status, .{ .name = "wgpuSurfacePresent" });
pub const surfaceSetLabel = @extern(*const fn (surface: *Surface, label: StringView) callconv(.c) void, .{ .name = "wgpuSurfaceSetLabel" });
pub const surfaceUnconfigure = @extern(*const fn (surface: *Surface) callconv(.c) void, .{ .name = "wgpuSurfaceUnconfigure" });
pub const surfaceAddRef = @extern(*const fn (surface: *Surface) callconv(.c) void, .{ .name = "wgpuSurfaceAddRef" });
pub const surfaceRelease = @extern(*const fn (surface: *Surface) callconv(.c) void, .{ .name = "wgpuSurfaceRelease" });
pub const surfaceCapabilitiesFreeMembers = @extern(*const fn (surface_capabilities: SurfaceCapabilities) callconv(.c) void, .{ .name = "wgpuSurfaceCapabilitiesFreeMembers" });
pub const textureCreateView = @extern(*const fn (texture: *Texture, descriptor: ?*const TextureViewDescriptor) callconv(.c) *TextureView, .{ .name = "wgpuTextureCreateView" });
pub const textureDestroy = @extern(*const fn (texture: *Texture) callconv(.c) void, .{ .name = "wgpuTextureDestroy" });
pub const textureGetDepthOrArrayLayers = @extern(*const fn (texture: *Texture) callconv(.c) u32, .{ .name = "wgpuTextureGetDepthOrArrayLayers" });
pub const textureGetDimension = @extern(*const fn (texture: *Texture) callconv(.c) TextureDimension, .{ .name = "wgpuTextureGetDimension" });
pub const textureGetFormat = @extern(*const fn (texture: *Texture) callconv(.c) TextureFormat, .{ .name = "wgpuTextureGetFormat" });
pub const textureGetHeight = @extern(*const fn (texture: *Texture) callconv(.c) u32, .{ .name = "wgpuTextureGetHeight" });
pub const textureGetMipLevelCount = @extern(*const fn (texture: *Texture) callconv(.c) u32, .{ .name = "wgpuTextureGetMipLevelCount" });
pub const textureGetSampleCount = @extern(*const fn (texture: *Texture) callconv(.c) u32, .{ .name = "wgpuTextureGetSampleCount" });
pub const textureGetTextureBindingViewDimension = @extern(*const fn (texture: *Texture) callconv(.c) TextureViewDimension, .{ .name = "wgpuTextureGetTextureBindingViewDimension" });
pub const textureGetUsage = @extern(*const fn (texture: *Texture) callconv(.c) TextureUsage, .{ .name = "wgpuTextureGetUsage" });
pub const textureGetWidth = @extern(*const fn (texture: *Texture) callconv(.c) u32, .{ .name = "wgpuTextureGetWidth" });
pub const textureSetLabel = @extern(*const fn (texture: *Texture, lable: StringView) callconv(.c) void, .{ .name = "wgpuTextureSetLabel" });
pub const textureAddRef = @extern(*const fn (texture: *Texture) callconv(.c) void, .{ .name = "wgpuTextureAddRef" });
pub const textureRelease = @extern(*const fn (texture: *Texture) callconv(.c) void, .{ .name = "wgpuTextureRelease" });
pub const textureViewSetLabel = @extern(*const fn (texture_view: *TextureView, label: StringView) callconv(.c) void, .{ .name = "wgpuTextureViewSetLabel" });
pub const textureViewAddRef = @extern(*const fn (texture_view: *TextureView) callconv(.c) void, .{ .name = "wgpuTextureViewAddRef" });
pub const textureViewRelease = @extern(*const fn (texture_view: *TextureView) callconv(.c) void, .{ .name = "wgpuTextureViewRelease" });

test "verify abi" {
    std.testing.refAllDecls(@This());
}
