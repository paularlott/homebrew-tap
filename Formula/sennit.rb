class Sennit < Formula
	desc "Distributed filesystem with S3, NFS and a mount for Linux"
	homepage "https://github.com/paularlott/sennitfs"
	license "Apache-2.0"
	version "0.13.0"

	on_macos do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_arm64.zip"
			sha256 "63871e459bb5661439569b3f764680e5aab318180d96d0367e12296c555a5ecf"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_amd64.zip"
			sha256 "98ffa178f60c8b939a7c0b061fba465417728af6fae417acf39c5835e3e0172a"
		end
	end

	on_linux do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_arm64.zip"
			sha256 "7ee9722afe948cd6c83c22fe81e4a49f608f14cc092fd402ffa282fd29df046b"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_amd64.zip"
			sha256 "b9ac94a9a6d7194290d0ab0ee2f2aa8b970a299b71ecae5e5541edc5e6fa2bac"
		end
	end

	def install
		bin.install "sennit"
	end

	test do
		assert_match version.to_s, shell_output("#{bin}/sennit --version")
	end
end
