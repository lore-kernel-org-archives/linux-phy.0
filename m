Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E83B606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bL8DiwfE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nawngHvC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DFNCxbNR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0JlbxmD2YLVmjCtJK8BlB8h4qNJdFb1sWeyi8dUEMVg=; b=bL8DiwfEo+tmHQp3gyX1nmM7DK
	AP6BwGO76XPvW8c9X7vq4kEVTK6CsuBuA49umdbL3NLthavIfCgK8htD059Ltetfz+gWK5703GiTJ
	mt1vfE8Y6ROoJdzu4wre+mMuci/41Gr6lj5LG7SOPZndokckm6MSDRpNbAOpf/vNiQy5saV/Q99Qj
	VSXfs6pRkeI+qKgpZLeW0crOK4vOcfDyDxiQkjAGRd+DIG4B37dbwxowcL1B2wi7t0oA0/RH2+tsP
	tqtExnip/BiNpvteFQX12ODWivOA8VGWuwWph3/IYxmW3ZxJdzlgwd0djJyEUlS8Gj6RYL6NFYiU4
	OKZ2uEHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlVF-0000000DB8W-0l7j;
	Wed, 16 Dec 2026 09:40:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlVC-0000000DB8B-1mBM
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:40:51 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BAmd972984
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:40:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=; b=nawngHvC/4aKxAe7
	gW7ZGwVrBLwLJwz1QzgNwyQK9iu+VbjCIYG91IF5yscqlWiyMiPp6GDp9alkLPDT
	H4tnwrv6b0WNJgE4SdHS0GIHM+7si5M6d4vbeNTDCJrrS0LRAWHFkuwWRRBizzdp
	jZe/WmBG/ptHLMICKxOWE/3m5qB5yKYMCx8UdplKT23uWzlvhd2JQXM8CPkq3qkv
	VV7ya/tCNTAtddxODl6tY1KWtFxHSWOi1wsRdqLdVc7pxs1sm5DarCMdDq3osoVj
	sULded6Ht5kjByPYPN0C859i8VSmRqMu3QO5n8SYaAZp5JKHuqo6RGTsojskiVrl
	Ch6O0g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk2m3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:40:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so2684621cf.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414049; x=1798018849; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=DFNCxbNRxtR6pycXOdQlyp1ls5gEsLox/P31kWGU9Aui9xq72p/rsLptroC4zH+ksG
         mRY178018wnMqkPcLjWaxOOOmNH5RsI/txc9yuI1XzyWHSVsWIjUblrt/TW7j+GYAeOL
         OkiN3Q8/Dk1AQQ1DQvnW72/7F/JWnmh6ZGhzdj5oUyIShEtZ0+bA0hwd8itxACNHhsYg
         zTedBaGTpgxq0AhUff+CzZ4BdeQKxP5ZEvzrtw8ACRYwO9VXhqIDObB5RvuP0QQjrvzd
         ToGDMfLkxlo9H88OAuCl6b3MRMl7Nlb+sJF69u3TfZ7stl12eOYeMQXJrdfocYM6kucI
         yliQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414049; x=1798018849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=nCY7L2/0gyBWUr99HJrlyUTdHyXHC04RsqNXysmJrraqFvq70lWF81aNvsEBfCEum9
         dSxYcfeS4Pun8Is6Gb5DoPOhYYnNCQ0N61aR/m2je3AaYVoyHFG9odU5YbAtSzBBIRRd
         LnPcZEjYTf96o+Ee1o3eXJh4E4MoXvnYoEGHkhqmeSV0vgv+GFjO5h2rFPZzbXVIG/Fu
         iljgrwhuy47TqUHPASSnHT/aJfSGHhbfxDJ7+mxyzu1Ks5zuvSn1mbpe3kcp8FTWCHb7
         D/yUnPEKUXGv/6wNA62I/aRPinrvdf/I1tV05vAuHv50RJ/XXNJ/x4POIlx1/pW/Kn1a
         t+3w==
X-Forwarded-Encrypted: i=1; AL+hErE+XeWDgI8AQPvMjYCg32lMEh+l4lVtx8KWpQ1Y/jhwj5ASvL2ttH0JgbH4etI1Vry+EIZmRUK1ztg=@lists.infradead.org
X-Gm-Message-State: AB4q+uE7C1cTVZ+HdjI1kqZWAkwqMeEEgGCRqgtRYgM1Gn03GdGOZbz7
	cEhaOHeGquBMnUjQaiTQRSgOilt+vpFQabSizUk9Ge5ZEKHVHQHjsWeTlblfjyfpoS2qMHz1tLA
	hNPJk01O/a1tlB9F1jdClDSLATMgJXRipXu6yRqFEd0Iw2XdKfoKj3MtV/fp/M+Lw/1mF
X-Gm-Gg: AZFdTZcVVe6JRfDkYXo+aOqYy3YrUeAycOrKVq7/0a9gzPVcwFv4VPZFG1P9B6/SbD1
	U5Q6WyWmypSIk9+DrtZWW5Kf565TqTUQfjsiQxxz8wQAnpT31AhyYzwtkjNG8VmcCwNLrsJ6/l3
	WirwyAWhw2QsE7c1m8QaKD+JII6rL/CjYnB3242iTnwxQcLdSyt/nEyxajcv4o4x9x+5KoKvhY1
	a/NV6Vlj33vYE3niQAftxqs/NVkOz0l0dP0/kphdQwuuR2FRCNjAHzWZGKHAZ6IZSBjcSF7fJfR
	XW5xXRvK5ejGFChxzO28M5XvIvPzGMxFVV7pV6B3y6Or9kBuai0xHO77WDLuYOMBP+JoApePE3p
	RF3AxwA4+OY4h7lvjBYkpabcJaL4zWC3AYOSeUkLgmrz3Iq4mVKKFwqQgnSC1zUozRXS1pImV81
	8rtMBLLA==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53206081cf.3.1797414048748;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53205711cf.3.1797414048297;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm61949066b.56.2026.12.16.01.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:40:47 -0800 (PST)
Message-ID: <6a18012b-2c5e-40cc-925e-8c1a4033f0b2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:40:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/18] phy: qcom-ipq806x-usb: support the MSM8974 SS
 PHY parameters
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX/C+GIGRkwEq8
 euke/Y2mzfMnov4X3jAWl+EE7IJNO69c5dwG6PCqkRCT0AOuRnPBeYYYQvDDP3j3Oy4Vde1jR5v
 MNcaN4Wlw/NamYlh1g0suDKKcohfCng=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b225ca1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WzxZcAFpmhQLZZog9dIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Q_dAJu4k8TBterIYEOhhWNtmbPpMcMak
X-Proofpoint-GUID: Q_dAJu4k8TBterIYEOhhWNtmbPpMcMak
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX1sBykHn1weZQ
 xG+OOP06of3WNnmWGGWy9SxPYKu1/zDR84k0Gyzkz8wdZ4ANj0nkNDtNOAwGwcIWvdzkGYGbE9K
 C4Wn6CO65Z/RMsu/0P8d4Cd6QKE7o6V0baYrPB+USfRYXNU7yVF683NetotZA+wYy5rfhbWn/9h
 ikx9DcelOOvmIpwg4pP+cH5od+g+5qsjroOZQzngLVABG2G0rbgNMud63env7DAQchUCtKQm0NU
 aXg5ZGN2SiId3R75fRchU+mmaQXwpJLyY5Q31pXXV1uE26tnbYs7lAFf2keun/7UbeND5vIUGEK
 BOFLRAApUgKoFXC8uEMMBsbJ3nrzk7C4FdgWvBCL8TDKCcXLaJnozG5ajVm80wRPJyQy0wc+Gf8
 KGKHR2CmEFjwkZwEJBBaL0KskHSj2AmGA7F4b0bcTLcomx9ukWoyl/dcL4fYcu0rf64VrEcq17H
 +Yvgk4+sIAedxSL7CJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014050_603101_4523F384 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> For the MSM8974 SS PHY the vendor kernel programs analog parameters
> different from those used for IPQ806x: a TX amplitude and full swing of
> 127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
> LOS_LEVEL are kept at their power-on values.
> 
> Move the SoC-specific values to the platform data and add the MSM8974
> compatible.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
