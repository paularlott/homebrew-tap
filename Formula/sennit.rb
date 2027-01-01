class Sennit < Formula
	desc "Distributed filesystem with S3, NFS and a mount for Linux"
	homepage "https://github.com/paularlott/sennitfs"
	license "Apache-2.0"
	version "0.10.2"

	on_macos do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_arm64.zip"
			sha256 "38024740c6afb1b12659749da23c67bd686745fd7ca391450d7aa640acadab04"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_darwin_amd64.zip"
			sha256 "ba98453b41fdad466b6810bdff4f52ee66e06cab02e5babdc50e8e062cda2207"
		end
	end

	on_linux do
		on_arm do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_arm64.zip"
			sha256 "98296b41b922a4a3ff3903e9f027f8b85d8e12f6f1ebf05af3f25fdbc15f3167"
		end
		on_intel do
			url "https://github.com/paularlott/sennitfs/releases/download/v#{version}/sennit_linux_amd64.zip"
			sha256 "82f9164a13ec7f3d4cea3073d0e6c9cb32e5975252ec14c3d9792cfaf515730c"
		end
	end

	def install
		bin.install "sennit"
	end

	test do
		assert_match version.to_s, shell_output("#{bin}/sennit --version")
	end
end
