// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;


import { AccessControlEnumerable } from "@openzeppelin/contracts/access/extensions/AccessControlEnumerable.sol";

import { IGovernance } from "./interface/IGovernance.sol";


contract YieldSyncGovernance is
	AccessControlEnumerable,
	IGovernance
{
	/// @inheritdoc IGovernance
	address public override payTo;


	constructor ()
	{
		_grantRole(DEFAULT_ADMIN_ROLE, _msgSender());

		payTo = _msgSender();
	}

	/// @inheritdoc IGovernance
	function payToUpdate(address _payTo)
		public
		override
		onlyRole(DEFAULT_ADMIN_ROLE)
	{
		require(_payTo != address(0), "!(_payTo != address(0))");

		payTo = _payTo;
	}
}

/*
* ██╗   ██╗██╗███████╗██╗     ██████╗     ███████╗██╗   ██╗███╗   ██╗ ██████╗
* ╚██╗ ██╔╝██║██╔════╝██║     ██╔══██╗    ██╔════╝╚██╗ ██╔╝████╗  ██║██╔════╝
*  ╚████╔╝ ██║█████╗  ██║     ██║  ██║    ███████╗ ╚████╔╝ ██╔██╗ ██║██║
*   ╚██╔╝  ██║██╔══╝  ██║     ██║  ██║    ╚════██║  ╚██╔╝  ██║╚██╗██║██║
*    ██║   ██║███████╗███████╗██████╔╝    ███████║   ██║   ██║ ╚████║╚██████╗
*    ╚═╝   ╚═╝╚══════╝╚══════╝╚═════╝     ╚══════╝   ╚═╝   ╚═╝  ╚═══╝ ╚═════╝
*/
