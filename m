Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F16606A331
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JSDGMPjt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OV9rQTFw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L8xwfcyRSf/zvwTo3mPUxFbXZSkQRQqK1Nwq5S7E7Vw=; b=JSDGMPjt1+IY9RJHLxSLPLfNBp
	CPHVJgHhX/mDLM4USdvidbm8+qzWW9wXogAshj3hXXR9a5GoClellwx3AlA/G1viwMSO5qPP7ny8E
	FlkYHPzx+OUVksfTpnpXgBR8aCvMVC3HhnEPKhWAh3GgNC0Zgtqii07+apHk/BiRIJnT96xUO51oB
	RYQqV6OftYU5mNBX6z5UEN9EHoLJHJplacTnh6IbcSfFMfqbQTcOKPT1lF7NjctcammVtzX07USLz
	LevWorpiFv/fXX8aSq2RVfSc/AGFOuDlgsCdhOYb+m04Cu2M4EQQEZQxji6jdwtKvMeP3PV2KpVwj
	jqdjShlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmTb-0000000DS8D-1YhI;
	Wed, 16 Dec 2026 10:43:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmTY-0000000DS7h-320L
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 10:43:14 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIxd3828053
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:43:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=; b=ZYLTssuErVi9eDqS
	1W96CYZhBLOZ1W9J7WWGYXvIgH6N8kSN5ku7vqzX65JE/MYr2NPQTMkqVPXxrOvv
	Orp7NR4nmzp8apAFxTPr3igVT55e5J4fG6I4XtyggH04sEwylcObi2WfP24KkAJg
	fhkZEyC96F4wpcw+lD+5mWb28x8xASnObLqH+wwxDQ+GoaFPsUAvFcuGP2J6uPA1
	lwUPm82Y1AINsYOOQ0zgDZPzcsIAo4GlgdBGNUB+MOYX6HYNqe9jMmOiw4YUs56S
	QyVV1IO9ACI77IwBFVloTlwV/kkb55xRGebKy4NhlDTV11oL3GA75kPucVFtfBsn
	EOHG/g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3gt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 10:43:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2454711cf.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 02:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417791; x=1798022591; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=OV9rQTFwlFW/ObxH5qt7LYQ+CmukIKsTTO6g+0puf32jFIN4BarhEH834TbhjvQfF8
         5XJcDyUkv3lBYlmGRfuQsemct6SDQljzJnCFHUaUk/PjuNrK8J+jWzpyDO5qwYQ6Tcmi
         t15AVll6cwjZFEodKpWcAVCac9TOV66R7iIInzEyntn59o6ROmD2kpT/nVksBLRgJjcZ
         AXa4cqbZSRbiK7Ev90c0qsmm5ncZ56MEB7bH0YpBXmQyOpXbdoMInZ14JMr9lDAnlk66
         oVRpo/DCtB6Anj5Fn/PEO5MJTdRCO8GREry7CnBEPFD4X7MUR8F8aO6cH/+9PoEcj+eI
         7Onw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417791; x=1798022591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=vFQqfjKLz0s1nWhFqcDnSM7/huE4BVWKhxjHtyJWQK9Du51kLFX2j8znQ92F4iKzop
         eKnH9+jkQQckE4Si9IG2smD9dmAhKJr1/hOefWkjfvuFXPxukGf0j6PiTdPaC6DZMMlL
         5Ib3viOhO4cs3kER4ISHVIwHOvnjN6MfNyFu0SoSCvl4kwZSp5x/vG7H9iFhVbVRZMXc
         bcgbTMqCPnhnpSwjLSONRkP9oEPbcujZuQcHB9vRYEUTjUiMrrZWo9QHXPJNxqI/Xc6y
         zvcL5g3xTu3HVRzGuhJNpjHjEGZcDOEN28k3++EidyGUjG/hWHueYt5pB/vH/KcrQ/Tt
         NYSQ==
X-Forwarded-Encrypted: i=1; AL+hErGYUva7NHiDce55LFPSEPpD+MPgiRFo4EEU/Rir+jDmNBBt0DBDARQ86WSVVBZp0YIQwEjI00qjmWw=@lists.infradead.org
X-Gm-Message-State: AB4q+uG9ED3qm8Y/FmIG8K9PFXpKvHnK+1g9FpFNWnQLV3Scj9UyyDWX
	ZHR03WKc8nCPdlN3abULhe8wzacS2y5k/EWd9+BO9ncv4hJ5uS98J7ZIOEYhFmRaF1hX+b7l9tp
	ef26mZLVvx4fFIMP86gtr+cxwhU5rIOHrw2KJptEO0l23fydNcA8kr/iez2RKdxfaoloc
X-Gm-Gg: AZFdTZf97Ygt62By8ymSFvc41BkqyzlpbQPbkdc2XTW0WjIlSGRX8AWj9SE3SHNSzSu
	6DdF20X8JPCQsTjlvUVgXuju6++pKZYfdnj2JOg7iVtR0QGieOD/y32REMq8i2LjSttfrgK5Odb
	d64RQQ9M+uI+Sj3K0igXu/hzUogs3xypzpD4LIKvx21TnOuhyZ+5bsQ78CSsZ4Gaf9+xN+yhPHg
	63IysejS9cUCxlU9jhIazifCDTThiYBdtNqCpUsrvY7EeuM6CvvxXu6HKGqXo42LIXBQVASM1kX
	2akeimfpGyKRRK7cAqu8IlfclWbWPQDht8eoK799iI27p3KvNrU09Ft6iDDIOdlxsJ4nXUkcxY+
	vx/+gSzg2hToDPXjgR0EtfawL47+Q2YJVmNRMXyTN72doWHdTqqSOANPPrlvCWCJg6u7gUpMYEy
	6+UTCxMg==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52156081cf.5.1797417790959;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52155641cf.5.1797417790427;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm66360166b.26.2026.12.16.02.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:43:09 -0800 (PST)
Message-ID: <a75eac9c-32f7-4b03-86a3-e508dd4c0042@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:43:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI
 PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        linux-phy@lists.infradead.org, jonathan@marek.ca, lumag@kernel.org,
        freedreno@lists.freedesktop.org, robin.clark@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
X-Proofpoint-ORIG-GUID: Vt3m7je54VjEgFAt38gVCQfn7F7hl0Lm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX1RuTd1UCkDjE
 wYoLtyxls9ElQABSrl9foCGQw8T36eCBM2RjSZ8EMCoUhkhvfMPPIgFf74V42DHlgYP5AAe88f+
 LtCiizOTpME7GgFkccCDgXwKFM2pxWqaGnVe/85S5zNcj7toPP7XXJV7R9UDt75ZtGhwmjtaU4m
 knX9zZLW13kWo4Vp9Rfw9MpAOE6JQit0LqoG1sUjg0bg2ErGm+OFLWnHIIsYAkjYbf/eka3gHo3
 NT0TV0uooTjJN2g+VjjCJFRjyqYfgRdOgTJqsRUkegActjsMOgJBRfQwI/iw1mmLTsDJqU3WpkD
 vxRbB0Z9T41pJJWA04mo0BvUqi2p32Em1YymAuWsiDK2GANGfHqutdZUs3m2JQydYYvEX1XaWxG
 jFiRdux85iLOLIIrLZwE1Lj+V2HCDaRY4p1ERhbGeABK/5cBwsj0gLJSpY7a2zWQFq2p6h0eW2L
 GG9ZXWcOnOZmRdWTBNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX3fGpR0dbgox+
 st2LSNPhHpi/Qh71bhty+Ynh81uzcPCNjD1ol/HbiU6Kv1Hg/dLsgJxVvKwklKRPfvTfVC5f/sK
 Ii0/nxID5ao5NDu8rsORsUqu/rkigZo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b226b40 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=-U8I2oWEAAAA:20 a=EUspDBNiAAAA:8 a=C08z1z3bs4AeFZs7KPIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: Vt3m7je54VjEgFAt38gVCQfn7F7hl0Lm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_024313_113717_23CEE8B7 
X-CRM114-Status: GOOD (  10.53  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:32 AM, Roman Linev wrote:
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
