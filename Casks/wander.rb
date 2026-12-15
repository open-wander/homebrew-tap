cask "wander" do
  version "0.2.1"

  on_macos do
    on_arm do
      sha256 "a6b6dea86e7dc616f32c9c936a0c4c5f977bf5773576853f72fe142abec237fa"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_arm64.zip"
    end
    on_intel do
      sha256 "d53b8e83192b690e4641738afa7b3b7dff840d21eb8be21f6fb10afcc140e58d"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_amd64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "523b5a869e42079ed36fcd383f4a5d3123bd5ac3774113cf6898df3efea83f52"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_linux_arm64.zip"
    end
    on_intel do
      sha256 "2addcfebf677710e2dc869dfb3c911aa9dd6145054443d1bff2322b6b84348d8"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_linux_amd64.zip"
    end
  end

  name "wander"
  desc "Workload orchestrator: agent, CLI and web UI"
  homepage "https://openwander.org/wander/"

  livecheck do
    url "https://github.com/open-wander/wander"
    regex(/^wander-v(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  binary "wander"

  zap :not_required
end
