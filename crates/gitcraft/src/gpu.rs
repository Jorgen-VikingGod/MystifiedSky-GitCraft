//! Which GPU draws the window.
//!
//! GitCraft prefers the power-saving GPU. On a laptop with an integrated and a discrete GPU,
//! though, an external monitor is often wired to the discrete one. A window there that the
//! integrated GPU draws has every frame copied across to the other GPU, and on Windows those
//! frames can arrive half drawn: the window flickers whenever hovering repaints it. So on Windows
//! the window is drawn on the GPU that drives the display it opens on, which is still the
//! integrated GPU on the laptop's own screen. Elsewhere, and when that GPU can't be told, the
//! power-saving GPU draws as before. `WGPU_POWER_PREF` decides instead when it is set.

use craft_window::restore::Placement;
use egui_wgpu::wgpu;

/// A GPU's PCI vendor and device IDs, as `wgpu::AdapterInfo` reports them.
pub type PciIds = (u32, u32);

/// The window's rectangle (left, top, right, bottom) in physical pixels, where `placement` opens
/// it: its outer position and the size of its client area. That is the whole window when
/// GitCraft draws its own frame, as it does on Windows unless the system title bar is chosen.
pub fn window_rect(placement: &Placement) -> Option<[i32; 4]> {
    let [x, y] = placement.position_px?;
    let [w, h] = placement.normal.size.map(|v| (v * placement.scale).round() as i32);
    Some([x, y, x + w, y + h])
}

/// The GPU that drives the display holding most of `rect` (see [`window_rect`]), or the primary
/// display without a `rect`.
#[cfg(windows)]
pub fn display_gpu(rect: Option<[i32; 4]>) -> Option<PciIds> {
    use windows_sys::Win32::Foundation::{POINT, RECT};
    use windows_sys::Win32::Graphics::Gdi::{
        DISPLAY_DEVICEW, EnumDisplayDevicesW, GetMonitorInfoW, MONITOR_DEFAULTTOPRIMARY, MONITORINFO, MONITORINFOEXW, MonitorFromPoint, MonitorFromRect,
    };
    use windows_sys::Win32::UI::HiDpi::{DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2, SetThreadDpiAwarenessContext};
    let mut monitor_info = MONITORINFOEXW::default();
    monitor_info.monitorInfo.cbSize = std::mem::size_of::<MONITORINFOEXW>() as u32;
    // SAFETY: `monitor_info` is a MONITORINFOEXW with its size set, which GetMonitorInfoW takes in
    // place of a MONITORINFO. `rect` is in physical pixels, so the thread reads the desktop as
    // per-monitor aware; the caller's DPI context is restored afterwards.
    let found = unsafe {
        let previous = SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
        let monitor = match rect {
            Some([left, top, right, bottom]) => MonitorFromRect(&RECT { left, top, right, bottom }, MONITOR_DEFAULTTOPRIMARY),
            None => MonitorFromPoint(POINT { x: 0, y: 0 }, MONITOR_DEFAULTTOPRIMARY),
        };
        let found = GetMonitorInfoW(monitor, &mut monitor_info as *mut MONITORINFOEXW as *mut MONITORINFO) != 0;
        if !previous.is_null() {
            SetThreadDpiAwarenessContext(previous);
        }
        found
    };
    if !found {
        return None;
    }
    // The display device of the monitor's name (`\\.\DISPLAY1` and so on) is its GPU.
    let display = wide(&monitor_info.szDevice);
    (0..)
        .map_while(|i| {
            let mut device = DISPLAY_DEVICEW { cb: std::mem::size_of::<DISPLAY_DEVICEW>() as u32, ..Default::default() };
            // SAFETY: `device` has its size set; without a device name the call lists the displays.
            (unsafe { EnumDisplayDevicesW(std::ptr::null(), i, &mut device, 0) } != 0).then_some(device)
        })
        .find(|device| wide(&device.DeviceName) == display)
        .and_then(|device| pci_ids(&wide(&device.DeviceID)))
}

#[cfg(not(windows))]
pub fn display_gpu(_rect: Option<[i32; 4]>) -> Option<PciIds> {
    None
}

#[cfg(windows)]
fn wide(text: &[u16]) -> String {
    String::from_utf16_lossy(&text[..text.iter().position(|&c| c == 0).unwrap_or(text.len())])
}

/// The vendor and device IDs in a PCI hardware ID such as `PCI\VEN_10DE&DEV_2D59&SUBSYS_…`.
#[cfg(any(windows, test))]
fn pci_ids(hardware_id: &str) -> Option<PciIds> {
    let id = hardware_id.to_ascii_uppercase();
    let fields = id.strip_prefix("PCI\\")?;
    let field = |key: &str| fields.split('&').find_map(|part| part.strip_prefix(key)).and_then(|hex| u32::from_str_radix(hex, 16).ok());
    Some((field("VEN_")?, field("DEV_")?)).filter(|&(vendor, _)| vendor != 0)
}

/// Picks the adapter for a window on `display`'s GPU. See [`choose`].
pub fn selector(display: PciIds) -> egui_wgpu::NativeAdapterSelectorMethod {
    std::sync::Arc::new(move |adapters: &[wgpu::Adapter], surface: Option<&wgpu::Surface<'_>>| -> Result<wgpu::Adapter, String> {
        let usable: Vec<&wgpu::Adapter> = adapters.iter().filter(|a| surface.is_none_or(|s| a.is_surface_supported(s))).collect();
        let listed: Vec<_> = usable
            .iter()
            .map(|a| {
                let info = a.get_info();
                (info.vendor, info.device, info.device_type)
            })
            .collect();
        choose(&listed, display).map(|i| usable[i].clone()).ok_or_else(|| "No graphics adapter can draw this window.".to_owned())
    })
}

/// Which of `adapters` (vendor, device and type, in wgpu's order) draws: the first that is
/// `display`'s GPU, else the power-saving one, ranked as wgpu ranks `PowerPreference::LowPower`.
fn choose(adapters: &[(u32, u32, wgpu::DeviceType)], display: PciIds) -> Option<usize> {
    adapters
        .iter()
        .position(|&(vendor, device, _)| (vendor, device) == display)
        .or_else(|| (0..adapters.len()).min_by_key(|&i| power_saving_rank(adapters[i].2)))
}

fn power_saving_rank(kind: wgpu::DeviceType) -> u8 {
    match kind {
        wgpu::DeviceType::IntegratedGpu => 0,
        wgpu::DeviceType::DiscreteGpu => 1,
        wgpu::DeviceType::Other => 2,
        wgpu::DeviceType::VirtualGpu => 3,
        wgpu::DeviceType::Cpu => 4,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use wgpu::DeviceType::{Cpu, DiscreteGpu, IntegratedGpu};

    const INTEL: PciIds = (0x8086, 0x7D67);
    const NVIDIA: PciIds = (0x10DE, 0x2D59);
    const AMD: PciIds = (0x1002, 0x73BF);

    #[test]
    fn reads_vendor_and_device_from_a_pci_hardware_id() {
        assert_eq!(pci_ids(r"PCI\VEN_10DE&DEV_2D59&SUBSYS_0D341028&REV_A1"), Some(NVIDIA));
        assert_eq!(pci_ids(r"pci\ven_8086&dev_7d67"), Some(INTEL));
        assert_eq!(pci_ids(r"ROOT\BasicDisplay"), None);
        assert_eq!(pci_ids(r"PCI\VEN_10DE&SUBSYS_0D341028"), None);
        assert_eq!(pci_ids(r"PCI\VEN_0000&DEV_0000"), None);
        assert_eq!(pci_ids(""), None);
    }

    #[test]
    fn a_window_on_a_monitor_wired_to_the_discrete_gpu_draws_there() {
        // A laptop as wgpu lists it: Vulkan's integrated and discrete GPUs, then DirectX 12's.
        let adapters = [(INTEL.0, INTEL.1, IntegratedGpu), (NVIDIA.0, NVIDIA.1, DiscreteGpu), (INTEL.0, INTEL.1, IntegratedGpu), (NVIDIA.0, NVIDIA.1, DiscreteGpu)];
        assert_eq!(choose(&adapters, NVIDIA), Some(1));
        // On the laptop's own screen the integrated GPU still draws.
        assert_eq!(choose(&adapters, INTEL), Some(0));
    }

    #[test]
    fn without_the_display_gpu_the_power_saving_one_draws() {
        let adapters = [(0x1414, 0x8C, Cpu), (NVIDIA.0, NVIDIA.1, DiscreteGpu), (INTEL.0, INTEL.1, IntegratedGpu)];
        assert_eq!(choose(&adapters, AMD), Some(2));
        assert_eq!(choose(&adapters[..2], AMD), Some(1));
        assert_eq!(choose(&[], NVIDIA), None);
    }

    #[test]
    fn the_window_rect_is_the_saved_outer_position_and_scaled_size() {
        let mut placement = Placement::new([930.0, 669.0], 1.5);
        assert_eq!(window_rect(&placement), None);
        placement.position_px = Some([525, -21]);
        assert_eq!(window_rect(&placement), Some([525, -21, 525 + 1395, -21 + 1004]));
    }
}
