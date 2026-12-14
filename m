Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA814606A330
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 13:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bjmg9SPs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YwyacpvC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeWgNnhG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1h6epcLH9t5Xb3sl48L+NMyYr/HfP0/053FyDlxJ/CM=; b=Bjmg9SPsOi8ZZOew/OQhUiJfNI
	f+3RZqtzjaO2cXmtokigMzfhGWAB7kP738HqmIVHwgqMVw9NG/6m5cNuH9ekJTk/6hCcfEiLLkHbe
	a/Qlz089fJ7PAFO5qq9lnQijff6suAfrKIVvYeyhLLMkxR18kvhIxVIJCBxtJvaSZpPGSSMZoJ7Wy
	KX1/5+9DB1/7vq6vbB9pcMMZd5MmAQh6ThUp6oUgY3IT/mC/93y1qkktszrXDLP0/bqf8NKvAyiCj
	PrdHpmtDYpapJO/c12jaDwV69ggYq2/cVcCivUmGGzoPgvbaeE0/2lKNmE8iOIoXTa8L+2ewOdEhc
	4P0Is+Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5fL-00000007ZhV-21CI;
	Mon, 14 Dec 2026 13:00:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5fI-00000007ZgJ-1b3Y
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 13:00:29 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK9j3927269
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=; b=YwyacpvC140m9GNC
	Y4FTpgonJG6GapVOr8KTdxQ7YGln0hzNNimdacHaRAX/unuIY6var0vn1v2Bs7mf
	ChpFhjcyr3MAMLAtx6fJ4Si+B2jiQOTXuIUfk2wmXRztgB208ysVkdkWwetJRWtq
	oV++2cF1UYszH6/+PsgK1HDGnHjULgY3nn1wCOXum8WqdFud9cRC9IPqBfdgex8Z
	SI9g3UfVOM3f9uFbjXwjq97dm79/v4hXCaAHAmDDzKRCHJlbgp+8WAfkSSZYnI8g
	xeBnI740dHEfT0iX38YAc6rniNI1T3ZjzPFN5YeLr0+7A8MxhooxRF8fAv89hvjm
	cvNzHQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgjb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:00:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so8282061cf.2
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253227; x=1797858027; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=;
        b=TeWgNnhGKFnkScFsx5odoUrU3LBngBEA3nPvhUZPvbAMd1Qx9hyB8bxPH5WGRzgrM2
         qFjL3Pi8AV9l0r8wevxbcbiBmhAA108fp0WN+TEUHSoFdrs8Kn9uCfl9U0vL259AzynL
         TrLnT1M3jYTQfeY+Mn3lWgdeeJQi5lWabeAGU3NOgtDvLwbHvH9ItOB/rnwx3VFikF1I
         ywhG90pTF7h1YPw2Yvh+s07FNuvcbKmc2LjfJOQPTXoX9bJUE2Q9YMU4VYNw37D7KkHN
         wZYy+bGuk9PeVL7yg0GFIDP1gtzb2wqpF3y2LcWAw9W4xJ5aXheGntT1hzg2Jc7iKayF
         XeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253227; x=1797858027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=;
        b=OFXYt5xXmDN4UPhaTE4UoKT0QpFSPKk0SGjpVB3mPv5R84R0QOpUV0S6kbnsYX4Pq1
         n/86JMiAdWc4fCa14NneWO3Ngy3NHCQfvJ0bXlW7ARm/WAUJweRvdoACp3hAuPywi85t
         9ALPwyRQTh7HIm2IIZ+/P/yMBWZmi2d3FgXammm5O/2d1AgnwSieXZddAUdsiiKyPqT5
         NRUdtHZ39VjuWDppukV78HIV9h+LSqlKI67Aqj9XCjTGZt3hrskpmQ/tFhzPFjnNFhLl
         qUR1o2NwTE+RtVM8o4l8ccepsbPY386JsR1W5cH5v1QpOH4/1TWV7OMrK4qjTVz7bnSu
         AldA==
X-Forwarded-Encrypted: i=1; AL+hErGVEMatEwL5Ky9pDaq3rQN2qGwDDxSfk2QAC5sMGjx5/4owlFq4OTKP52JIX4iahnnf3PCmweudk2o=@lists.infradead.org
X-Gm-Message-State: APuU4Z9c3d1nhh/1XL+EEdU0zXNBD/XK6g5KVAnN1yrf2avagvaLUhpR
	F3gkzMrI2aiZqL8OkI2YGYKGGSXx6NF1URLOiVomVij8yEfRTVRmMN5W83434FlB+rPfKnu7PBY
	Mt6YaMVCC4m2avXBCMZXRRbF4r32fWQdeZo2+QPr3WT/1qvVhm1gxC7KVnBJdQxfeFXX8
X-Gm-Gg: AZFdTZeWB7Rz7CT3W0zUSfnFReleOwqvbQXjWe1fJykFe7K7iKutq+33S0RMBChaAXr
	bFskJnN94p1AQSxQl8zDbmZxC44up9iouYsCTw2sg1BwmT5gnKnkJAbZnKzWRLGB3718J5Rrd/T
	Otk+Dd+NUR83zw+igMCizPpJiZ3/p5+O7h5v0Q+j1ruFJHnlqjvxpxJoCjbRsdiBh+PG3JSXneU
	h0kuI9x/Yk1e35IJfUtHCpl2yhQacfa2dMeVPNP4GdASf0Mfob5OScpiNxpS42Pq+9UZ2i3vAxX
	XK8mdUOSbCo+tLi0Junu/h6OukD91yHfE83Ev5G8aA7KHv/whyQM37gNU+21rE7GtZyXYvYM+7m
	eukd7PgavfDe5xih5jU9yxEHr+n/bHMWOMeiLAorrSaG2eeNGkMRkGGKg
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr149705291cf.5.1797253226420;
        Mon, 14 Dec 2026 05:00:26 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr149704521cf.5.1797253225814;
        Mon, 14 Dec 2026 05:00:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a54e2sm12347911fa.22.2026.12.14.05.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:00:24 -0800 (PST)
Message-ID: <cda244ac-26fe-442a-a8f6-be82dc7b90c4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:00:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: qcom: edp: Fix v8 PLL and SSC configuration for RBR,
 HBR and HBR2
To: vjmoralesmora@protonmail.com, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261125-glymur-edp-pll-v1-1-068a4d95a12f@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-edp-pll-v1-1-068a4d95a12f@protonmail.com>
X-Proofpoint-GUID: okvn4BUjY0KT2mCA1zouIuAGtUJA2GLi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2FVrda0AMRy8
 3NNKA8BNzmru5z/csn8HAtgJg7AAyNIQcjuGaq9FBEN9oLBMFXALA4iAMs5PGGI29fiMgOBkEGo
 Cfs77mazM356ZnOgTSsc2PzWlZfXW/4SdRtsBJzBaF5m/T2IK/zHexoVF9+yCpZkbLFgx70iROz
 lWSt2hZzIpgCRtGvBI2ad9YAl6+oLxgMFWwpeBGB+02dWrcG37bZ6KPkW2ra8fzsX+iggV0luoj
 ddkY5yrvlf64pNBJ4CWIK8h7ekCd6cAr+dsaKr8KSWPPJmH4vul6KipOEAh5hqjetMd3edzUf5a
 N2C6ONdrNtGqAlzJCLcK2Qz2ZHHCJg5OLpfSMjvEphcepZ6flFWWA9DU8FCB+cD6pkOlxMMsTWr
 vqsVihC7650tjNCLa26ZPYbeJIktoctBYmHaIrHUWWq43CIpxHBnP6Q5lCnw2iGnPJZIN23RFs1
 uKvgFvL6EqclzjH/j5A==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe86b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sfOm8-O8AAAA:8 a=c_5r6PodldQhRmCnKPEA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=TvTJqdcANYtsRzA46cdi:22
X-Proofpoint-ORIG-GUID: okvn4BUjY0KT2mCA1zouIuAGtUJA2GLi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXz0Nu9mXcIRxj
 0yQmd0A66nsWC9JDsVd299AqPM9XWl59Vv/VDiW2MjmsBUMU/ZbXjc5k5aOb4mvItlIBJyjdYI9
 nPn6FpvZdAxiDA+wW990+svHaveV4No=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050028_442165_18CA74DF 
X-CRM114-Status: GOOD (  15.96  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 8:50 PM, Victor Mora via B4 Relay wrote:
> From: Victor Mora <vjmoralesmora@protonmail.com>
> 
> On Glymur, the eDP PHY PLL does not lock at RBR, HBR and HBR2, leaving
> the panel black. qcom_edp_com_configure_pll_v8() uses values for those
> rates that do not match the v8 DP PLL programming sequence, VCO_TUNE1/2
> are fixed to the HBR3 values, and the same SSC step size is used for
> every rate.
> 
> Use the per-rate values from the v8 DP PHY tables posted for the QMP
> combo PHY [1], which use the same QSERDES COM register layout, and
> program VCO_TUNE1/2 and BIN_VCOCAL_HSCLK_SEL_1 per rate.
> 
> Tested on a Lenovo IdeaPad Slim 5 13Q8Y11 (Snapdragon X2 Plus,
> X2P-42-100) with a CSW MND307QS3-1 1920x1200 eDP panel, using a local
> devicetree based on kalambo-crd.dts. Without this patch the panel
> stays black. With it, and with the PHY status read from 0x114 instead
> of 0x0e0 (needed separately on this machine, see the Nord series [2]),
> link training succeeds at HBR (2.7 Gbps), 2 lanes. RBR, HBR2 and HBR3
> were not tested on hardware (the panel supports up to HBR).
> 
> Link: https://lore.kernel.org/r/20260828-glymur-phy-v3-v3-3-8e73ce7c4636@oss.qualcomm.com # [1]
> Link: https://lore.kernel.org/r/20261116-nord-drv-dt-v3-9-e3d3bf0e2c49@oss.qualcomm.com # [2]
> Fixes: add66a6673bc ("phy: qcom: edp: Add Glymur platform support")
> Assisted-by: LLM
> Signed-off-by: Victor Mora <vjmoralesmora@protonmail.com>
> ---

Can you please test

https://lore.kernel.org/all/20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com/

?

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
