Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62377606A334
	for <linux-phy@archiver.kernel.org>; Sun,  6 Dec 2026 10:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uxQlCVdp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEvdsb3N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pm4d+QdSaD7DPHRZIm0SYAOcdMzSTRZ57NNNMnK/e9s=; b=uxQlCVdpXm4wElj3ca82wTUwEK
	q20rdSKjBCZvSgK5+L/kAfqdQOHoY8ttyheydAeoOYeMSA/99GT7ea8F4q/e61nQ56MaS8rTnXVa5
	9pa7OU2IEdHD4msjiD9/BvoSBmle+HfoXSqw1L46bF/0Vfb2CL5w9t85Z7hvlU0H9Z2Ndwqe5Dtur
	IUh/GOX9D9g49QzV8EJozYNbVfXs+X2TDCoPGc4cEU5jGMQGk5qJ1mAF9qW87jGaYJHn9rf2PDz8P
	NcpDwxTiupLFUKUHn/fgNFvh1iKMZsesGQUf0AY+Y8/FlMFkILAPTA2jSL4W138expCO62azmF+zU
	Hb5IYN1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9C9-00000003T7e-0SU9;
	Sun, 06 Dec 2026 10:10:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa9C6-00000003T7D-1oJ4
	for linux-phy@lists.infradead.org;
	Sun, 06 Dec 2026 10:10:11 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66afbM2202248
	for <linux-phy@lists.infradead.org>; Sun, 6 Dec 2026 10:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SJUWLfklI85YtJVx7BFKtEfc
	zSYqsQq+hn8cMYohO+Q=; b=oR8cVUcdSBSfmUdIj6q8spGl6B8r0MbF+z7mo8kx
	PszekVic+x4b7T94HkYz5/lmgAn4lZLKRSxo3SSnfs2lDUXae2ricxwwYv9sasIe
	bZpnmE8+wyPAiSR9+F7qNsnKEfUKUmocETsEtmItlIh6mgVGgaWF74/nTXsHoQdg
	Ko7CH29xDCrWF2l7YlXE9wouzjCVwIhN8ZADbH4Yr4b1C7/1QvCUeXwGHncjbhNs
	6juvdMgbgW2JlrcK4KJ3RbI0ELZ+w0z11bDCBpeaNXqqG8nAjrFRO9Xn71xq5V9e
	FhnTjMMQQGDTtHqnj+AKLXGIe+mOKGvaURYOb5safxnbhg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk88b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 10:10:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so552910785a.2
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551808; x=1797156608; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=UEvdsb3NkqiXbUcXESAISdspgySmaf3GV0shxYTRwQVEXQ38F40bv2QXrVkvapktiN
         g6Qc5HWgkO7j0LvUEOHy4GjfdJSrJCJU4fbemS77by4ARGvwaCYa4J8PEvCVDpDkaKOx
         kE3oKUYPH8JCTsyZvzLcxGhkItasSq1Ort3HJyoAeRF1nd5ZouKTZntFcursyMntzEzZ
         16ot3Q0NlhScPDIK9TLpK3fuNjje+EzCyiPWUnUDbvnhPCioz1h522idyT9UiQHPXNd/
         f/1nBCyivytK713BOs6M4C5UCMw+5KCywrhWzS4ZvuFIui5yrGsNWg/wF88dp1xFdWdB
         gRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551808; x=1797156608;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=FV3uAqjaY7OfzFAjIhtJgDzVJbmjP6vJCJA5Wo45SvN185z+yfAIB5Fs0T4XOu2l4S
         5db2QtCfoI1cCNJhZ4fMq/ohw/VKfQWG6QPb3Oahf3ncSlgJJEPEqf7TZ1DgMUbxiqYz
         /uWZuT5i7LZ2JgJoNwMEe33ktga5uyfalYUsimG1kRqPzaHnl5CuXU21nVLoQWMrntkA
         sdiI8ZetuBVUbWFTC9Zk/4s/lkLvOsX5BL74BIGelVQ/giypDuOA42iXTYG9kBaBP4as
         w1pu9pecUXSKbbpFum1fdddkPAEv0xvAP/7TCVpskwPGS4yYXV3BMEB3uqMVwUu3tN+H
         GD9w==
X-Forwarded-Encrypted: i=1; AL+hErHncALbnhZBkREHCDnRoFKZP478llFbCoobSavu8su7jFqmydW+Nijd1BrqwUTqIR4LPunr0KiOwEs=@lists.infradead.org
X-Gm-Message-State: APuU4Z+yyDJUkuO0KhH1g1zBBDMOCgoy8p0TO9VAw89srOHFTuYWR/5j
	unszF1OYInDFCf+0+yEAXfS4Ajg41yg9jNS8jbhvICz5qKYGkxKoVMUr4C9oqHCRTcGYD+k9r+M
	97KwwXKHT1fvhI3ekEs/AyB1xJOVhvuHuAcPLquKyOIx0pLO9WAUMe7u5W9qOhS0LHByF
X-Gm-Gg: AZFdTZep9N1sHma6nj1GRfnyagc8wVzqPQUNwqofZBQ67JFBIVYcvhGGpua/AK4SC8Z
	51BfBHI43zfIahkPFwe0kJmnq1Zo4JeSEdgRJodYkZTWxc2pXX2jtZ+NaptyyNHVR9lk9wTUxSe
	DZFmDfdrxK77dtJU46vUH60a+ffsQMD0fxFxEGpFC9orUtI+f4JEmF9DGjFAuj06h9YpMctg8ck
	Ovi8qSwJawf8txL2DPhd6b4Wo6Y+NmFm1khz48wyktBJhXEarUQvSdwITYRa8T6tVK6l/kr9YU1
	yMmBOFM3vbIfSCOp5WC4Pk55p7sr8DJ1eDOcTOIlP7nCIcrptnbpTckWbaU6hXX5lAOQ245ydRe
	mFgqPEuX69MmjTzSYQVb7ZthDHmiN+vAg9Ip5TgvcHnqsfF60AdQNk8NxI/e2C87UF1k14CXJjg
	EgKbPNficaiNlPFLmqGzZxthMHPWBy8VXaaj+BIr44vRnTv4f1GwNnQmNeYje5
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162931685a.63.1796551808399;
        Sun, 06 Dec 2026 02:10:08 -0800 (PST)
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162927885a.63.1796551807955;
        Sun, 06 Dec 2026 02:10:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8a255sm2196741e87.57.2026.12.06.02.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:05 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Message-ID: <nyo6dzsnbvllghaggdtvircfm4s4sf2c6m7mdflcacpkmluu3q@pj2u4ljm2kvs>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6VGPlfz1sRTV
 UWkOOgyS3q8THBGm8lN4M6Ty93Q6/vIk60c/CmoK3DdDOrzTbyIvP9LA6Bi2/5/bGKgwLd+k0oQ
 Ma/9tLRZkd3NmIFa8R2bmXq1fwl498E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX7t5E8/6/8AHv
 8/C/U0SLv7dWYdbTa3r/ai5UkGBYS+V4BaaSwUZVHv0WCl5avjDgMQ0E7wVBGaq8WDBIs1RJ6jt
 n73FwmZucUygNkc+ESQB5zoi879rtGDLf6q+GDFJf/rX5TTc/rf2ul7uw0+ElcRh4pDVh0gDL9f
 H579L+XOd8XzoL/Xpuq4AeZfVso8NYCNFBnPj0qmiCbLZN94TaqfLtNx/4BYKwbFp+B69O1bph/
 8Xlu2NYG7hqoMVJnbfwlf3Hf+njNFZYT+7lh47CvaMRU5mWBtcy7SLCogSDD/3/AcMZ1ne5snGF
 nD8//iVwxskExONzgwYfgglGiIW43iGAWiAVN1EhYADwOtxKFFQwdCRZe59ZCRuLaYIFerI4KNA
 829x8P6Zxen6moble8gLHZ8MtLBA/Q1WCKRloj8Z9JHLo/4Ao2cf20JFrxW4+Yy3plb/9l4a6xA
 LOnQCLDoSDfXcwmLwBw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153481 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cOZtzArcTNplVGBWLFYA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0Mu1tFGVnPjgsoxIFOIoVyVd5a_b39Cn
X-Proofpoint-GUID: 0Mu1tFGVnPjgsoxIFOIoVyVd5a_b39Cn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_021010_513135_DE536215 
X-CRM114-Status: GOOD (  13.15  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:06:16PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 547 insertions(+)
> 

please respond to Sashiko comments.

-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
