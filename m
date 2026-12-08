Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3434606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 05:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anmXTtKW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AcV5yYhN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:Cc:To:Subject:Date:Message-ID:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=UY8xl2RYa8/vHedghiFdmyCbmGmfX5oVN2VPrnp5Eic=; b=anmXTtKW1fRJPRs5pwktSwPvbX
	KXmvwU55Hri+z1apIoJLw3EVVaME5AHTITn6qW0Er0kESPpBhdBrdlrmMvuEpOPRsnc+YrwBsj2BK
	SdIGQC3uTyScjwgjBTe4kMH+w5XUnUFzXus6FP3hmsUz2RWF15pMrzis9rkXA0lD3ALNMps2RMBUF
	aFcHnqh1hMF5HxmYarzQkO07XFDaFiVH1Hxca+Res1z6CzGAStWvpJ+iKjzFwyR9CHT5PoAfRmont
	k+aW3ovX73C/YZOWRM20169PgEviSyNOmmzr0Gh9vqB2nOjaa3JnB4QnrRNS+M2PF+DEQrnrTnK5U
	tP9Cgkbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xao9o-00000008FyX-1qiH;
	Tue, 08 Dec 2026 05:54:32 +0000
Received: from mail-eastus2azolkn190110000.outbound.protection.outlook.com ([2a01:111:f403:d101::] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xao9l-00000008FxP-1saQ
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 05:54:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qap2LunZtP54dJGrUCHmp6vu2dgVADxUxvfU+WpnrRkMPlOZxTHuh+UPnb40VAIM/UEIJl4eZ6am50KVLFq2MCW5QSK49WaSgdNbU3cDHNZ55SUx2//OLE3XKnuWa8qpf+zcajj6koEdEgTr+C/V/9QENjMlEnbBKX9WOpyujCBnoHfofjtoVTUnoJ9Sh4eE/uhLb3nhgqC8Q3t2HMeGSUwhs/oLGm/peBhc1AMaHn/sFb5j7BvM/n/OvfX9SXUQRM8T9vRmL+Ee9h5Rup+6SPAPjl8iXomDTO85PcpHf3Ae27VrqkViA75DgphswkSypc2JDjjJjiTdbjDwecKQuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zmcn4TkUQ0rt9VmhK4WccO+/QbzPSBMN2IqA5rsSLQk=;
 b=TtEE6lAYfHVRvVStFmNA/ds+GQ+KwjDYDqVe8h1DO3bZG29ES1gUvGbH2szPmTouORXUj7J19Rgsdvko/I9EhJqZ4mUxkxN7/WExa+eI3SL+gc2aTheEZbHpmRiieDlFKYPkHtg/uYFOE9+ASa5DTmYGLjAfp7RJapM9mIfSpOiBdmm9cY/hN/iuOYxXYd6+/oD9lINhKGE1CI+AerUGMXZWpBcGjzUiAzvGCyMBV6Rcm+ZFi3RRJcFafjHnz596i+g7drYS5hon2z4yuH29zlXOmDt+JtZCpnQiKdzhucl1ravUDvx9UbmErEbgG+EGHwAytihyc25mkchaU05pHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zmcn4TkUQ0rt9VmhK4WccO+/QbzPSBMN2IqA5rsSLQk=;
 b=AcV5yYhNcAWEWpL+mPCRhrl9JL+FxBXeWr/BTFTGvyv9NOwEqy4vSfYnt9bNotTfP0xSH9xiLo7ZUOfpChCd++kwbCANcY4XuM7yHIqihwafVvQvy4NVi/g8lMZ78mxFGxZ2DaIG/4JorX1eRjEoO8PQiRWef6WovgiqPnPNmbDcDzA4fGZXB1PltP8Y8UJ1mHCiqfUt9NnivXS0qJYqOZGUwhYS9IH09ma0IXcIRyEx8ASzEUM4u/HW5ieuoTsnhfqqDZ5Wj/icIziGEXfRcWhple1p0GvTLoC+yPUsEWfz14Fh04AgX6VUNMDY2syxhqI0zDdV3K5RwI+HuidJvA==
Received: from DS4PR19MB265437.namprd19.prod.outlook.com (2603:10b6:8:50b::7)
 by CH8PR19MB843267.namprd19.prod.outlook.com (2603:10b6:610:31a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 05:54:22 +0000
Received: from DS4PR19MB265437.namprd19.prod.outlook.com
 ([fe80::a970:5174:5385:c077]) by DS4PR19MB265437.namprd19.prod.outlook.com
 ([fe80::a970:5174:5385:c077%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 05:54:22 +0000
Message-ID: <DS4PR19MB265437A5DD7059458E601A93F19D562@DS4PR19MB265437.namprd19.prod.outlook.com>
Date: Tue, 8 Dec 2026 09:54:12 +0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/13] Enable USB3 for Qualcomm IPQ5018
To: Vinod Koul <vkoul@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Praveenkumar I <praveenkumar.i@oss.qualcomm.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Nitheesh Sekar <quic_nsekar@quicinc.com>,
 Wesley Cheng <quic_wcheng@quicinc.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Varadarajan Narayanan <quic_varada@quicinc.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-usb@vger.kernel.org, Stanislaw Pal <kuncy7@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20260908-ipq5018-usb3-v4-0-b789702f0695@outlook.com>
 <4f586fa8-e7c1-42fd-b853-a2093e8a243b@oss.qualcomm.com>
 <avVv6IyiHlklZdvp@parshuram>
Content-Language: en-US
From: George Moussalem <george.moussalem@outlook.com>
In-Reply-To: <avVv6IyiHlklZdvp@parshuram>
X-ClientProxiedBy: DX0P273CA0059.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:5a::14) To DS4PR19MB265437.namprd19.prod.outlook.com
 (2603:10b6:8:50b::7)
X-Microsoft-Original-Message-ID: <3e099e8e-4f78-4139-b754-eb48cf92b1df@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR19MB265437:EE_|CH8PR19MB843267:EE_
X-MS-Office365-Filtering-Correlation-Id: ec1262f1-702a-41cc-7c27-08df54efb536
X-Microsoft-Antispam: BCL:0;ARA:14566002|41001999006|5072599009|6090799003|23021999003|15080799012|37011999003|55001999006|24021099003|8060799015|19110799012|4140399003|25010399006|3412199025|440099028|4302099013|10035399007|53005399003|40105399003|41105399003|1602099012;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bHFpUXpOWGplblpmU0RMYngrZGdWK3hSZi85dXlscG1qUFQ0VFVKN2tFRFVR?=
 =?utf-8?B?Qk9nejlOemR5UldUN2JXSGljbStGcERpd1pBMXpySlJVWlBlYVNYTHY0MnVT?=
 =?utf-8?B?ZXlDaTdsSWpWUnp4d1NYVHdJSEVpTkxSNFphUElUZ1pXVm01ZmtwNGpRd25i?=
 =?utf-8?B?RFF4WndmMCtSaDdJRC9LQlNCT2o5WVRIYXYwa1VEZG1YYkQzbVBTQkN5dTN3?=
 =?utf-8?B?WFlGR0NvK3hHY3NDVXlkNldXMHBuTXBUUGU5d2IrdjRFNEE5WC9MdURuOWFj?=
 =?utf-8?B?dWdwMEprQ3BHWVlteExlSmorU2J2V3lkVUpJRTZMQktKUm9hY29iU0lzRmpI?=
 =?utf-8?B?bUNiNFcvYUQzRE1oaHdZazNqa012bnAxd3cwM1dqSWN3blAxSEwwdTJnV0lz?=
 =?utf-8?B?WEN0VElGS3ZSdDJOVDIzMWJKb2hNM2pWSFhrZFN4WHJNbGMxMERaR3VIblZV?=
 =?utf-8?B?NDZ6ZStxMHY3ZFNucUZMOTBBbEFmUE5wVXhwd0tHZFpYUnAyMFl0Ulp5YjY3?=
 =?utf-8?B?cEtWNGZZZ01qSEhEYjdUTTNZdnVtazFuNHlpbDFQNlZiSFVLVkM0YlU5OHhK?=
 =?utf-8?B?b1l2bkJOZlpKUlNtVTFyOFdGeCtKRzhSUGJyWFhIYTZQMDd4SlNVb3RNd2Y5?=
 =?utf-8?B?S2pkZTltMEtTRkE3ZUFmWU5UTERlTmVUcVV1d0pVdE9XN1V6WWhLbllwR1Fo?=
 =?utf-8?B?d1NKZzZHaThBYXJTdHNMNlUzMHVGb0xKYXh0dzB1RktKM05BTkk5eHUzWjQ2?=
 =?utf-8?B?NW92YWNpbjZDUW9YdGRqWXBxVG13aUZDNEJOOUwwemovRk8wQlo2VEZWZkFW?=
 =?utf-8?B?ZDBrbmJWaUVVbmZvVUtwV1hWKzRxV0p4b1doLzZZZmpHZmIrVDA2NG1wenRD?=
 =?utf-8?B?S0duRnRtNEhXYzBVZ3dkOW1pbHdlYmlSQkZyUWFOMC9rTTA4Y2xoNGJRMnBM?=
 =?utf-8?B?OHdzRllCbm9WOXNhSEhoOWdHeWI3clNNRGJpZDNzckp3aVI4dkFLTVhHMGgv?=
 =?utf-8?B?UW9IMlVKUHF5cUE2ekM3SGEwWnVDZXVrZlVXYVpkWDZDT3hLN2Q4Zzdibnhu?=
 =?utf-8?B?RnVVRExKMU5TSXVNVEpiSFhkeFdDUUNNbUQySXM1Z01FU3JJbis3NGwrUW5a?=
 =?utf-8?B?eUhaM2lWL1ZzSFphejhORmZjcnozYXRXc25WR1JIOFV3NEh3cjcyd3ZJd3lE?=
 =?utf-8?B?MWZuM1pUUkQ5dUUwUjd4SUZuNm1qUVZWc2prRW5PRlh6SEJwd2hMWkNzUFpO?=
 =?utf-8?B?TktMZzVGSzhlQ3hHSE1CRGljYmluUjFvZVhaSlUrU1BXRkVvY25NaWwwVG5q?=
 =?utf-8?B?RmdWOVFRUkJHVzl2ZFphOCttS2trRU12MUxmUkFFVmY2bW82T3pDZnNYQ0t3?=
 =?utf-8?B?MUFXMzY4WFAwYVlDa0NRYmZXeUVpWXhNTXhsNmtxZ252a1FXVXZ4ZUVVRXY5?=
 =?utf-8?B?akJ3TjZaUEhPTlRRMGxUVnVtZ1BTdncwUW9lZG5CREZCanJhUEFuS1hGRkFr?=
 =?utf-8?Q?1IN949rlE1NDw1MHBriJzBtmMR8?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NjlwTHd2dTZEYVIrbVQ5eCtKUktBK2gzeVhJVU0zZzIzQzd6Rm9IbTVaS0FN?=
 =?utf-8?B?SGxYM0FENXAxRTBvRlNlTnFJbWtwREN5TGZFRk9DMDZlZU10SkNHOVh1QUlO?=
 =?utf-8?B?M05JV3A5N3laMFo2TnpKbzFCOUVKUUxLR1dudHpkRnlYTXhvcC9NdGJxazMw?=
 =?utf-8?B?aW9FdG40OCtPWitKZGpTU3ZLQ0g1NHVaT2dyOFNlREQvTys5c2VyaVh5WVVP?=
 =?utf-8?B?VjB1MjZPT0RQYWdUUDV5d1BzZmhLbkcvMmZpcUVPdUNaZmtLNVdlb1JEVFpr?=
 =?utf-8?B?OWpKb2FMc2w1d3dtVFdFZFBVZ21wVE1tTTNnbGM5WVo1RjdZdklWUm9qRlpm?=
 =?utf-8?B?ZUVMUXJqZ2s1T0ZCM2JiS212a2FjcG15Y0FIM05SSjV1WDB2dlJSeUhDMjhI?=
 =?utf-8?B?bHBHdTVkNStDQkJlT1R1SnYrQThFaytvMnd1VDRtRzZ3NWxRdnJ5ck1hdW1j?=
 =?utf-8?B?ZTQzQ21VcWFLcnpNd0ZEd3V0ejJSZHBxb3dGZ081RUpqd0QxVmd5Q0UzYmZa?=
 =?utf-8?B?dEc0eHVaYThyQkJISXJQY1BvNHFFVVVSdFk5b2hPb2MrejZteUhNNERYb1Mx?=
 =?utf-8?B?Qi9uQTgzUS81YkcxWEJoaWN1cXMxUDdibzdxSExyMnVDUmhLcVljT1ZObk16?=
 =?utf-8?B?TlVNQm9McDJxM1p1WlhNbE8rS2JadEVPdXc2SmJ0N2JiMFU1ZjQvcmptY3Uz?=
 =?utf-8?B?WEIvbVJzbWQ3VWFUVlRQS3FzblRkMG1McEpTZDdzMzZUOUI2ZFd1V0kveDA0?=
 =?utf-8?B?eXhSMm1uS2NPbVVjREhRMWJiZW9oa1FUY09rdkp2SFhQWTM5VlRRVXRQTGYr?=
 =?utf-8?B?RnJtTkRDTTBXZkhJcFBXYmJlTkJoQ1pDRFd4Vk5xZzhpT3pnOUFJTDJRdnov?=
 =?utf-8?B?ZXpQeS9HZVR1c1Q0VTdXV1RjV2RaNlhLZEZBSDBBSk1RZk5jeHVVbTRWRFp4?=
 =?utf-8?B?RnpEQTViVjQ3ak05YjdxWXA3cUhxNFd5bCtOR2JqZ1VIRVpkV3k2YUJNUDI5?=
 =?utf-8?B?dW9WWDhiamV6UUd4UmIzQTRUWXNSdkx2ZVBqek9XM1dqaXMyZnBZTmJXREZh?=
 =?utf-8?B?OUprUW5LeGpRMk1ZQ052MlFaTXB6TlFuV2gyYk5hV1RLY21lVStiZXM5MEkr?=
 =?utf-8?B?TnU0aHA3Y2t6M2VMcm9JaGJqNkVUQ2RBRG84TmI5NUFVZUlNRytuK0hkVmx2?=
 =?utf-8?B?amplUzdMRXkzQXR6ditWTVd3NUhnZ3pubHQvdFN2VHNwL2ZZQTdWZmNQV2Vi?=
 =?utf-8?B?Wk96WmFoUENidU9FSTJDUFdYK1dlMnc3cFJJeU1Jb0x6UXZBakUyallsTW5E?=
 =?utf-8?B?N2g0Rkp4ZWUwUlQ0WEpwWmxlUlFDNjR5RTh4eHhwcElTWnZtazN3ZUZrUjRQ?=
 =?utf-8?B?NUxseVRtOVZ2Z2poRlpVSm8xRk0ycDduNXZ1Z3BWTDVndzRmZldGZUhHdUFC?=
 =?utf-8?B?a3c3N05BY3Jla2gyaXN0OUNoRDRvLytSSlZpL3BoU0FlZWV2YUVwYmVKTzBP?=
 =?utf-8?B?ZGVmK2YyMlJkemNnVW9jUWdtOC9XeE5QeWMrMVFyNFd0ditFZE1Wa016WUk4?=
 =?utf-8?B?L2F4b21XQ1Z0RTNBQzVNeDVONjBKYVpSb1JBVHUxM3cvMmxJYjFrNnNSdVEz?=
 =?utf-8?B?cHczT1RaWDhqanBwVU5hTXVsQkpkd1FPTW8vZzlYR3VsUkl1RHAyQXVObnFZ?=
 =?utf-8?B?K1ZGTHYzNEZiTUd3b0RqM1VqYm53SUUwTGtkK2JIRnd1akptWDUvQjdYUG9n?=
 =?utf-8?B?UE1qbENPNVdicjU0SUdlOTdVMEdHb2JBNGp3ZmRxNXJCYWtiSVg2MlFvN0Z3?=
 =?utf-8?B?Z2JNV1lhMjlia29hdGp4empGaTUyeFZNNHhjVFVoeGRGbG8rN1F4b1B4RU5u?=
 =?utf-8?B?SG5QN3JYYWp5UDZZbFlsWmd0ZzRrR3RubGRKdmVZeGhtUkE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1262f1-702a-41cc-7c27-08df54efb536
X-MS-Exchange-CrossTenant-AuthSource: DS4PR19MB265437.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:54:22.6765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR19MB843267
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_215429_510754_DF4B9C08 
X-CRM114-Status: GOOD (  15.14  )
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
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 11:51, Vinod Koul wrote:
> On 20-10-26, 09:59, Konrad Dybcio wrote:
>> On 9/8/26 11:40 AM, George Moussalem via B4 Relay wrote:
>>> Patch series adds Qualcomm 22ull Super-Speed USB UNIPHY driver support
>>> present in Qualcomm IPQ5018 and IPQ5332 SoC which is required to enable
>>> USB3. This PHY is interfaced with SNPS DWC3 USB and SNPS DWC PCIe.
>>> Either one of the interface can use it via the mux selection present in
>>> the TCSR register. Current patch series adds the support for UNIPHY with
>>> DWC3 USB.
>>>
>>> The series is now split into 3 parts:
>>> 1. Flatten USB Controller Nodes on IPQ SoCs
>>>    link: https://lore.kernel.org/r/20260906-ipq-flatten-usb-v3-0-13e4e0f63123@outlook.com
>>> 2. Enable USB3 for Qualcomm IPQ5018 (this patch series)
>>> 3. Enable USB3 for Qualcomm IPQ5332 (to be submitted)
>>>
>>> ---
>>> Changes in v4:
>>
>> [...]
>>
>>> - It's worth noting that I left the logic to register 1 phy in this
>>>   patch unchanged despite Konard's suggestion to register both
>>>   (PCIe and USB3) to avoid changing the existing binding for the
>>>   existing PCIe phy instances in ipq5018/ipq5332. Although the silicon
>>>   is capable of supporting both PCIe and USB3, the instances in scope
>>>   are wired for single mode only. The next patch set will register both
>>>   PCIe and USB3 PHYs for the combo PHY instance in IPQ5332 and use
>>>   #phy-cells to select the right PHY in the respective PCIe and USB3
>>>   controller nodes.
>>
>> We need a bindings change either way, so might as well do it
>> "right"!
> 
> Are we getting an update to binding? Or is this good to be picked?
> 

Let's make a decision here:
- Dmitry requested that the updated driver must support the old DT which
means I shouldn't pass the PHY type using #phy-cells for single-mode
PCIe controllers:
https://lore.kernel.org/all/gn43qixdtbq5iyfqvzibdtx4lmwpkt2ieahr7oqsxxjfpldb6d@xbxhbdrq4e6b/
- Konrad's request is to pass the PHY type which requires a change to
the binding and DT files:
https://lore.kernel.org/all/f328d93e-2df6-4c94-b7c9-cc0ad6158f46@oss.qualcomm.com/

The current driver leaves the single-mode PCIe controllers untouched,
introducing no change to the binding and DT files. Support for the
single-mode USB3 controller on IPQ5018 is added without registering two
PHYs to stay consistent. My intention is to submit patches for support
for the IPQ5332 combo PCIe + USB3 PHY after this series is merged which
does register the two PHYs and it will pass the PHY type using
#phy-cells as per Konrad's suggestion.

I'll leave the binding file name unchanged as per Krzysztof's
suggestion:
https://lore.kernel.org/all/20260828-wisteria-fennec-from-arcadia-a44ebe@quoll/
We can reconsider the filename change when I submit the patches for the
IPQ5332 combo PCIe + USB3 PHY.

I've got v5 ready to address a minor change (removal of inline keyword
as per Mani's request), so kindly let me know if we can proceed with the
current design or whether you'd like to see additional changes.

Best regards,
George

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
