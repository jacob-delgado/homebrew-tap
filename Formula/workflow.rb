# Written by scripts/release/package-manifests.sh in jacob-delgado/workflow
# for each release; an edit here is lost at the next one.
class Workflow < Formula
  desc "Run your Jira, Git forge and messaging workflow, in the terminal or a browser"
  homepage "https://github.com/jacob-delgado/workflow"
  if OS.mac?
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.14.0/workflow_darwin_arm64"
    sha256 "7833d821c24f0dc86d9eaf3e7df8e249933e6e20e6553ea925b573ba454a6cc6"
  else
    url "https://github.com/jacob-delgado/workflow/releases/download/v0.14.0/workflow_linux_amd64"
    sha256 "5931e46cb830118579a9ee69afe16b1530d86cfbc65b608a566855258258bdcd"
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
