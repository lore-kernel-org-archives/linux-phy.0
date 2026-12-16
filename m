Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8293E606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZU+GSpt8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcjAYNIe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jg5rLbWz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g1AZ94/mptLEg5RpGxgGU/7kkBBMXFqWXb8zQLmW/UY=; b=ZU+GSpt8nwWdaT3kXlAvTFJuua
	LFjpfXeuYTAeg92R/HkBXpcvKEMmHNZCEYIYI0M5va+ziH1CnLPTnGk9TJrqRSMRIHUIGrtwecJc8
	yEbUR/4wd6J1zI2DVf49ZNa9e3UbqkRYSWSwOxKTwPxG/YEz58+h1KI86vQ7bqFGTTQIPPLJiBRvn
	m/idBjhOh7qdHVYa9dfRVLQN1R1tQF7b48CCdrkIkMA2Iu3we2k4DDfnf2Zg8mEPtX9QzO9ftKYmy
	UNeIA6JHI5O0l1XUXzPeaKWEgoOaMShf8BZIaS3dWY06F386lTuFVAZHiJZhGu06cyyzIkfkDYJwT
	TInsO2QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlN2-0000000D9cL-1BGn;
	Wed, 16 Dec 2026 09:32:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlN0-0000000D9bg-1FX0
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 09:32:23 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7fs3437119
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:32:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=; b=IcjAYNIeaK+tt4Vf
	1giZuOaVcMloikH0YgAFQBrQQ6D9MniNMV3sWgjcYUaGaZ6pbrg8/i+ioSZnZIRe
	8xdB1QiKqg6v2EGZZj20n1b7AoMwXN36drv7KrHbf08ZuII2wcWNAEXCx7UiEcGy
	nXA41a/o87iARnEJr2f77aqeg5B/YaJSyaE9AluNLDQAT9TafJRtndj5+DOMfQRB
	3+TArmwX2wHpleZjG0I2fkX/EL69AZBGB3aRSHh93yi6W74KQDmVOf5fzy1CId+9
	IdyXudiY7CJiNbX+7IBUlpOHlt/PgtvVxnjr0Tx133d88LA/Qqrk7NKZCyTHZAmR
	cQTHtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1w04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 09:32:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94ca150e6f0so31783985a.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413539; x=1798018339; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=jg5rLbWzDqZwktJae5QFMGjOaWKSXjpF8iNPYUHNVNFoA9MzYHq2cc5B6mw8rSodKE
         eSJ49so1LescUF+o0jLb9yEhrmxdo1K2/ueQ3FIaXqpH1/0S2HSD6RUX12pa0HXqbS2T
         qDtlsUh1w/tAOZsCYKVDAMY1u+31RFBxpjb91GY+s94TPRzPd5GLHMASvHSMzfOqqpGP
         9kgSrmpwrszsWR46gDqyZ+Y0TiCYnidtBUqw5qG15lc8oxMpsg4IX/36Q327rW9eg75Y
         z8RUHsBvpYrZF48GaO+ZxGa4+9iWa6+aEYOIKkByFsvdJUy4Mi8uC1NecHLHHCsjYY0O
         0UAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413539; x=1798018339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=qRj2MmIWY48ZzkK9+Ev4cQMLs5F3uaqcjlhOoEJcc5Te5d2rC3xjCkUOgq8WaYT4Yj
         BUxXSeuFDeL5LVFS9H8TbcEi5RGENAL8Vf2imt9PrXuN3qqBv3qN0FajNRIL/SzLTcXE
         Yg42/BiHpZCc5258ORM4Q3ciW52QtkdMNCjQp8NmFCbOlXyEMEC9nmiKS7+xa/LwthEl
         6wBBPlDBhQ531EqgEpIzR/ewqzqmkHjlnJcE6L7p4agleY0aDosZXyCqXSrNUfWZYXy8
         +jYx+5lTqGvNmKsYXpeuD/dOohfDC8iVJbVQw9uZhktYFSGQU4Qp0lDILcO8Cr2QpgjH
         i0/Q==
X-Forwarded-Encrypted: i=1; AL+hErHZZNxidmmAvhsOdstHv0xT1XZcBK1ASLrPC1uvZfbwAnzr5lxU26/VrQDogpPbjYpozV+jmKCZ7/E=@lists.infradead.org
X-Gm-Message-State: AB4q+uFSWxgOgkhCq566oiO4xUWu1FTUIVzmyc3aGfBFtp4yzfkOhh4w
	7J6Yn6V3fro7VVdg5vNZVYWyx7qFr1Wne8ibpH8D2QwCNKLOFND5oH5F7Ts+5W947Rl2ZO7s7MH
	pxRPwOQEZQ8XtTtRTs2v9/L0dc+H1WvSsSdHzMoWQKNefnwKQZOvJ0q9Ngi3SMQ8VAUfG
X-Gm-Gg: AZFdTZdhtZfSw0dnQ3pUoOw87nEckwctCgowBUKSHXCSJ9XJXmKocHXz2oKa1O6c9mk
	Vd7TG2frw1KTlbOZ8qihWE1bIYy91y8LNc23bzr/WGBxG2BuWT/Escsdw7dZXgUc34FcYR+tJyd
	fLP6rbY5B8vaOT7eMS7WV2lWx0D/8orAy0R7hkcXJOIdOiPTBT1/kue4HOPlIH0PrfoYB4MZAYL
	189VaMxwCH66BdFT8WJmQImEGwzesOdXwZIkywF+AG89tk3pikyHPfO7Un+OGlQgPSf/9CBOhH1
	Hn/DYLj1IGn4z/EoyiLPNuL+ppTT6EL/C4wieSJNSlk+cK7a6hBmveN6PDxkvf/NFb3NKa2PLOi
	x1X4qmRB7Y1rX6fe7l0RsLOcql6aJd4yzQCF+8Xi02vKDIh0PamSGU3HPCrq/FH65fOEynI+YDv
	Q9mlaCqA==
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13191185a.3.1797413538753;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13186685a.3.1797413538304;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm898614a12.10.2026.12.16.01.32.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <d19f0e7b-90b9-49af-a0e7-cca82fdaf454@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:32:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
 <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
X-Proofpoint-GUID: s5UuXxFEw2xw3odspwoS_j8xZ3M4sjOT
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b225aa3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: s5UuXxFEw2xw3odspwoS_j8xZ3M4sjOT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX/tmN1xU1ZMJ4
 B/jPtejjg2fHBlWiSDFVX0iNdXvvU3ChTbYEttSIaXV5FtfZRM+NGfp0sq3snpbP2FO9FF2AXAM
 mTKJnBxfVYHuvV17HoS/sToORpJm118=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX7IxT9Un/IZsL
 YagQf7eGUDoAVV0rZiM1DIsBkGDhI55AHueVPdkP1TTt4chlZ0LvKNWUZFSpl4LARUOIe6gnN27
 GCCg2Y+1CMNN2O22qKcyzpUSJ8brtGyFlpVsMURhTplNrFeg7wLhbiRLwazlXZ2967jDZG+0mXv
 qLPx8rUiQbCH3dYRSaRWeM1bHz1AQBp4IjV1UFed7tWSE4XlUo4mggGKd3yxFFFyoxc8IyMQ/5n
 lHl4HpBixlzYDqoSUmnCV6CQTeYJ/Fk6w9vnQUBEY2L2No1vfYMn+WVcsvmlEgyFQP2B1aLxOvA
 ntU4eOXrOKKvgjuBkjk6auEPiSh56SlHOcAF4Lnuw4C+rXEk5yEBz1pj/IKkyRA9oApkGwVasQC
 LhWTyHOgl5SMah1rbCg6npRoDkiCgrEMuqhDoHtqvOKLDfwGmDJndRDwjBubkARPzdg4KBDa93O
 BnDgck/sP63ig2S0AjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013222_342537_DCC8AFFC 
X-CRM114-Status: GOOD (  12.91  )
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
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
