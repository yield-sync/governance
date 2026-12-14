import { expect } from "chai";
import { config } from "hardhat";
import { HttpNetworkConfig } from "hardhat/types";


describe("hardhat.config.ts", async () => {
	describe("solidity", async () => {
		it(
			"Should compile with 0.8.24..",
			async () => {
				expect(config.solidity.compilers[0].version).to.be.equal("0.8.24");
			}
		);

		it(
			"Should target cancun, which OpenZeppelin v5 needs for mcopy..",
			async () => {
				expect(config.solidity.compilers[0].settings.evmVersion).to.be.equal("cancun");
			}
		);

		it(
			"Should compile with the optimizer enabled at 500 runs..",
			async () => {
				expect(config.solidity.compilers[0].settings.optimizer).to.deep.include({ enabled: true, runs: 500 });
			}
		);
	});


	describe("networks", async () => {
		it(
			"Should not hand out a broken account when PRIVATE_KEY isn't set..",
			async () => {
				const sepolia = config.networks.sepolia as HttpNetworkConfig;

				if (process.env.PRIVATE_KEY) {
					expect(sepolia.accounts).to.be.deep.equal([`0x${process.env.PRIVATE_KEY}`]);
				} else {
					expect(sepolia.accounts).to.be.deep.equal([]);
				}
			}
		);
	});
});
