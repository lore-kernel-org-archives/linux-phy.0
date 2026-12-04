Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFB7606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kov5V3Sv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=uECfbry9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VVfNmUl6;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=abui8rr2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e6tnlvMWi/N3KEE3jDT6fMDDCJlcbn+g1wykS17KqPM=; b=kov5V3SvmEsw65VfH51MjHtXDV
	DiCnmT1SBV05NoAXDNkvW9GwHQ/CQEc2xKKubJ2c46s3Px3ynS2mNn8lM6mP3gvwqjmSIsdiTj47R
	9SSR9svnrURO8vFEireumSwHbdPszckqtecn1IJojxbhxIwyCJUpc9tuNCFf58srVKV8iN4tb+Ppi
	PSuIhrAXZBTFD8wNsYsUKDRw11oBWzlQmjL8IM9+qJPINF8mLtm0C8voCf/TY0VSupyyoPd7jasry
	XRMXNjNj5xztO3evoNC+TpoEArYJeAe/W58hLWv9THAr9f1V6tv59QhMbDHVhgzgYCHKaPwQZzXz1
	tKcqMWhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJoF-0000000GUCJ-2Il4;
	Fri, 04 Dec 2026 03:18:07 +0000
Received: from mx0a-00230701.pphosted.com ([148.163.156.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJoB-0000000GU5k-1NDJ
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:18:06 +0000
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kjwr1217329;
	Thu, 3 Dec 2026 19:17:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=CaGbpD9mWkySiicwZRPT2byYr0IjSSi6M7yETcrC+lo=; b=
	uECfbry9BT5ANHGOm94gOpYIQonIRvahSRhnsGdhS+L7ej2shfhrRiImV72JDJsT
	3LxEimZ6dNkF4+rjhPhPeQNQkdk8mf9ebaLMWy0qw+WN+wqAgq3/akTDOIdjPuPm
	3Vt9fP/Z+IbAtn4zFAWYSbme49LbpDurphwtYhksPFG6PwensTSiThmMwSqHtFUV
	cRy+zrbhWyoXIynl0+UMI/DXdoJ6gFokXLWHseu7thh8U3/CEsa958XZZSwTxJm9
	7LFtX/7WRoBpxxoE7thanyV/CBqOW2X1CukNiwhTRvcmirahuQn3UMfQkCnxtnOe
	I0CBegm/f4mGWRVkZtAm2g==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbg3q72w0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 19:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796354266; bh=CaGbpD9mWkySiicwZRPT2byYr0IjSSi6M7yETcrC+lo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=VVfNmUl6ZQMQAFIi4FXv0oMXnbj5Y4jzbwB3brJGqF3QUknzCTLnpeLhNZx1lUU70
	 UWyiXYftzR8VfT4cw2a/6xPo/2LtO2M2OqQsR26SA/OZ9TlbyE9vrh+Z/5LMEiAG6h
	 Vcp93LjWRQaABATYFpKs6uHi9XLEt0MYkhknVgFLhEXf06qAp1/RPxrnWF+Trat8Pm
	 QXX5NlbRzv26IH8tgXr04+QOcTYuIfP9tpKR+oD44LmxgSxw3n0kfDyngw8bPjvOrv
	 7CS0SUhSaX56vf2DZQSCqfWDaas0Wt+GP1iQ0l3EZRpVTVgrfJmW6cR9aGZM78sljr
	 6APLzn1a9/m6Q==
Received: from mailhost.synopsys.com (sv1-mailhost1.synopsys.com [10.205.2.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 55DAF401A0;
	Fri,  4 Dec 2026 03:17:45 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id D415AA0765;
	Fri,  4 Dec 2026 03:17:44 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=abui8rr2;
	dkim-atps=neutral
Received: from SJ0PR08CU001.outbound.protection.outlook.com (mail-sj0pr08cu00103.outbound.protection.outlook.com [40.93.1.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 0F8B54071B;
	Fri,  4 Dec 2026 03:17:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QEi7hKbaaMhlTnvXIhy2tXI1helEa26Fi4Suj/6SGGoZYnYcpsZrGLmT6pdQaSZfd9RGNN4VGITp51TDz1Rr/hQBxlFBy4JRGHVecJp27fp45BAkxW+IlcTaiAMQJFMa8l2KcLSat3XsPsjivD/9fKCczhbXw4LsoAp5RAfGr3SY4OtKploteRrJlTEZ5l29v2gP0AMdovuezOtIr4MOL+Ow/U9vebVIWT7UEScVMQajL1Y8kWn1jYC4HLl+MptDfk94mgEfv+kiMKNWu/4v6wU89G2pUeMdNc3Z5NMA/7H/kqwzBF6IVu8/917io+aVMhESXeilKYyENJLYNX3hFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CaGbpD9mWkySiicwZRPT2byYr0IjSSi6M7yETcrC+lo=;
 b=ts7kw7ct4lc38nBv2CjoPzOSmaCPnDk6K0fivWpNMwbsoueDWYy5apBH/VJ4zdUAcZ6ba1BqIpuqpQabawiQ7MLMlPx6y/xQDYkHkMlIC7lsGWkM41hQghTOxxhRiS4I36XqFqTA1ixKrrQAot5Jfx12UJmoCGbFQksRVFdBM8taJ3Ja9KN70p3C4+oEAG5ycQas9Du7COvIp5/JQRFZo1EBKFEFQ9L9o7zDDKTlQYl2Hl28k9bnwvNApUaDaoxuxn8+BJL4Z01HTND/z8lw5Mrrxy6Oba3l7GBZ3+kn/+sZg/VNGbhwnLJN6yh2tUCqGMxnkDUse9UQm0SmuJcglg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CaGbpD9mWkySiicwZRPT2byYr0IjSSi6M7yETcrC+lo=;
 b=abui8rr23w2q7hHNP1iC3Bgp+eprj6rwlDAu7tNG4lWHLdJ9TwtQwRiporAkYJF6oL9JC/ql51WX8jOTIY1Sv1atDcl5+ZIHh2N+RF4/fBceQe14+ypJ8n+ERg3Ap6Wj+PN5vEw84MIsqqONz8tmFwcXwsCEqf+gjWrQ9Jlteo4=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB7582.namprd12.prod.outlook.com (2603:10b6:8:13c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 03:17:35 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:17:35 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Peter Chen <peter.chen@oss.qualcomm.com>
CC: Joonhoe Kim <26rote@gmail.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "robh@kernel.org" <robh@kernel.org>,
        "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
        "conor+dt@kernel.org" <conor+dt@kernel.org>,
        "andersson@kernel.org" <andersson@kernel.org>,
        "konradybcio@kernel.org" <konradybcio@kernel.org>,
        "heikki.krogerus@linux.intel.com" <heikki.krogerus@linux.intel.com>,
        "abel.vesa@oss.qualcomm.com" <abel.vesa@oss.qualcomm.com>,
        "abelvesa@kernel.org" <abelvesa@kernel.org>,
        "wesley.cheng@oss.qualcomm.com" <wesley.cheng@oss.qualcomm.com>,
        "krishna.kurapati@oss.qualcomm.com" <krishna.kurapati@oss.qualcomm.com>,
        "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
        "dmitry.baryshkov@oss.qualcomm.com" <dmitry.baryshkov@oss.qualcomm.com>,
        "neil.armstrong@linaro.org" <neil.armstrong@linaro.org>,
        "val@packett.cool" <val@packett.cool>,
        "balaji.kalkonda@oss.qualcomm.com" <balaji.kalkonda@oss.qualcomm.com>,
        "tvlad744@gmail.com" <tvlad744@gmail.com>,
        "effeffe99@gmail.com" <effeffe99@gmail.com>,
        "prashanth.k@oss.qualcomm.com" <prashanth.k@oss.qualcomm.com>,
        "yongxing.mou@oss.qualcomm.com" <yongxing.mou@oss.qualcomm.com>,
        "tapas.rana@oss.qualcomm.com" <tapas.rana@oss.qualcomm.com>,
        "vkoul@kernel.org" <vkoul@kernel.org>,
        "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jack.pham@oss.qualcomm.com" <jack.pham@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Thread-Topic: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Thread-Index: AQHdeCP5Hckp0N6YuUKm2P1FHVdceLc8i+iAgA6CTYCAAT2FAA==
Date: Fri, 4 Dec 2026 03:17:35 +0000
Message-ID: <axIv-85ZulYK7Lgt@vbox>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
 <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
In-Reply-To: <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB7582:EE_
x-ms-office365-filtering-correlation-id: 1a1314bc-cd59-4936-6ebc-08df51b524b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|22082099003|18002099003|56012099006|10067099003|11063799006|38070700021;
x-microsoft-antispam-message-info: CqZTO47+lBgWahNoesKe1LvEF2FW177ZfNW/QmSmMzs2S/wG/2SKsqUQJK8M8xOUNCBA3eCvU7K6mH+/EcOkP7hIgWyOMoi673vH30X+3PwVxhxOAlEGwX954qtZa+RkWe08sLXE/vozFniQdTNdVKK1RjYHuJphC4boK5SR5NMOaU5DDM51f6ZWdJspNAY2UA50NvNwXKza9BiIHyVyacjq8wBrUv3sLVrdI5pHQgpU827OO/HkZtUkQvQ+BYUaFppxaSJrE3RTqL+6zFSxpK6ryRvo2xpkfvAgcLNZ4XQl1zjKqS3nPiSLzuUDLNnifYE9SuU53+ReProO4BRgCnzRYlA1c/eG3sNm+arnYPVLy0tAXs22uAiHCuegxfbgUa5EHXwjvU9WB9Ys7oIPpfJPQx/0WH48HvDfPLIZTU+xjN1zZaoFABzu2d9i9A9przDIGmlHhTnhCFGSB6UdhbqVxDHup4tnylR67MbT3+BcDV8E6ao4iM6rPWRl6Cak3f1v7DWQvrguiqtfaxRabpZRIDO/D5f8LEsuA31Md/nC6UwyNC0kHaqjOsqmiClscMqe9OKifMFbzwCG/JILLwUAZ+f4BB3EGBTJ5aE7WnvgSI3uPwTKBtKCu6jxsFqcVvbzeF3QT8Jf90utRV2U6+vyRUDWuqYjXArCSqOf07D+k1UQzNzIr3zP0VzfwpkBAwgRkd+cZhBySOilmeiOn6X/Hw6JdJju/RSmPFIGTfI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dGtPVHBlV2wzSytxQ29SNHJaRFdUUHlCaUhjODBSb2J3L0QzaDdUUkpnYUti?=
 =?utf-8?B?RTZNRkg0VGFFZ0lVdTc0YVNtbElKcWNsY1ZjY0VUcUpoSmQ5dmVEQjZyc1Vl?=
 =?utf-8?B?Qks2SXVuWVhITm15U3c3WW9hNm4zYXozY253Y0VLYkU4Uis3M3ZLRlhGdnJw?=
 =?utf-8?B?a3RwN0VWMVpCMVdUbDlnR1RNUHBJVnJPTE0zZ2tWOWhVY1NKUjdWb2pPNUhi?=
 =?utf-8?B?bmYyVDZFckJZYmRVWndxNzBGUFZ4N0oyQ2N0eGlENTI3WnI1dkFMay8vM0dG?=
 =?utf-8?B?ZmxmMnRYMm5YejhyQ2d1R0hvelg2MGYxWk5Tc2ZzdHlPKzE5WGQ3TGpCN2lz?=
 =?utf-8?B?L2VnMmp3VFhhN1NRWVJmUWVVT01TcWNaQlUrdmVpL2kzNm5zVkwvaGFlKy9n?=
 =?utf-8?B?NkxraDhPcVVtQWliZlJBRzJZYVFSczJ1WVR2VWxXa2x3bE5YZm9FbDUvR2ov?=
 =?utf-8?B?ZjB2UllnelJEQ21WUU5NNUxIbFJsK21YVXV1c2QrMklTZnI2UkE1WVI5US83?=
 =?utf-8?B?dU0wcnkwQjVSa2s4aVlkTFdteXI2MkxrNm9pK3NWdWloMkxLRzFsUEpyZkph?=
 =?utf-8?B?dVc3M25IdEdTck9BVGFBK2gwVy9NY1F1QWlRTi9yZlo5Q3FQc3lTWHBQUk9U?=
 =?utf-8?B?d2NpTHRsYjJBUmFXWWRsZWJJTXlMcWozU0FYWHhuTXlOalZncERxN0RkUERl?=
 =?utf-8?B?b2p1R2hQZHdidE9Da0NSRXdsdys2a2d0ckJuZVFaWkpDSG82SjFMLzBPczA4?=
 =?utf-8?B?elkzUjRHaFZWUEVrVERENmh3VDJkQXRhckpuOXVLdHhtZ29MTEYzZXU4cmY4?=
 =?utf-8?B?M1hqaWxRc0M5Nzhvck8yMG1YSk5vbUhmb256OE9sUEtHZDJ6VXpqdVVvZUVj?=
 =?utf-8?B?aldpVkRJN3VLYW5kWTRJU2c5WFNMZlhLNm9Sem1qNXZrTmpQUmZMY3NJWWJz?=
 =?utf-8?B?VTM1cTF5bnNwMEdoS3E4WkN2Y2RFeGhIaTNBZTFJTm1mb3JweFhEMERONGQr?=
 =?utf-8?B?QW85MjgxeEdNYmJwdHhWd3pTOEdxdmcvU29QanZlVWtlYnR6R3liZHplRGZQ?=
 =?utf-8?B?RWtjUnRnUGZtcHh6UlRSQ2F4Q2ZmK3REeXFZenRHancvelYrVHRuQWNrZy9w?=
 =?utf-8?B?dGFBRFh1ZmRDZ0xWSVNyY2R5R2NQN0hxTFVzWkZTdVhuZnVQQ2YvaENnakcr?=
 =?utf-8?B?NFp4cG5kSG9LUzJLSDZGMmxGZStBWThsczdSaWRrY3NQR2F3cXhPY2l4clNr?=
 =?utf-8?B?cXd1ajF2UEI4a1JCTDk4dllzZ2FXbHBZTDM0NlNNSlFJaFdQV0hXczF5cGY0?=
 =?utf-8?B?Vi9mdFFHZmZoekhOZnNOSHdhUThBeXRTcjRtc3NTdGhPTzVacllreHJGQ2tF?=
 =?utf-8?B?cVJIalZWQUtmMGFHaHB5LzhZeHZtT1A5ZWVVNk1MSFNOeTlnU2p6YWovQ0Ex?=
 =?utf-8?B?NktTVC9ma3lsblEyRTEwK0lGMFZYRytPTCtYYW13U2lZcVRSVDNFQnFEWWpr?=
 =?utf-8?B?UlZmdTIzdmlLdkxWaVoydXlGMk10amZkTkwycnBFV1B2RC81Rkw5aXpmeUdD?=
 =?utf-8?B?djUrVmgxSkJkTE1acFlIVVoyTGJTVUMxNXNQSDhLYzlqVUV1dGFhbllUbXpP?=
 =?utf-8?B?NUN4N3FBNFR1MENJVStqNk9tL3NWbWlhd0RJZ2lyVkxLRXBKYzl2am1uWkF1?=
 =?utf-8?B?d044ZHRTbTNOb2pEUTZqZDVMVmsyRGFiQThiVnh2L3lSTi9rLzYwVjEwRUxX?=
 =?utf-8?B?N3hKWEZ0NkZ6WFlJZlFnQ1pNNDhDU0dFM3dRQ0dhRm5TZ0VTRndza3Q1TzB6?=
 =?utf-8?B?My9LU1NLdmZqakF4Y1d0eW5HUXh4YngzY1VvR2VyTGx2TnFVNTJzMXZBUDBl?=
 =?utf-8?B?YTZCZE9aUmZObjYxT2xaU0thdUVxK2tOeTQzOTdQN29BeEFMd2g2d3BzWTR3?=
 =?utf-8?B?S202bEgzTE8rUnBkT1RuRitscTZSRkR6WWdGcnFBZVEyQ09GOWhtSHZ4RHFz?=
 =?utf-8?B?cFd1a3hjd0VHcnRvTlI5eUhUOHdCZGpKazF4WjdZNnJBVnh4c0VXT3AwNUJG?=
 =?utf-8?B?ZXZLSTk4a1NSSEJPbjFoTmhyeTBvZFppMXFVT25rclpKZHY3UW5OTE9TaGVQ?=
 =?utf-8?B?VHNpa3pnVFBVeWVsNnhhc3N0aXZKdjR1UTg4cndpaUprUTJVcFMvRTJkOUFK?=
 =?utf-8?B?MFZzUkNiMFJraGY2MkowRms0V0ZMQkR3allJMis3N2QySi9OOWRKVW9Ud1FX?=
 =?utf-8?B?L214a2xISFp0RUNiNjI5SW5FU1pkeWc0eGxJS2EvYU93Z21RcTNUZHBuUllK?=
 =?utf-8?B?NFU1UTBoSXVORU5hRUFSTlhxZlN4Vmtkc2dNd2Y2c2pYbDNyenVydz09?=
Content-ID: <659407C684883245A8208CA6C9DB2332@namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cKrU65t+GAhFsuXBqq5dy86bwBjPqI41pQXAIke5NSkwvoC9W/PxrM68Z7TRqWIGElo9DZDDEJHnveHTIo1AR+O+fDYSM57kFkvNK7hggkaBsrm31qW4R2nlnACyG+Bg90afwfsYOrwqzrMAQvue6y4ZC8+Vm73xKifZgiTlGpWcB7y+w1IoqyyGquaHuAG/NJjz9XyuDeaudG05Ml62fabRFte8o+V0AsZn0ZyyOu1essmm/ufvnMx24PA9R1jETPLqWFiymJyXeWhudyOhxLwhsnnI4gt0RB/LllVGxFotcs1+YvQmzrZJrO7qcGi9F08COuaSx+Q4DhbZYB5tow==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: h7LiNyZ1WYzi7pvl+L56xlcbpMvNU7XTPxIWTxMp5m9a3yGca5XZHv5VmRAFA3da9VfPbX2X4pjrXNgsxEhoDf9TqechfUdhLVdBVux4seZCFM1ojMMDIipoojuZztMqob1dMnGbQb0CV3r7wt+sM8IpK/1+6U4IXmbC3404BCrr23SJj8ezaOm2pLYl/8bh6zrR5vdXr73Jz1YO9SnGrqWD8ruTwitr3xU0CwI9VLsdQAVDFGTRXfYxNT5cbs42LNV0lOdJq2AmLgy0ziBmFNDnklZm/x4XBJxXuHB1wJ8yomZHBum2EWQt/oVtYLHcSfWCujXLsW9qINonQswn7iVknWvQcDrrGdAcvTO3mdg3l1sSMF7vU5S1OHFnBVXB3otp/JxuXHDTUmxniKt7LiBhbyu6vstlS3RAn7EAkt8My8uqDfds7eY4gGkSKW3GGzQJPzXilOdDiImztH7SgjKg9GW7EbFfb7fgJ4xM+5qMq6mDGXhJie13stdhymEs9n00kEBo0rjzpPkdtOBinWHoGC7oyG2NJNIvNNL/Nx1iJYGaUAyyfWLs1vtTS881Sld1/gjSohh/kGsq+yC4iX2XDa+d8g3v5dyrBOv4ctAMAKeknzIqiMPdFCQoTiHH8XuRUGbVJWJdXgthwi64Yw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a1314bc-cd59-4936-6ebc-08df51b524b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:17:35.5982
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vkdy9ms6Z/7IduJQ8sERtko8F0t6xVCKRg/+HpHsIVR/o22dgQ/5sSqAeZmGCZGjhgBUqwon57R5FU+sQBgg3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7582
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxMiBTYWx0ZWRfXxohaoFgyJSH9
 +pQI8+ppWnoG06WLR65Onsgp0EXpXjs0iYA3LvZbpDNQD/bf8zl52mX71/Cfsvqq2GoQJkaxeTO
 hNnMj9cMnkIzIaoCuogkvf1eGLUfSKQ5wK6J2snUzu28A3CkalnvO/y0GZmnsDBGnp1pCPG5HzY
 E75Q4AV+ux5U3Ivb9i+VNHpp/KOrWE4BKxKUb1bTGpP6YUQdnlZSjbEs2aaHhXtnGmo8+hFG0Gi
 9zJM3by/G0PfOjtFhyYLKb9NkOIiS5Fud4wAH8BxrCq2RE5YRLTBXfHYYErewztUY56+3hFB8/C
 gjoI9mOW7jTNCgGgczD46Z55IaW6X+sdBy3XS4Tm0hoYOuiJbUlTdIeom2Iv3W2w8hZyYe7dgjY
 DvJqR/DgRVOzgkXnRmnJTuk7xQjWaLIYlDRAcSEyGS60b0dAbzMfxbAoCFCjP5qTWPT+Fw58E8/
 beZUTl7GMilBwWNrePA==
X-Authority-Analysis: v=2.4 cv=Q6VHcI2a c=1 sm=1 tr=0 ts=6b1230de cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=0qkQG_9SWMm3yHwBwzwA:9 a=QEXdDO2ut3YA:10 a=QYH75iMubAgA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxMiBTYWx0ZWRfX2+s1F9aDrzdt
 UlueBSrqBmEkGqSO5O7gvB8wTMgjqzJXkbpBuiVNC+OlYnxtGBFzyU1jimdaS7jBkMlZ6qqYsG5
 IP87WcWdcVHdL/O04oPBmUuR/ifpL1Q=
X-Proofpoint-GUID: JLxVcJic0HHi4o87pFL_si1Q0QFOjuCG
X-Proofpoint-ORIG-GUID: JLxVcJic0HHi4o87pFL_si1Q0QFOjuCG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 suspectscore=0
 priorityscore=1501 impostorscore=0 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 clxscore=1011 spamscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612010000 definitions=main-2612040012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191803_386590_6E247599 
X-CRM114-Status: UNSURE (   7.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026, Peter Chen wrote:
> On 26-11-23 18:47:07, Peter Chen wrote:
> > Thinh, What's your opinion?
> > 
> > Peter
> > 

Sorry, I missed this message. I agree with the phy notify approach,
keeping the change in dwc3-qcom.c.

Thanks,
Thinh
-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
