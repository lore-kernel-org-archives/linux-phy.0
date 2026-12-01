Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B3A606A329
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 01:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECqkLAs3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HSUwoXZTjG91I1ouc/xkl8btf7/zb8gn84xm9HJ7HHc=; b=ECqkLAs3pCrtidVLa+nuqgldnR
	qdqjf7jD4UZwH0D/6b1CcapGt1iELbi/z1eUGrw9dyJdLAlhelzY2WACxVN0S74HznRRT9sYHFev8
	EAETGD+NzPZx7DivD+ju9goq/OICCvNKOaoZlOplSLeRJ6RTozfd7C1SQA9bngl2V9aA4q6vjQ5Ul
	+TvXKWHROhmQDVB5jRMV3Qq1/8dFepOT4SpgwZUKlYVEEns1n4FmElaEU4K0I/Mb5+dWQMyHc9iZi
	M5RFM/A0u3OWmDFlZY1i057o7jvHWCUvFsxu6RD/ZaRXNJq4CPGXp0l7RwsBV1Yy7zlOlQGMp3oog
	6ZvnafzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCcK-00000006AmY-2TTU;
	Tue, 01 Dec 2026 01:25:12 +0000
Received: from mail-sh0chn02on2071a.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::71a] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCcG-00000006Alq-48Rt
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 01:25:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=b6YG9zEnyvGfawLqUEeje3qE7b5tFZSyBbw9Af/Q3aax9I3wai01ScYUOOuvmTZ3tTzL432omCCsNJMIa8bnCnPXGYUg0eHrQLAbzU5NWx46opd0PyosJkdA2cYo/ZJQ2YeexWdRBsUblf2naktM44c+filD4siHJd2Nk6suwteixAFLfWyr9BfB1ZJDojjr2gruETbDLlN3laEKQuhAXPUHw0OwJmg7MlBD9hkYyuSFT6Tm2YqNkbyw/iWZj3vnS6pl6UYxFWqa6teWavSlJDnVih9ZidkCaROYHwvqCvxpiUaXJ0GtJu4NxTC5/p+2U7agzWGPOR2HhEo9ml1A8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CficROsqRD5LtDSVpVxlc8qBpVxC85PFVbOuZnjmyD4=;
 b=J4/S/VsonTqMlR9fQVek1rJe+5V/nShc98qcg6OiAHv7o2b26LdCvQm95k+r6Abc+HWlwiFzHgWDAA1ffqzzLi/JdK1gGrwL5R6/JZ5Uuzrqzf1cVTdIY0DN6lmPnNVRVi8dTZJzDoRHoO2nI5D3R+uWbGfm1sm4VRsccWUKlcekbW/MExQAx5aR/ANe2SmqBq1PYCrnqFgj+FAc8e4Yye0kfTUCMNT/zLEf3GFG/zHiblAUhWOryYWuLp4N5t04uYGa2p/r5yN2LpfphTNiHVAToQayTx0M0U3TGh/XJs2YoTRCxHvUeqjspwQM7BzG/oh3MGmetL/FBIl0GInF1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::6) by ZQ4PR01MB1155.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:15::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Tue, 1 Dec
 2026 01:24:54 +0000
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 ([fe80::e7d4:256c:b066:850d]) by
 ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn ([fe80::e7d4:256c:b066:850d%6])
 with mapi id 15.21.0639.015; Tue, 1 Dec 2026 01:24:54 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
CC: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
	<mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	"linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
	"llvm@lists.linux.dev" <llvm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jack Zhu <jack.zhu@starfivetech.com>, Minda
 Chen <minda.chen@starfivetech.com>
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggMDgvMTBdIHBoeTogc3RhcmZpdmU6IGpoNzExMC1k?=
 =?utf-8?B?cGh5LXJ4OiBTZXQgLm93bmVyID0gVEhJU19NT0RVTEU=?=
Thread-Topic: [PATCH 08/10] phy: starfive: jh7110-dphy-rx: Set .owner =
 THIS_MODULE
Thread-Index: AQHdgR3QZEQqolL6Y0KJ9v/CG/YLj7dHYnCQ
Date: Tue, 1 Dec 2026 01:24:54 +0000
Message-ID: <ZQ4PR01MB12028EEE473077B892563672F24D2@ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn>
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-9-irogers@google.com>
In-Reply-To: <20261130225428.99361-9-irogers@google.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ4PR01MB1202:EE_|ZQ4PR01MB1155:EE_
x-ms-office365-filtering-correlation-id: 52a58589-e923-42cb-42c9-08df4f49e74b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|261022075727099003|38070700021|10067099003|56012099006|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: NP4YP7NR5Ug49GN01ANV+AgTMWFEIYg2OG2IJ/8ZgxFJmDC/qBdcwcXVeosPhRzNErm9QXq0cDCvUPtkxDmLl30SDlBW6bwCWoqVPhiV7nl2BttMsj/vdDLA8mRkDpYbuxPE1m5axzUy9w0a6Fy5D2Zim7xk9gGqEJNTI+aaweHldjvQCC0O603Ytpqo2mYaNeRgqEgZYglYkeeM8b0m4SAldIDxUTIyDRc9wM5CIXqvOzXKm8XUXSIRbUqfZ7lBHcsKmXfyi18trALEEZwZ6KQn1oPX2hAy4PUGLMa1XsUWWGXfWKqtajI8w/IaNuXjPWBwlVB0Cp+vItHG/aTq5+k4tpCSnVWkbfoMmedooutC2pgo+VaSW1tidnxC+/sDZWvby+OcodKZDuQAv/WT1jrh8h4csMo3BVg+v4KM6gFIVkjrNaWZ6zeZefdXWZA2j0691HGK/wfW21t1y4aIlhA/q/qtoxq1kSrdYMwnjPrJe9pPNGS6ydbTxXqhUgIQw9bgkoY6Q/Nzpig8+t4G8bs+/EtVWv/pfRTHOV5aZJxT8Yz7ZQBbPmPDyVWBDa9F
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261022075727099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MHZKVWtaa25CcUdtSS92WWcvdUZzbFNhTklUVXBleVVZQjRINnRPdkRkcmlZ?=
 =?utf-8?B?cjdYc2h1T1dXMzVqU3J6VFMyWXZaVUZnTFQ1UHVqSGd2U1FqUVNkTEtWSWJC?=
 =?utf-8?B?K1JJNnZtM2RaTWhxSkJsVXJKaTIzRTVtYTJMeDcwMGRMb1dJcEQrUmU3amNI?=
 =?utf-8?B?b0tzWmg2NmhFM0t1SzJxZmx0YUgrY2QyU05WQjJ4NDNkQk5ScDVLa3BRVGJY?=
 =?utf-8?B?eFZtN1dQbFBGWnZSVFdxZTIvb2NxdkxDL0pkRkVadWcxemNKRjI5eHpVSW93?=
 =?utf-8?B?Nm1KOFdPVkN0d3BXTU5pdkdNR0F1eUFKbEF2djVlM2p2T0lUN1EwMTRSekRD?=
 =?utf-8?B?N0x3U0pFTjJoZzVodUlkanIxL0t6dHVXU0Q4MFhKdW5ld2R1UUlJTHNOdEZh?=
 =?utf-8?B?cTl4RHRJSXcwMFgyMXRnZzIvTU5HVjNXU1BFbG5tUjlldmFhaTBmYnAwNHFX?=
 =?utf-8?B?eVVoUnZnSlV5NE9OMW0wd2ZmTmRjSStOTjNaOVNLQjRTcHFaZHFMaVJWbXRz?=
 =?utf-8?B?dEJsKzF1djl4SEk1TTlkaVJEaldNQkZwOWh5Ukt5SlkvUzNZQS96NTU3RUxa?=
 =?utf-8?B?bm9QdXdhc3V4anFLV3g2MXRHajF6RlBiYklQdUVwM1QyQTNpL2ZhNjhPbXMv?=
 =?utf-8?B?dmZrVklDYjBnSTlVVldXNEJYM0xPeEJieHVISmRXRDY5aGliMjlSQU4wVEgv?=
 =?utf-8?B?d3VVYWo2SVN1N2F4ckl6NzhPYWh6MlNzL1NCMTlUbExQQjFwNlMzMW4xTU5j?=
 =?utf-8?B?TERoeVBjNGV0SHozV2Z0ZjVJWDZoeXM4VDZPMm5YOUNXYWdmTzFPa2RiOXhj?=
 =?utf-8?B?TG9iemYxWWVrZ24vcHRkNFdGdlh5MVJ4TVFIc2NxRm5nRktScEUxd3N3NTlu?=
 =?utf-8?B?VDRFQ3RDQnlXUDNCOFFqYXk3R0FQY2Zrb1hqSUo4SzYyMDFTa1VlaU5NbTFZ?=
 =?utf-8?B?UkNqeTBWMWdUUEp0THJFSUxIVHZKRmxUcGlyUVZsWmErYi91TXEydnBBZ1Jo?=
 =?utf-8?B?TEJnVFJKS2FKc01menh2YWc0OC96ZGpjVkMrRXBpZ2FndmNHM05uK2ZYZGFO?=
 =?utf-8?B?SG5zbFhtNHdDc25sNkQ1bVV0TGlDTUdvTEI4b3lNMncrQnBLWnFlWWFhVG5l?=
 =?utf-8?B?Mmp5ekRjV2tXQ0tWMVhmSnBzRDFBZTBYOFFlZUUyWmF1ZmdKbTlUWGtRNFI2?=
 =?utf-8?B?WmdMWXJKQUdWdG1EZEI5TlJLam1yQmVOcXpOVFFLcFRwNmJsL1RiNFNOZWZ2?=
 =?utf-8?B?Mm9MVEgyTnBlVXNHcFIxUzFkR3pCWURvQWJhT1JETmtHcXA3c3hiTWJZRmhZ?=
 =?utf-8?B?T2kxRkhxZEg0bUdkN2kwR0tNdHVjaUwxZ0pweEQxMzZMMFpjUCtNN1d5Ni8v?=
 =?utf-8?B?MFVpdkpoaG5GS21JeDc3UThNR1o3bGlYWmUzaE9Za05uMWxORFJhTUJuWlpF?=
 =?utf-8?B?eHNxNXRGeXBZOG5rWWxLa291VFQ0SmJWeDNXblRBbjFEVXZ4RXJQUWl1Mmw4?=
 =?utf-8?B?TmZGM0FObVlUaFZkSllIck1rbVdnUndUblJqcVd3U1gxR1c0dyt6TEZ6KzlQ?=
 =?utf-8?B?NVZkYTVDRUxhTWt0bHVMOCtCVzRMTGVlc0VFblYvVlZrZnBOU05wVXFSNmVJ?=
 =?utf-8?B?d0FkOFI3d09mTitZK2t0T2ZGZU9Jc0dwMUpPYnFXeTcwREVKQWVzVGhqUmZk?=
 =?utf-8?B?VEdwckw4MXY1c3hWSFVpaEQ3WTdHUkhwMnJmRDFmV1EzQk5OSWtYR3paSGw0?=
 =?utf-8?B?VmU0b0FuT3R5ZTdtR2RaZzhrRFVKUm9vOEMzaDFTa2s0Y3VkYm8vblpiaEp0?=
 =?utf-8?B?UG1HT1N4NktxZFI4Z0k0TEVjU3Y3clB4WkVzZy9NWUpsRGtidk4zNFIxclZs?=
 =?utf-8?B?dzJjRlNPRHlMODJnV1BzeG5ybUJERkQxUWl4cSswaUhUb010eVcyOGFBSFg1?=
 =?utf-8?B?a01TWU1WYVFVUTl0a1pMdVI3OCt6Z1FERmxtUmtKekpPa2d5TGxGbE1yVDJm?=
 =?utf-8?B?NG9zUjRiVk1VY0dNamtMMVFKYkNzM1VtOGNrSVg4SDN3a051cVAwSVBMYllJ?=
 =?utf-8?B?RHllZ0czaWY3Mys3RVVmWmk3YmJJOExaZ2NCL1BONlFhQk5KMzRSaGhnQjlD?=
 =?utf-8?B?eXhSRHJSdXdMMzdLb0grdGtIWlRvaDk2dHpza1Zqb205dWFOZWpzeGVMSmsr?=
 =?utf-8?B?Wk52WndtYnRDcXg4MUVGTlJUcEVDSGtOOTdPQ0dHbDF6ZThuRHZNSWJYblU5?=
 =?utf-8?B?SGIzNmk3dWF4b3ErNFM2NTBkamw0L2NQZVp2VG8wVzhod21FTmlLZ0Y0SG9R?=
 =?utf-8?B?RVhmWjJlU2pZdktWK1l1YTVFYnRSbVpUeXRQL1ZCUkJpRElEVG8yN21vTzYr?=
 =?utf-8?Q?kej9K+2iktu06iII=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 52a58589-e923-42cb-42c9-08df4f49e74b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:24:54.0994
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rtC99RfDy1UNBctpZcGaU70n+Jb+u9f0Fsm9ANcTyz1LzZtNuHShenPTsUdeJz9FK7445Unp9C8cw/Nu6JGnD3xHgBco1S3fjHo6IaHLDLF9DCL7XsxI5wy4NGTC4106
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172509_039649_CC836AFA 
X-CRM114-Status: UNSURE (   5.18  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, lan

Thanks for the patch.

> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin the
> PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
> 
> Set .owner = THIS_MODULE in stf_dphy_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: f8aa660841bc ("phy: starfive: Add mipi dphy rx support")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>

Best Regards,
Changhuang
-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
