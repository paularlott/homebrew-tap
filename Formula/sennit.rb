class Sennit < Formula
	desc "Distributed filesystem with S3, NFS and a mount for Linux"
	homepage "https://github.com/paularlott/sennitfs"
	license "Apache-2.0"
	version "0.9.2"

	on_macos do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_arm64.zip"
			sha256 "6feddc412390c37f37d9b9ebc4aa4b5c18efa63b715ef96c2503eb104cb0847c"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_amd64.zip"
			sha256 "c29f79827781307a64fc74c1fc2f6d56c086ab0b65f2257b459c5f15c04f6d79"
		end
	end

	on_linux do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_arm64.zip"
			sha256 "b2943133b10698b241606a099f845a47066a0c57807a9814a2c1490e8b560214"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_amd64.zip"
			sha256 "9d0f57010b1eaf59b3574a13a0d7100cbae65c5b52d3b353f18f8b120003c43c"
		end
	end

	def install
		bin.install "sennit"
	end

	test do
		assert_match version.to_s, shell_output("#{bin}/sennit --version")
	end
end
