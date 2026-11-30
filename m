Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20149606A320
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 07:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4M2RqgWz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=naHCZKD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FqWVEX2xYLnGWAr9dS/KG0kP7K5RbjC/tolFeFrUiS8=; b=4M2RqgWz2sgyEmUYdWmv0hsmLQ
	dN2tzBUQYHC49RrDordSpu27Oz0f6LMZ6Q+7mcpjCNbCBKtHi/gVprlaZwiJ1lOrUyZzZRkXJtC5D
	pQNrz6pyJB6yGusKO5EHJkQg0bBH22jLzU5Ge0P3MPTOhVN9+9c/hkb6f6ngy/mFRb2Tz0Ajjyja0
	EGKZpSSXxGO2NQTXEa+MWjyfsgCQGTHWmyiPyfdsfr27KgjZRukJszMsTRThd6Qha0NkHpfE1mqGA
	Z4LBZJbX6hyxb+HPKYwFUyfLg3KqfyLFQfsGrGfTGKSqI2cmxG7f6BjFbFsHD6dg3UXhXCRXvdMTJ
	i1mxOe8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3m-00000003d5c-3Z2U;
	Mon, 30 Nov 2026 07:44:26 +0000
Received: from mail-koreacentralazon11013013.outbound.protection.outlook.com ([40.107.44.13] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3g-00000003d24-0ToW;
	Mon, 30 Nov 2026 07:44:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHBrYs651BRUefYibC5RP9yaTHzCcWR7bGhPXXD9aQZf7AuPh4duxR7/05w9g2yW4BtEN5jBOmOuWx7adh0T/0qUehKajJ1a6RxFJbyy8UEtGJ04GsoSc6t11f4oyqdejLPtoEDT8y7RZlZ3N0QbQj+Q3xKKzoklhPeLYmjCRcyhi9YT0jgcWPV5B9yeo4u0HhPwrm+2lmjQqV9gjPnJ34JsLCSjnc01yV4IkG2ZYiWbDd4kzPoI4x0jpBBOJ77K7zDv3R0j/9P9joaSdvRkqyr28ebuPub/n3+cFOuG3cvf8QMKm8kFmK7+gII0FeUOuGM/zU9LcWzPbMzJlpJYNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3ox5ulR55iKgBH0kNwNHGIxt7xbZ8ypIzBafX1FVXc=;
 b=E5VRkZxBw70WE8fCRQSfWgCtyNu6UuS01iYqDBUpSgT4RZ3lc8YgRUQ3IbPiQ+pV0ZC8/FYto1R/BqtcGYlcBhnjj0NqWNjnyYlWF6i9cGEcor6nfg1+HSU56m8vj5XW7wNpvv6td/yFsFEtQQBwVvfTsVXcp4TIO7Jv5BE33BIADrZO3RMtRIprRZEhhbHGhhm/lW4xvRIxf/rfQqZcTrPl8hJnlGpzGAwJVTSWhKKAnfT4vQS474ZH57fl+AuTr35nxPabnVexCiKDwcC2QKq01/KBNLRjqxwLSHAQLZhTmbZap8h/nJJWJHvynERD5ovb+kQ/UfqCtC7b/vq0lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nuvoton.com; dmarc=pass action=none header.from=nuvoton.com;
 dkim=pass header.d=nuvoton.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3ox5ulR55iKgBH0kNwNHGIxt7xbZ8ypIzBafX1FVXc=;
 b=naHCZKD5sOzoObZog1zZbWyKOt7TZCeteEMfxYfZZRHVHnnQaR6sZykPUU3kruXyW9GHomD3XdcuuyGTxw/LnkST66conS5XYECwMT1Y/I1ZrBQLNNl4PP+SzQxBC7Bo4PBO6bTfP9dSWStgUH7Uvldz2Op+c7t+DjIZtn9B2gEQ/GPa4rRXZ4nGt3W87gJcobbPk2LizVhBJQrmU9Ed99sYvfbGx+gxbWEvUw8fuCc659VP++oFML0o/1b+Xw66GZAURE1jbhOStCSMVct8ny7vGJytl6GzcnNwUMnMckwZjGSJhEQYoewSi6fjPLpOZcJr1pR5VgT0rFxfYPbW9g==
Received: from SE1PPF994939445.apcprd03.prod.outlook.com
 (2603:1096:108:1::85c) by KU2PPFA9A310A67.apcprd03.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 07:44:11 +0000
Received: from SE1PPF994939445.apcprd03.prod.outlook.com
 ([fe80::a0d3:2634:1956:5a04]) by SE1PPF994939445.apcprd03.prod.outlook.com
 ([fe80::a0d3:2634:1956:5a04%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:44:11 +0000
From: "YCLU4@nuvoton.com" <YCLU4@nuvoton.com>
To: Joey Lu <a0987203069@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>
CC: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Catalin
 Marinas <catalin.marinas@arm.com>, "YCHuang3@nuvoton.com"
	<YCHuang3@nuvoton.com>, "SCHung@nuvoton.com" <SCHung@nuvoton.com>, Hui-Ping
 Chen <hpchen0nvt@gmail.com>, "linux-phy@lists.infradead.org"
	<linux-phy@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port
 with OTG support
Thread-Topic: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Thread-Index: AQHdca7Cqbwp/CJyf0Sqw2ggCt0LvbdB74EAgAQKrgCAAF7oYA==
Date: Mon, 30 Nov 2026 07:44:11 +0000
Message-ID: <SE1PPF99493944556A6A1577A88D5F10FD5F54E2@SE1PPF994939445.apcprd03.prod.outlook.com>
References: <20261111073137.381966-1-a0987203069@gmail.com>
 <20261111073137.381966-5-a0987203069@gmail.com>
 <179578192017.13164.17032072234431650540.b4-reply@b4>
 <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
In-Reply-To: <fc0f61f4-cad1-464b-9bea-b520e9cf7e2c@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: SE1PPF994939445:EE_|KU2PPFA9A310A67:EE_
x-ms-publictraffictype: Email
client-request-id: 42b065e3-0626-4a67-ab01-101dbbfd834d
request-id: dff211f2-1e60-4b45-7f25-08df4eb5b950
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021135927099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003;
x-microsoft-antispam-message-info: tjF+xlqpVAP6+aAHVh3999teovkhmOHwV7IXJPsjqXoE5dPWrYnFzss+CLajDSTMHUnajy3QyNIWAnURLehN35dN3i7A0Jipll9emMa3IKnsMHh0+h0EjF3riJ1HWVc0tMzRKP5nLZfcw3YlxuTcZmJvVUFdAJgoPuifDC/WSuaoXevOtxW6tT0eRKpfdvsl0vPO8gHdr9MyKxeqcRH3SNIzJjR+laHXnfRhk+5LZ/Lpuu9v8C3iOuWo2tHC3LJvVidSZ5pAERar+xVjMBBglsK/FcaDR4+GI30QdBeBG+pijDvzDkD0yN5uMr4qQOt725vCOtNj7XCXzBN92GArM1N1viO5Cl1oAow9VMeQsC0SeLUHDInlF9evHCj2Y/mgNvvui8Cn3+S6X6kFzGm4JloQKEfA8zCeM1uFNZouS4MzrJGsYxcHWBEUV3oPyeqdSFhlOJQYb2SmelP4JcFU84JvfiWlY9Sz1Oxzirp3YG+xmmQNSjs198EC2GMCz8Je3sFRSS+vkJ+K8bKxtCpuG2rc+2phOGUOPUzjr+r0FlECO5e93e2hzZ+TtVEn+NXnZGEjYVFS+QScSMw2sEpmLeYQqODyB77dU98HMgPvfaaBr4jxtpyIe5pSNmTtd0vY6HgpmH9F3ftTAb3yU+C/j/8ou4zOh6moqpTjNg3LnAs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021135927099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QWRkYzRFMkdqckhOSkY3a0U1cDB3VU9iRWFCNmtoU2RwdnVDajQvNnZSWE82?=
 =?utf-8?B?NENZWFlvcW5seEFKUnhDeDlaVzFla2dGNWJTNzFZUjluNk55MmVLaFNYeVlS?=
 =?utf-8?B?Zis4NTVtVFNFZ3drVjdUTVZvZTRoOFFZVEpTS210Z043cklvcUZiL1VMTk5H?=
 =?utf-8?B?WERJUnlkcW1FQ2dMNFZWekhmSUh5RXZSaVIvNHM0TFRDN0JlZVd4QUJ3Nncy?=
 =?utf-8?B?QklkRHQ3T0RWZEIvOEE4eDN2V1dDNDFNbHd4OGczZnlYYVNZcEpJVXdRVk5s?=
 =?utf-8?B?WDNuWlhuU0RVaHB1OE1TZkpDYVpNTTZ2MjJwUDFtd0N0ek1abi9UeGg5SGti?=
 =?utf-8?B?ZGduc2dhWFJnbWQxdFgwUWFkKzJTUVQyWnFDdDN1VXBXbG1OQ1lPdDRwK1Na?=
 =?utf-8?B?eUxzMjdMYUFIUTVCMHhvdnRiWlR1WTRoOVkvNEEycmNtQkl4eDlPYlF6WXBx?=
 =?utf-8?B?MURSSHJyeU5tVWdZVXZvK2VhQ25xZWZKejlDUnhKMGgyaDI5YytZZm43MG1D?=
 =?utf-8?B?ODFwQW9SOUQ3citKTjZ0N01lOFdQeDJXclhMNlB0blhzQllCZnpGUXJoZW85?=
 =?utf-8?B?c0liMTVwREVPck0wOTNCZVJ0Y1lKbXV6dmlVenJmTDNzZnpDdUdCN01JTHZ4?=
 =?utf-8?B?U1lvc1AzT0g0aGVRaVVHdW4yb2JoZ2VEaWFUdGxLVkJpYnZGRjFLYjd4bWkz?=
 =?utf-8?B?S2pPWW1zVXpneXNJTGxKUjJhNGViSW1sMVl0NjBvTkFWNFJia0ZNUlBody9s?=
 =?utf-8?B?THV4RzVFK0sxQmlCTjhEbVJVSnhPNVNVSkZGU1piM1Q3bFl2OWxLRW1EejMr?=
 =?utf-8?B?QVVwK1VIeENVK1FFWHZNUlIwS29oaTQvRlhnN29RaDNGcE9CWGJVejNJdlJh?=
 =?utf-8?B?bFhad1ZBT2NNWis3NnB3SXJaQ0l5QkJ4TWJhdTRnaTVMYmgyQkJiV21paldM?=
 =?utf-8?B?L29KZndzSXpsdVpGN1Z3K2dRV2V5U3NWbUJsM1BJakdlanYwNkRzRTN2R0s0?=
 =?utf-8?B?RFBJd0NyNytxSS9ReFQ0MSszeWoybWIvQTNsN3FBTWp4bktxZXFBMkdFcUgr?=
 =?utf-8?B?UjMybUxJOVg3QnZpZjU2aXBvZ3hrMkVZOVVUcjYwalZSWStyUGJhRzZ2bXIv?=
 =?utf-8?B?Ti8rd0tPSnptaUExampZa0pOeXd6a2dVVWdDVVp4S1M2cEc4c1NxQTdNWWVK?=
 =?utf-8?B?WFpVcndOZjBDL0lKcWtmWEpDOFNvVjg0QWE0c05hYnF2TGZJL1dqWTJOOTRp?=
 =?utf-8?B?M1pya2tpM3pQOGVRNnZwMGp4eVRTc0UyTk5JQ0VJeDFmUk12VWpEODd0VkxG?=
 =?utf-8?B?cFV6V1R3bVI5UVYvbFdlOXdMakpLZ3FXL0RnOEQvaU90clJKNEhzVEc4b0dN?=
 =?utf-8?B?eXpicDgwdWovTER6d0thSUUyckdFZTFhMm45WVNWSFh5eE1kd2ZQOGVhWXZJ?=
 =?utf-8?B?M1FlMEVMeGROV3p1YzVLOTZpMFMvOVprM3Npa1k4RkpubFRYM2MvbXRRdm4x?=
 =?utf-8?B?UWcvd2k5VUxiK2lpdGcrZk5sbkd3Tms3Y1pjaWV1emNLeC9IUTBQUEFQaXZp?=
 =?utf-8?B?UnhKUGdFMEdmd3NqeERDeWsrTDIxQ3gvN1owdGhvODYvYktGQVRTRUxvUVVp?=
 =?utf-8?B?Q3owL1h2QVlDVnJFTSttUFZkbDJjWHBIdzE4ak02aTU3TDNPbXpZNWtxYVBr?=
 =?utf-8?B?bUR4UjU5SkFLZ0VRdVlyMjk5b0FSNzhMK0Zpb2FpcDVPbW9lRk15Nlc3b0ht?=
 =?utf-8?B?RmFNcE5NajY2RGRvNmx5ZEt3L0NzcmlRUyt3Uko2d3IvZ21xWTJTSHZSVzIz?=
 =?utf-8?B?VmZ4QzhqL2dXazJ4U0htcXBXcnE5b21GWHhjYjE2WjhvMUJ4bzJleDhXSUt3?=
 =?utf-8?B?WjNhVGJxTGtrZ0thWkN4Zm5ramlXVTdieUtVUGZmZ01ZUjNBMzliREVrL0ZS?=
 =?utf-8?B?MW5iVGcxZ3JPSThvVXJ6Qk1RcmJpMjlRbXdFZEdPUHJqZzNIZTZXZ3MyQ2p6?=
 =?utf-8?B?U01EVzhaSkhzRzdZdmF4UFhLbVBLSjR0SlpDMUJLc0ZkTlVPaUIvNlY4VCtU?=
 =?utf-8?B?RUFWdk95ZzJPUytZdlpXR1U5MWEvTXNYcVMxOGNYaXJBdDJ0WlRKU0JDUnVJ?=
 =?utf-8?B?VEp4ZHJzbUlrUlpBNmt0VHF6MHBYLzB3eUJJYm1rSlJNTkZiKzUzSzUwMHBs?=
 =?utf-8?B?ZTVJekVxYitqTkxuc2J3cG8zYVFzWHVhYkhmc2dBTXJvNXZYNUVjSWZ1NHVH?=
 =?utf-8?B?RmxIQjdsSVhlbFVzdm9hbGRsS0hLQkFDcjJXREx1YW1TOHRNR3ZuYnlkWi85?=
 =?utf-8?Q?GpJ6UjyhtZ209fUUC1?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE1PPF994939445.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff211f2-1e60-4b45-7f25-08df4eb5b950
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 07:44:11.4905
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WnTkhpFQ1fz+DOeu4DNOYoQi4+Wz1RmZwqrBkPzLUyRW6g/X6oHIb7nNTABqMDpbkKisw1sW2I2NqsDVx2t93A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPFA9A310A67
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234421_410910_3D422735 
X-CRM114-Status: GOOD (  14.89  )
X-Spam-Score: -2.1 (--)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


-----Original Message-----
From: Joey Lu <a0987203069@gmail.com>
Sent: Monday, November 30, 2026 10:02 AM
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>; Neil Armstrong <neil.armstrong@linaro.org>; Rob Herring <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Arnd Bergmann <arnd@arndb.de>; Catalin Marinas <catalin.marinas@arm.com>; MS10 YCHuang3 <YCHuang3@nuvoton.com>; MS10 SCHung <SCHung@nuvoton.com>; Hui-Ping Chen <hpchen0nvt@gmail.com>; MS10 YCLu4 <YCLU4@nuvoton.com>; linux-phy@lists.infradead.org; devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org; linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port with OTG support

CAUTION - External Email: Do not click links or open attachments unless you acknowledge the sender and content.


On 11/27/2026 8:18 PM, Manivannan Sadhasivam wrote:
> On 2026-11-11 15:31 +0800, Joey Lu wrote:
>> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
>> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
>> driver for PHY1 would duplicate this logic, so the existing driver is
>> extended to manage both ports.
>>

--------------8<-----------------

>> diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> index 0b9976fb15c1..bc706356c434 100644
>> --- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> +++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
>> @@ -1,6 +1,12 @@
>>   // SPDX-License-Identifier: GPL-2.0
>>   /*
>> - * Copyright (C) 2024 Nuvoton Technology Corp.
>> + * Nuvoton MA35D1 USB 2.0 PHY driver
>> + *
>> + * Supports PHY0 (USB0 OTG port, shared between DWC2 gadget and
>> + EHCI0/OHCI0)
>> + * and PHY1 (USB1 host-only port, used by EHCI1/OHCI1). The hardware
>> + mux on
>> + * PHY0 switches automatically via the USB ID pin.
>> + *
>> + * Copyright (C) 2024-2026 Nuvoton Technology Corp.
> Are you affiliated with Nuvoton? Your email doesn't say so. So you do
> not have the authority to change the copyright (not even extend it).
Sorry about that. I'll restore the original line and keep it unchanged.

Hi Mani,
Yes, I'm a Nuvoton employee, and this reply is sent from my company address to show that. I submitted the earlier versions from my personal mail only because the company mail setup goes through a proxy, which is unreliable for sending patches.
I'll restore the original "Copyright (C) 2024 Nuvoton Technology Corp." line in v10 and leave the copyright untouched.
Thanks,
Joey Lu
________________________________
________________________________
 The privileged confidential information contained in this email is intended for use only by the addressees as indicated by the original sender of this email. If you are not the addressee indicated in this email or are not responsible for delivery of the email to such a person, please kindly reply to the sender indicating this fact and delete all copies of it from your computer and network server immediately. Your cooperation is highly appreciated. It is advised that any unauthorized use of confidential information of Nuvoton is strictly prohibited; and any information in this email irrelevant to the official business of Nuvoton shall be deemed as neither given nor endorsed by Nuvoton.
-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
