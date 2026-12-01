Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92B3606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AqRCC2P1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9fr7UrVi8xm0p1c0dqdZp8z/XNc8HjQtmDXBDJCJTE4=; b=AqRCC2P1AEgsi9w3cS8uzO6yN4
	3341KPXXVpJdPKK+SPCJtOInV6DO6cqUo/MEuP6wBMLA8HeE4rjSp2686LOtCGGOc/HmW85BngQu5
	zRVUZlVYP0sNTmWrBseIKsuGBt3cM3Uo1L2Ikm0xws1oXn1GYHHD/lCGFPvnRD3wbnmGJKwjKtxls
	0VLFWYfPzhXKoLdVYRer9NWH+uuDuUGhLyPMID+ymYcZdFCyr6prkGaQuPNZNCr4McHTUB61SiQuk
	Ste+n1Wp0G9zHyjJLfRVHcNxpQnDjx34zywRHzjvIFd574toBOgjAnqVJcZKtEia1xGIMmXqYU0eW
	DtWppjRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIax-00000006w6t-1gqK;
	Tue, 01 Dec 2026 07:48:11 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIaY-00000006w1f-0EKK;
	Tue, 01 Dec 2026 07:47:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JIzM553nh1p+AzrggER2SGE/1exXa/9tAbqbg7hMAVGVJ1VaB6ow5+ef5ol6UWIg6eC8dHIZle2g6Nhm9vgw9qECLJkXxur29zK3NuWdvWtHiwEuGYjAD5pMMcN3vVnO9BE+IrXzhlR6ZsGlsri7OLx8/tsBGmaK5up063E2ptJpgqSY4K8Fg/IO7wDf5u7vRwzdfJw/j9u9UJBkT5uozU4DwV+yUWsawnIY/wX6a8DFE/YAK15XS+/dFhwsH/71YxzFLQ+E43GeK3dLuBkMfkfxaf7SlR0tV89uVFS7x1zpkPc9+/NPJ1wAsjaNxRymcyXsqL2Z3+AlujH1kGdPFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jcDrFA1qZ0xmRYoP8OmkXHkUty05b68cpDto+BzKZhM=;
 b=Lg59/Gf2dQpMl+RR6gtZyu30rMIOhrPVachGv+eYDxDwBDUhjRzkrT3bG25GdoIWaAbaLHLbKUemB2OKg6bZLRS7jlsOgrGF7evcuc9cY+HakhL2ZJtYyp7SvwcvmD1vFV1Vm8emzRwL5jAPcfmpqB7vmOUCdvLarZQ8k0g7TejrdAME8+6P8mL4HDln68xenOnjfOJxYJFy/3xQO6T3uUEDiGdeE+uGnxxXxdNNjUoapxfrV/Dv1ZMaahWz28u5MLAStRWIR+UnUj8xYQ/b3sfcRdpDGWx9jOPIYF5742HjJDIibQGTD/0CdGW1tg9fVgxDnH6jE6uOlG2zk9oMRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PS2PR02CA0060.apcprd02.prod.outlook.com (2603:1096:300:5a::24)
 by TYUPR06MB6219.apcprd06.prod.outlook.com (2603:1096:400:352::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:47:32 +0000
Received: from TY2PEPF0000AB83.apcprd03.prod.outlook.com
 (2603:1096:300:5a:cafe::26) by PS2PR02CA0060.outlook.office365.com
 (2603:1096:300:5a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 07:47:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB83.mail.protection.outlook.com (10.167.253.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:47:32 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id AD2DD427EFC0;
	Tue,  1 Dec 2026 15:47:30 +0800 (CST)
Date: Tue, 1 Dec 2026 15:47:29 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	fugang.duan@cixtech.com, Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <aw57kYvrEl53XWqk@gary-System-Product-Name>
References: <20261201051629.3862739-1-gary.yang@cixtech.com>
 <20261201051629.3862739-2-gary.yang@cixtech.com>
 <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
 <aw5onCnHUMBH0ZFy@gary-System-Product-Name>
 <41286edf-0af9-45eb-98a5-f4fc7ce0ef7a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <41286edf-0af9-45eb-98a5-f4fc7ce0ef7a@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB83:EE_|TYUPR06MB6219:EE_
X-MS-Office365-Filtering-Correlation-Id: be64f835-5331-4cb6-ee14-08df4f7f5b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|7416014|376014|23010399003|1800799024|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Tj5+YGQNnUru5kXeEYLDcp3fJJvp6R+IhLk4fHrWoikYnf6JvFQujenQH5Y8xNYFrWX7n6W4nL5j7gl4uqEP3c97vx7SMVMYrOgiLgBR0MFg37rTD17N4Zt/tBtpeMM2J9Dv/zFX0WNMP2M8WcMMQ/VtWXRtUCzHfcGn/bG4eUmY9IZsVwPDFl5yE1jCpTp5Xg/q3X8bXtFAk8uE03pkgVVxu9U8Kvk1yUIKhaaVwarjqz7NVxZ8FR4lNndl7jV2u/u0yOePlhCJNcDY6I4dDKvi6DHPLW0NkCKTicXovvFR1PCkvvcQlRJ1KlqWh53MPVcjEwpUQxcNkbO/1XLT30sxGS6Vfm3yuUYDO0CFc3V4KG8fF47sHzAJpbdU2uTIWgHXAGON1e5cr+z/bPf/teGaCZWBYak8mFhz51/gou6ab/eCLXKNjxpqpgBy8Z6fO/O1O4HM/BlpBNUNute1dCAQlE3TboPbWPwS3I5znyUD6lWZHQA7M7NEOV+UtFr5tCmsn3g/jECrWXwWOD/hgJKxIPGWVhRSQZS672UhmKOjqfwQbiMLNCYVRtR+0BcESbzy2JSgyb6SJX8K/jA+++TSPeVNWpaNUemUhemb6lkQMIAO8CTwY6HO09HniTV96WdPXkW/EIEfCzwtQIDvwar3zRCSwG6SQ1PvOWVrse0sIMJBfcGvB8DJpMZy/z1VcpsprOmLZkBwgcoOPRy9Pw==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cEvegElk2LWsI7xjwXqhbSr5P6clqnpl35764KWAKVgU2s5gWW9G3eIHnWbfp3VTZr1QMzU3h3qZEOlrAROXQi01yTGl7SbNch8yY6qWhRDkbbLpoA8rfkbGG5PIpdQKNtaPbtENyj3bRIkxwwImES+wIo507q7kC+2Z9hrlOPftfnA4Vobc9+WXfT9QTTxlFdOIkc52Xagd2ziD/1FL6J7hcz0Jd70Gfz8a4q4HgXr3qBUDj4XZxBrLk/xVvj5ZjuMIXak5y9pw0XFIxMzuI82/MEbgCib3k30nH1Gg+FuCFL9qlqtKqRUCHzFPloeSKcj7QOSs5DVeQqfmLRDeATVxU1AU0RGGhIgs5hEJngHZJpVWN79MMy4Pde4PJkqDZpAkQ2UegrmQoNI0+2CFKqaYBEYj2SeAJiO9BYU4nr0iQU0JzWqlbmIMSr1izvXn
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:47:32.0144
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be64f835-5331-4cb6-ee14-08df4f7f5b62
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB83.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB6219
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_234748_148792_A10329DE 
X-CRM114-Status: GOOD (  16.96  )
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

T24gMjAyNi0xMi0wMSAwODoyNiwgS3J6eXN6dG9mIEtvemxvd3NraSB3cm90ZToKCmhpIGtyenlz
enRvZjoKCkknbSBnbGFkIHRvIHNlZSB5b3VyIHJlcGx5LgoKPiBFWFRFUk5BTCBFTUFJTAo+IAo+
IE9uIDAxLzEyLzIwMjYgMDc6MjYsIEdhcnkgWWFuZyB3cm90ZToKPiA+IE9uIDIwMjYtMTItMDEg
MDY6NTMsIEtyenlzenRvZiBLb3psb3dza2kgd3JvdGU6Cj4gPgo+ID4gaGkgS3J6eXN6dG9mOgo+
ID4KPiA+IEknbSBnbGFkIHRvIHNlZSB5b3VyIGNvbW1lbnRzIQo+ID4KPiA+PiBFWFRFUk5BTCBF
TUFJTAo+ID4+Cj4gPj4gT24gMDEvMTIvMjAyNiAwNjoxNiwgR2FyeSBZYW5nIHdyb3RlOgo+ID4+
PiBEb2N1bWVudCB0aGUgVVNCL0RQIGNvbWJvIFBIWSBvZiB0aGUgQ0lYIFNreTEgU29DLiBPbmUg
UEhZIGluc3RhbmNlCj4gPj4+IHByb3ZpZGVzIG9uZSBTdXBlclNwZWVkUGx1cyBVU0IgbGFuZSBh
bmQgdXAgdG8gZm91ciBEaXNwbGF5UG9ydCBsYW5lcyBvZgo+ID4+PiBhIFVTQiBUeXBlLUMgcG9y
dDsgY29uc3VtZXJzIHNlbGVjdCB0aGUgcGFydCB0aGV5IG5lZWQgd2l0aCBhIFBIWSB0eXBlCj4g
Pj4+IGNlbGwsIHVzaW5nIFBIWV9UWVBFX1VTQjMgb3IgUEhZX1RZUEVfRFAuCj4gPj4+Cj4gPj4K
PiA+PiBJIHdhcyBqdXN0IHJldmlld2luZyB2NSBhbmQgdGhlbiBJIHNlZSB2Ni4gc2xvdyBkb3du
IGFuZCBhbGxvdyBwZW9wbGUgdG8KPiA+PiByZXZpZXcgeW91ciBjb2RlLgo+ID4+Cj4gPgo+ID4g
U2luY2Ugc2FzaGlrbyB3YXMgaW50cm9kdWNlZCwgSeKAmXZlIGJlZW4gdW5zdXJlIGhvdyB0byBo
YW5kbGUgaXRzIGNvbW1lbnRzCj4gPiBwcm9wZXJseS4gSSB3b3JyeSBpdCB3aWxsIGtlZXAgY29t
bWVudGluZyBpbmRlZmluaXRlbHksIGJ1dCBhbHNvIHRoYXQKPiA+IGlnbm9yaW5nIGl0cyBjb21t
ZW50cyBtZWFucyBteSBwYXRjaGVzIHdvbuKAmXQgZ2V0IHJldmlld2VkIHByb21wdGx5LiBJ4oCZ
dmUKPiA+IHJlYWQgdGhlIHNhc2hpa28gZG9jcyBidXQgZm91bmQgbm8gb2ZmaWNpYWwga2VybmVs
IGNvbW11bml0eSBndWlkYW5jZSBvbiB0aGlzLgo+ID4gUGxlYXNlIGJlYXIgd2l0aCBtZSBpZiBJ
4oCZdmUgZG9uZSBhbnl0aGluZyB3cm9uZywgdGhhbmtzLgo+IAo+IFlvdSBzdGlsbCBzaG91bGQg
d2FpdCBtaW5pbXVtIDI0aCBiZWZvcmUgcG9zdGluZ3MuCgpPSywgd2Ugd2lsbCBmb2xsb3cgdGhp
cyBydWxlLiBCeSB0aGUgd2F5LCBob3cgc2hvdWxkIHNhc2hpa2/igJlzIGNvbW1lbnRzIGJlIGhh
bmRsZWQgCmF0IHByZXNlbnQ/IEnigJl2ZSBzZWVuIHNvbWUgcGVvcGxlIHJlcGx5IHRvIHRoZSBl
bWFpbCBkaXJlY3RseSwgd2hpbGUgb3RoZXJzIHNpbXBseSAKcG9zdCBhIG5ldyB2ZXJzaW9uIG9m
IHRoZSBwYXRjaCB3aXRob3V0IGNvbW1lbnQuIERvZXMgZWl0aGVyIGFwcHJvYWNoIGFmZmVjdCBo
b3cgCm1haW50YWluZXJzIHJldmlldyB0aGUgcGF0Y2hzZXQ/IAoKQW55IGFkdmljZSBvciBndWlk
YW5jZSB3b3VsZCBiZSBtdWNoIGFwcHJlY2lhdGVkLiBUaGFuayB5b3UuCgpCZXN0IFJlZ2FyZHMK
R2FyeQo+IAo+IEJlc3QgcmVnYXJkcywKPiBLcnp5c3p0b2YKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
