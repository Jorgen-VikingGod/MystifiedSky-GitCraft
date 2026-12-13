/// A canonical path in the form people and settings use: on Windows without the
/// extended-length prefix canonicalize adds (`\\?\C:\x` is `C:\x`, `\\?\UNC\s\x` is `\\s\x`).
pub(crate) fn plain_path(path: &str) -> String {
    if !cfg!(windows) {
        return path.to_owned();
    }
    match path.strip_prefix(r"\\?\UNC\") {
        Some(rest) => format!(r"\\{rest}"),
        None => path.strip_prefix(r"\\?\").unwrap_or(path).to_owned(),
    }
}

/// The app icon for the window and task bar, built into the program.
pub(crate) fn window_icon() -> egui::IconData {
    let bytes: &[u8] = include_bytes!("../../../icons/128x128.png");
    let decoded = (|| {
        let mut reader = png::Decoder::new(std::io::Cursor::new(bytes)).read_info().ok()?;
        let mut buf = vec![0u8; reader.output_buffer_size()?];
        let info = reader.next_frame(&mut buf).ok()?;
        (info.color_type == png::ColorType::Rgba).then(|| egui::IconData { rgba: buf[..info.buffer_size()].to_vec(), width: info.width, height: info.height })
    })();
    decoded.unwrap_or_default()
}
