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
pub const Sample = opaque {};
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
pub const ErrorScopeStatus = enum(u32) {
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
pub const StencilOperation = enum(32) {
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

    _pad: 62 = 0,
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

test "verify abi" {
    std.testing.refAllDecls(@This());
}
