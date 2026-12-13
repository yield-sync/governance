import { expect } from "chai";
import { config } from "hardhat";


describe("hardhat.config.ts", async () => {
	describe("solidity", async () => {
		it(
			"Should compile with 0.8.19..",
			async () => {
				expect(config.solidity.compilers[0].version).to.be.equal("0.8.19");
			}
		);

		it(
			"Should compile with the optimizer enabled at 500 runs..",
			async () => {
				expect(config.solidity.compilers[0].settings.optimizer).to.deep.include({ enabled: true, runs: 500 });
			}
		);
	});
});
