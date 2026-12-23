# Written by scripts/release/package-manifests.sh in jacob-delgado/workflow
# for each release; an edit here is lost at the next one.
class Workflow < Formula
  desc "Run your Jira, Git forge and messaging workflow, in the terminal or a browser"
  homepage "https://github.com/jacob-delgado/workflow"
  if OS.mac?
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.16.1/workflow_darwin_arm64"
    sha256 "914cc3a12d97377abe7713b66b807bae41d10bacda626dc11cfe51f7de078047"
  else
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.16.1/workflow_linux_amd64"
    sha256 "2d42ae4aa82fe0eaea2d76848cc9519cbb34d05adaf7bbad66cd1aa0b1f3a7cf"
  end
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["workflow_*"].first => "workflow"
    chmod 0755, bin/"workflow"
    generate_completions_from_executable(bin/"workflow", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workflow --version")
  end
end
