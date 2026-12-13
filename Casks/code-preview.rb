cask "code-preview" do
  version :latest
  sha256 :no_check

  url "https://github.com/jachymri/code-preview-macos/releases/latest/download/CodePreview.zip"
  name "Code Preview"
  desc "Quick Look previews for source code and other text files"
  homepage "https://github.com/jachymri/code-preview-macos"

  depends_on macos: :sonoma

  app "Code Preview.app"

  # The app isn't notarized, so drop the download quarantine flag; otherwise
  # macOS refuses to open it. Then make Quick Look pick up the extension.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Code Preview.app"]
    run "/usr/bin/qlmanage", args: ["-r"], must_succeed: false
  end

  zap trash: "~/Library/Containers/com.example.CodePreview.QuickLook"
end
