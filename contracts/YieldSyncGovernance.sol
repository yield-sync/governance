// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;


import { AccessControlEnumerable } from "@openzeppelin/contracts/access/extensions/AccessControlEnumerable.sol";

import { IGovernance } from "./interface/IGovernance.sol";


contract YieldSyncGovernance is
	AccessControlEnumerable,
	IGovernance
{
	error InvalidParameter();


	/// @inheritdoc IGovernance
	address public override payTo;


	constructor (address _payTo)
	{
		if (_payTo == address(0))
		{
			revert InvalidParameter();
		}

		_grantRole(DEFAULT_ADMIN_ROLE, _msgSender());

		payTo = _payTo;
	}

	/// @inheritdoc IGovernance
	function payToUpdate(address _payTo)
		public
		override
		onlyRole(DEFAULT_ADMIN_ROLE)
	{
		if (_payTo == address(0))
		{
			revert InvalidParameter();
		}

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
