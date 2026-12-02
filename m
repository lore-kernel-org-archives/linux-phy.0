Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A07606A688
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 08:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XdcwX+ih;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLNBNV/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uhZrtOFTudzLmM0lNnyYns9uA8P5EqtQ3DLNGU6B9RE=; b=XdcwX+ihhvmhzjQQESUuox1daO
	411q1FJErnjLOzPZXdAAZCC8j+uM13a0Ni4QoNqvhddHGcY7Ec+tcRHJ5emPrcrtGGz+WOgyAtMJR
	Y2DtH1gaHwSLBjz6UyjvJWj4mkJKr9IvxbUZw19nJ7mS3Kgo8P6QrIKiXt4H7Lm4pv++bkPeUFcQa
	ELKq7bFzq5aAQ94Lrvgp4JhzVjKWIbYCWo3nEDo+xRyzsRh++AVpMCEbynWrAoNnCVHkwvPpiCqQS
	S1Dai28qMXlA1GpOEW0duY0bg/bvcU4iytUgwQsnv6m78SEBWD3AxbLRStkqujxFCQ14pfCawF6sv
	IWX0GC0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfSa-0000000Ad5d-3CuX;
	Wed, 02 Dec 2026 08:13:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfSY-0000000Ad5D-1voT
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 08:13:03 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Kh854626
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 08:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=; b=b019weUvoirnqbyZ
	KArXCeykTWOLrv4XUnMG4YGY324NNqqpvCCoL8Xt4HZRI8u2eEazf3tDO0ikQnPB
	FENE2phpKVRGh7CClle/T0nqjIrEhuzoiNhcpHQWt2S5z9Rxa6zRm4ydV5Ccg6O6
	pDjouf523fRCkWyWcPtL9PR+5YzDNE1C4tOu3ZJtzMtGpRSu27TCzL4vO4vdlVEU
	6gQbDmnR4BTAbQBoNtdzJ7kADVEli6iXqa3Kbcc8kenALGMlACS7oQBKZ9bSCd1E
	OGshrmZMpEtfNiMKW43fLQYu32YoFAif945dyAqgoPuCiB1OhEnY0oGHicX19u6W
	bEsG0A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyaj5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 08:13:01 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so7495179a12.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199181; x=1796803981; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=FLNBNV/oTvx3Z7j0ISuUrq1sw3PuZ0FyBhOsmhJO/UZb3NwzzgqyTBg+bVU4NWm0Zl
         vLqJ4cfcdDc3IbtceEUMTLKXl6/UdIxrR35n3enNTAK/+z0J9MDqxG3prygod/twyxND
         ytPb/PsXT+NaAILiM4vlpcB46qKE3ho1fa0s9b1wawJ+AW9rYKR3fwwaV46QgRk4KHCz
         7mWcham7nKvwR3tkLpSRUA/GLggnAAvuh2jIqmalnyWX0CNFrWPN5WuN9dwympkf61mW
         Wed3H1mLCDYDzeqyM7pw9sWQhpJggidLTFeV87EOl/jkNaKhU/bnVixk1JC+3ARjtIF1
         Y5iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199181; x=1796803981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=R87LV+2RjDvQEftRiQt7hkjmBqzosKXYT0n5tFE1+r/0NKpY+oK02ujI6DaUEEfsFV
         VefuECbS1BupF3UHTU/u8kDQW3DKGcRtduhwSK7t2SUc2dKPpE4q/b1EAbdY/dcRR7pX
         zZTkGZUUTyakjlqIGbAm4xAwowaHG+rMLD/WLsaVaxmIm/27/GObRc5wtwJGpLdIpF0m
         hu7zf3dz8l/nMPnhPYOG37sWh9M2OBmMipiUj5cF5mTjXcUxFa+5ncn+arnTggqp9cQp
         ALbuMeSI8bRE+H3VL11SmLEzFPhrA34kHWgMhIyeFzMZrGFQB1yqIfTtiH1J9b4NFlls
         +9Pg==
X-Forwarded-Encrypted: i=1; AL+hErFWVy8YzT262E6LfLnI1qX7nZuFzlaw0s3llSzhdODvKRhCB5WIrVau+hT4WGl2sK5ZCnAxF27CcoE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8DKGjDaAQCTCqr/SPgRhOJ7HwaPkROF0EACY4pmchmr5gCILbo
	oz2TSdIVG3CW8WSViEAx2mu7nUyUBdCioN9i4SeLsAn/1fmWTZNRUgb37c3wkESXYoMD1N6MWjW
	bwpJyqn54A3p7ie16ih1IMV1x7VnE3OWKj6NrTjXgY8Sj1qn0sX72/NV4F6U+OnA21Tbn
X-Gm-Gg: AZFdTZdEyvAxDawHP+hmk+PKyIXkN56Szt83MdsxkYTBb2pYRj75HO6WTN12Moto1C6
	16LxAv72sWSDcArsa4m9u0+9nOp8fuf43jQ9Eg2s5RLXSeVOPVJPG4445XP0OquiUD0MKk/Hfho
	KsSHviAZmJ+nre4j+I5Nl0yB91XGt/5Rr06GgDodi9GEG2I6g/poXEmytzOlNYDSjRTRiYhJAOG
	/fQbR5q6v3Po1jWrajtCXVzfMaBG7mXBPsbQqGupFmOaHfOob3aDOARfwToxXyew1wT6QoUhxts
	NY6HhVUgr8WZvTeWuHkaZhp1BmRhE1/6xJIK846Kh8zSJNzVrUB6uoUhSzGc8J5czugyOw7WUEN
	MX0AAF2FzX+TPB8RqRnOqgFPVTxnMn+U+tP5wvEyaG6fMhQTlYPqi/99WZwM+YDJi56+mPAJvt2
	0i
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151382637.25.1796199180988;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151368637.25.1796199180584;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm21135607b3a.14.2026.12.02.00.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Message-ID: <e9b28e74-660f-418a-a71c-0841cc096646@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:42:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
 <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fd30d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=uMP0J9TOaaoaFXW3yGkA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXx6BZvKY69iZ2
 33fv0agkCka8ftlYrzqw67EKHFIk1eNYC67EbvwMDTr16gYhJ8AwT691E0raRPLH33QkD0rAsTe
 SJ4fDsM+9/qbBJmQgSJOf23KOb5Leh8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX1mSUuKdQYo9s
 kbNlCqkiCQ3gRAV0lWQqigrPxfeHdkKbHkHViBpnR/D7EeEbkLxFh3srAVtYzyRzsm9t3pIKwj7
 XpmhLXm103BXBXONuJV/B0wNR5gCeKB1f8L7OL5ss6tbnePf2wAzNa5bv+EMaaM2v8gkxBoQCcX
 G8iJaYynvq/NTOQkpXbAHSzDOvMT8n7d1kD8THuN/NDmtRbkz5HWTUOFIpxdp6rE1RDdG7KaF5N
 oc5CW6qfqFrezmbMvqu1biAUxiUzRuyQiORVRmhAs4jFEXt8GtyFaD36G9kmUdH+lH+hr9En0qc
 IwcYXRxoHQrL1suv4RtBJywhSvgpsKX1jlVXR8KzHBYA9OqajotUjeMHFWt/LonoDEQTjzAD1qf
 d58shqbrrJYP701RTfnVitmyt60iYDnJDIMmgM6MzBa8hcSURqxaFylq5pvkuYrRxJIY6MwB4eK
 uEEsdVJzq7aE7lshQLg==
X-Proofpoint-ORIG-GUID: xAYYuihLdRWIf-tdtN_csgNuP-mt9cPu
X-Proofpoint-GUID: xAYYuihLdRWIf-tdtN_csgNuP-mt9cPu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_001302_511743_67358558 
X-CRM114-Status: UNSURE (   9.37  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02-12-2026 10:25, Bryan O'Donoghue wrote:
>> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
>> table: a CSIPHY with only a single, unscaled power-domain has no
>> performance state to vote on, so running its "core" clock through
>> the OPP framework buys nothing over a plain clk_set_rate(). Add a
>> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
>> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
>> the OPP/performance-state handling in
>> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
>> clk_round_rate()/clk_set_rate() on the timer clock only.
> 
> There should definitely be a CX and MX rail for this hardware.

I checked: Lemans has both MXC and MMCX rails.
-- 
Regards,
Nihal Kumar Gupta


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
