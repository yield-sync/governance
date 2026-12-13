import { expect } from "chai";
import { readFileSync } from "fs";
import { join } from "path";


describe("package.json", async () => {
	it(
		"Should list every package that hardhat.config.ts imports..",
		async () => {
			const root: string = join(__dirname, "..");
			const packageJson = JSON.parse(readFileSync(join(root, "package.json"), "utf8"));
			const config: string = readFileSync(join(root, "hardhat.config.ts"), "utf8");

			const declared: string[] = Object.keys({
				...packageJson.dependencies,
				...packageJson.devDependencies,
			});

			// `import "x"`, `import { y } from "x"` and `require("x")`, skipping subpaths like "hardhat/config"
			const imported: string[] = [...config.matchAll(/(?:from\s+|import\s+|require\()["']([^"'.][^"']*)["']/g)].map(
				(match) => match[1].startsWith("@") ? match[1].split("/").slice(0, 2).join("/") : match[1].split("/")[0]
			);

			expect(imported.filter((name) => !declared.includes(name))).to.be.empty;
		}
	);
});
