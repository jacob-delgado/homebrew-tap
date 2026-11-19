# Written by scripts/release/package-manifests.sh in jacob-delgado/workflow
# for each release; an edit here is lost at the next one.
class Workflow < Formula
  desc "Run your Jira, Git forge and messaging workflow, in the terminal or a browser"
  homepage "https://github.com/jacob-delgado/workflow"
  if OS.mac?
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.15.0/workflow_darwin_arm64"
    sha256 "084ff87640ea4154f1ee7cd16b92cac8848ea0bce9bfce7dcd97b16157db25a2"
  else
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.15.0/workflow_linux_amd64"
    sha256 "89daa87f2732f86ef9f615181f450706f1f1323a80b06cc44b969e5a3353b74c"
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
