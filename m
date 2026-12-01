Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC33A606A327
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 06:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jl615LuR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cO338RomPTWn6PtNUsTVB7idOAAU0hoC4rUuZe4osy8=; b=jl615LuRTURK3DcoO4/7OSAkEQ
	J7yIZ4m9/65cki8PLkIvX+3kRzWudIsu4+xF47RYZpMqaA1Ed/fT+ZfOOUpQMa7Pod5e47OxBtdvU
	QB38wZemk4Nse0wI7jLn7Pkj+3wA5oFB2nVsWFDZNBw/k1Eoa0hbA36M9t5KaELSkn1YUJE5p1gaW
	bspgEdQfLRMuPnKxb17mFY24SaooU0ovSsh3Y6T+Os3qA5pzwOgIsyCIEkU7H+fjzvnMhQqG3JnfQ
	XYKwS0Or/cjNzHg7hh9C8+psg6Ra5RRReRzH0jfydOZU8PMgfJP5qwqUor4NXnaF64AdVye16dayp
	zXFvCrnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHKJ-00000006nSI-1GD2;
	Tue, 01 Dec 2026 06:26:55 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHKF-00000006nRT-47fV;
	Tue, 01 Dec 2026 06:26:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rWmKS0eOv24rVHH6e0H27nQYtLjTONjiJ7pM8z7r2nEKnE6Aoa/mKkmIKXwcSCdgFiAi9MhJTMDz+HvlFvGmWsBaSWCRTvWnVFHr1HLevKy/i7cqFz3wVNgJUM5AH69z3hnY2PJYw6R3jquCx6EB9OMnsRapz+aS1nvfUbkHOBAMsyXbBrhdmffClJuC5PlmfNrVrkADBwv/XjuSCXGsNZXZFIUPbh3gxlfIAgRGkFRyIV1WpJeDktGuG1QDgCSdRqsS8rY6oruVxozAfNC+ETyAuoXJZ418/1b1CwiNBQpZ6+JjJWidmjSWgB37KppbmzJX+VcKT5gngEn0T4UorA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nhHQrkZmO55fTpX7Wbly8JCRGHs1c2OYVpFwKQmUTxA=;
 b=Z5VsKgrlOCUGoIXg1c52aXCk6MFHLDjakU0H2TDoL2X/4LRpuJCqc6xMrKckST+wzFEFSEOpxSvnjXSMOp3zLIsoMtZqe8ntn76YiwhsWYzWxk/yT5Zj5/a37s9hCg6WQYYPNBi3EUK000JXpsZkOZDnrtMvnrH1emaPu6fZmhyCWtkdc5wDyeqVSYsex3Szpq+Ofhl6bGHoOMf+cdZetIqMHFDZwWTsE+kC0+sF+MFnUCCqzdHXSYI9rE/mT/dY33fQ+prfUMV+yAVFBzOs4Ezs42Nsxcqd1YFowSn3l7GbbZyo5MCQ9rmW8KGkkQDZtuDZ9PsEQi9+ZC6lC3mydg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI1PR02CA0016.apcprd02.prod.outlook.com (2603:1096:4:1f4::17)
 by KUXPR06MB9011.apcprd06.prod.outlook.com (2603:1096:d10:67::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.8; Tue, 1 Dec 2026
 06:26:39 +0000
Received: from OSA0EPF000000C9.apcprd02.prod.outlook.com
 (2603:1096:4:1f4:cafe::19) by SI1PR02CA0016.outlook.office365.com
 (2603:1096:4:1f4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 06:26:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000C9.mail.protection.outlook.com (10.167.240.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:26:38 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id B08BD427EFD4;
	Tue,  1 Dec 2026 14:26:37 +0800 (CST)
Date: Tue, 1 Dec 2026 14:26:36 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	fugang.duan@cixtech.com, Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <aw5onCnHUMBH0ZFy@gary-System-Product-Name>
References: <20261201051629.3862739-1-gary.yang@cixtech.com>
 <20261201051629.3862739-2-gary.yang@cixtech.com>
 <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000C9:EE_|KUXPR06MB9011:EE_
X-MS-Office365-Filtering-Correlation-Id: 557b8f91-0c36-4361-fafc-08df4f740ea5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|10067099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: 41079jM8lt2oR5u8SfCT8ynD0jlBy5xFCun9I/vcZM3fLKHQMsrs8JSkIxlakEgwcnDtXjR5+1bo3eDJnk8f+O9yXuoizgoTQgRc4o028bT2eWE2N8e+sEYwYP26zbKABUMT5Y7AmvOadWOu6gPl+6tnkHuMGdq0FU4i/OwvkMS+sDXlNhWZSJ0J4X0p27Gp9yqLvuQj+BsoSb6QiKxt+RVfNQkfjH8QfoNsAmylv6uiiKZ3eOj8fvYFPKgGca8ltOSsYQLseTJVYBiQUGqk6THjBnfZaE11GV6g2p6pPVMHcQaDOMzicgtetMjwy/t6v1NTAbBbz6oQKfHgIMPfkgM9JQnJYGrtEm5Cxz4JZPmXcedHMT82jHs5dYpD8QhmVbi7473KBNtwnEmYMIPoArNL2mzKXEu5WoESy2Gly5XpKv4/JkqJNW3IbNAWptALUrHp2BkAFfG1nCpDl4uhu98lwGujhT+Yl2p7aJB+3usHU+hRE8JZ4gQU9vYJyh/MkzOzpqA2L9WpBJBbqniDuhsRkCEc0aPIHl/ctuy3Si2xpk9YNoHIkT+59BOk9usjqDax9Ky/IvGlkJribfhPIUdL37c236wqBrkcG65qxZpc6Vr01fxMa3Bqjj2XKYLf+q84oZqUQlF0OMG31yIU/0aALP0XXELOx3xd9mfhOycmsOAJB/h5FZJzJgVlrSIu7Rcesfk7SbWr6bxRNQ0bJA==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SuB2hx3Sso8qdPOBZa89jnV7ATKpnjMMjfKXLmzoJPVEezo1Wd5aqC+5CpC3ZmYe0fNPDrNwAHhg/xRqB9cg7ibCU2w+02P3fH7XKhWI/AI5Zle87LHF7qEPuGsFto6E/a7btM4tKgWw3/tE1K9akktlU6M6x4lWG1UMM1kK/d4XrY1S6ctr1MMO0/gDSaNPbwbUMhOlv2Vgf574CnRA5fSyz1sAHE8Y5Px96+7NLOecbpxz8EtcV2o4gENp4lrutV+wRHAdq7JkvXkiNnZ6pgtFGyjov+EvV1/gUslBtsmrf/duCRStrrm7jqjZAUqXjrgxHpcQ2gLbdUcYrO10LBnFp5WXQdCkwFx7kt246kTtSb8CTONHo2bEUnvPocXQLj3kfV1gIltmm3ftdo1EKzQrYGAk/4xKWNdEx7zxtaIW0hAJFmO+Tzxc4vs+aUrV
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:26:38.8365
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 557b8f91-0c36-4361-fafc-08df4f740ea5
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: OSA0EPF000000C9.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB9011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_222652_052151_01B86274 
X-CRM114-Status: UNSURE (   9.84  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0wMSAwNjo1MywgS3J6eXN6dG9mIEtvemxvd3NraSB3cm90ZToKCmhpIEtyenlz
enRvZjoKCkknbSBnbGFkIHRvIHNlZSB5b3VyIGNvbW1lbnRzIQoKPiBFWFRFUk5BTCBFTUFJTAo+
IAo+IE9uIDAxLzEyLzIwMjYgMDY6MTYsIEdhcnkgWWFuZyB3cm90ZToKPiA+IERvY3VtZW50IHRo
ZSBVU0IvRFAgY29tYm8gUEhZIG9mIHRoZSBDSVggU2t5MSBTb0MuIE9uZSBQSFkgaW5zdGFuY2UK
PiA+IHByb3ZpZGVzIG9uZSBTdXBlclNwZWVkUGx1cyBVU0IgbGFuZSBhbmQgdXAgdG8gZm91ciBE
aXNwbGF5UG9ydCBsYW5lcyBvZgo+ID4gYSBVU0IgVHlwZS1DIHBvcnQ7IGNvbnN1bWVycyBzZWxl
Y3QgdGhlIHBhcnQgdGhleSBuZWVkIHdpdGggYSBQSFkgdHlwZQo+ID4gY2VsbCwgdXNpbmcgUEhZ
X1RZUEVfVVNCMyBvciBQSFlfVFlQRV9EUC4KPiA+Cj4gCj4gSSB3YXMganVzdCByZXZpZXdpbmcg
djUgYW5kIHRoZW4gSSBzZWUgdjYuIHNsb3cgZG93biBhbmQgYWxsb3cgcGVvcGxlIHRvCj4gcmV2
aWV3IHlvdXIgY29kZS4KPiAKClNpbmNlIHNhc2hpa28gd2FzIGludHJvZHVjZWQsIEnigJl2ZSBi
ZWVuIHVuc3VyZSBob3cgdG8gaGFuZGxlIGl0cyBjb21tZW50cwpwcm9wZXJseS4gSSB3b3JyeSBp
dCB3aWxsIGtlZXAgY29tbWVudGluZyBpbmRlZmluaXRlbHksIGJ1dCBhbHNvIHRoYXQKaWdub3Jp
bmcgaXRzIGNvbW1lbnRzIG1lYW5zIG15IHBhdGNoZXMgd29u4oCZdCBnZXQgcmV2aWV3ZWQgcHJv
bXB0bHkuIEnigJl2ZQpyZWFkIHRoZSBzYXNoaWtvIGRvY3MgYnV0IGZvdW5kIG5vIG9mZmljaWFs
IGtlcm5lbCBjb21tdW5pdHkgZ3VpZGFuY2Ugb24gdGhpcy4gClBsZWFzZSBiZWFyIHdpdGggbWUg
aWYgSeKAmXZlIGRvbmUgYW55dGhpbmcgd3JvbmcsIHRoYW5rcy4KCkJlc3QgUmVnYXJkcwpHYXJ5
Cgo+IEJlc3QgcmVnYXJkcywKPiBLcnp5c3p0b2YKPiAKCi0tIApsaW51eC1waHkgbWFpbGluZyBs
aXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
