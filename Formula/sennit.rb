class Sennit < Formula
	desc "Distributed filesystem with S3, NFS and a mount for Linux"
	homepage "https://github.com/paularlott/sennitfs"
	license "Apache-2.0"
	version "0.12.0"

	on_macos do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_arm64.zip"
			sha256 "1e19da033a27595eebe39a22a604098d92c33fe25147a90e8d207cba43475512"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_amd64.zip"
			sha256 "93ffbd1b51216fae186f769fb981040dffd66afaff31146f43a350c7b4dcf69a"
		end
	end

	on_linux do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_arm64.zip"
			sha256 "639a6907f4dd99f707d8de9bfc94fb5abd2c4799b8aa01693a00a37cc31d8108"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_amd64.zip"
			sha256 "bac4cda8c24ec9dfe7e8c113b3c35007dfc257bda9a9397c4c72974c863ec629"
		end
	end

	def install
		bin.install "sennit"
	end

	test do
		assert_match version.to_s, shell_output("#{bin}/sennit --version")
	end
end
