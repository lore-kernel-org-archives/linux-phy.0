Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D7B606C86A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 07:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jblaoSKT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=AlVVceu8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzbIreFP;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXJeHks1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CMtWf5esjjDwIndFevpD4zlF8ry1F+BteZmTdsZ2l6c=; b=jblaoSKTzmi7XNWEqfxRYlI4Nl
	QpAwwhvyyUayhz0I40dkUIKF74EvU1DOksRDNsWopTu5dBBAhsMANmGz2f1HNOLlVcsoR3y/S0pyb
	EkIiojOSm88okpAWbCVyRDLMMIyTLqYhcFkJN+bdvjOSAYOQq4AVGA6y9GoAPWjNU4P17Js1I03Rg
	QSyH1ppcrMiA4faXGp3n50bo/9yo5i+sRtM4Ej7V43H4RyF6U7b1n4pacqHULP/puF5DHQVCNbp41
	WJcijCt3MBa/azKbtuNgE60sijXe9aWfww0vE9yGu8/RxktcAmR+nGQTRZ6m83AQ1+poV5cE2AA7s
	BidVFqEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDX-00000007OYw-2jdX;
	Mon, 21 Dec 2026 07:53:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDU-00000007OYL-2Tnv
	for linux-phy@bombadil.infradead.org;
	Mon, 21 Dec 2026 07:53:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=; b=AlVVceu8pxv35qNTjoihnuSEIM
	njUFoVlSEQPzvA4KungqNOdDVFEgP7aF8W1RZKVOF2sQwBNWbaPUedrb3GybsLqxFX9LPihXss5ot
	MQrdCEMB85siZzdOBY6eh6gEauN3SVNLoYTJ7VdfiQ5sS3iwFHMc8Fv0fGSek3T25eHGJOfPi3WoG
	wGgw1mTdfQEpmK+ntC66y5JJhqrqZbfoxfKr7928DL0q8E5GSHU6lmtYOScf+po+U49ebmseT9bYY
	taiplspPpGEF1a000T/hOuVKf5RWSw6N3n/J7sokbfWyNk94GPDeiV/3CrlzvVZR8T++PG4XyFQnF
	VxDMJZTg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDR-0000000AG6U-1gxw
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 07:53:55 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pC4L2421085
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=; b=UzbIreFPWOndGHCM
	z67SWTxSuiSsRW9ccnZy5RPET6b4Pe4gXLkyauxW1Nu3oZDFXdRuAzkNyfk2Gk1G
	ffyUzQ0t4in0bIEV6eDGDiQjrboU7QYMuCVynRc4oQ6BWqB4oBB6zUTzeNZJQApP
	4z1K/FpBKsI4FX3Ak4Yw2e+OnGiC0qixwcxaQ6e0Ee2fcHo6f61eWX82Bn6PFM8s
	M25DN98Q7VNYODtVVJhPQ/YTjr27rM1uDWH7nZQsxlmHvVn59BjM626GxouirB6I
	7biWR50zK8PMu4RH7gb7dw6H4OIiISCpPCXIfIy46jw4t1UmcfTN+zwX2dJu1K4E
	1hApFQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr7d2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:51 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so3075566a91.1
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 23:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839631; x=1798444431; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=;
        b=LXJeHks1J5YRVm4uYsV1re+YlnmkqYwY2SRIFEBgdMxAB859DG9AcdDctE18WyTjR+
         lTzjDlGnYJQDZClmlfp4TZfwdAIBVLcYIbC4A0Vua86TR8t9Mz4HVRq/ywBUwqEsq5CM
         11b3mgOiNu7TTE8lrQcDIRPj6KzAwYGlhm6OtNoDlo4WMrg/4JKF+qVpZpbiR4zZioKB
         rlUYnPrd087ynfTlfw5vQkBvHGHuulPipNUreiDmLj8x9vcb1eTnjw9o+NQw7zvgJEw8
         L/6J8RsC8eDavf6EDlULcGW7DDBoCUSICi4cynvU7TXYVW/EfJWqNUO1LAECkeNjzMb4
         I8/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839631; x=1798444431;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWfzSYLJc8006hm8bHgOPh1z3Gd1C9u54XLWBQ5h3Lo=;
        b=E5fyzMy5/EJ4NpQQycy5r6i6jokwk4bC13aYfHxHz9PUz6cnF58yRjL9ZKHMHfthgu
         qtZeP573iAPQh63UeGE/rO7tdx6NZvhxgFv8x6OGSPbURIwKJveO+DGbFy+FkEmuU0WR
         r2FMbvDqRAF6F32UnYy+dQcukmazSuBX7ZUcQ45D9IUOnfH9jAjIIuPG+aorLylKr5zp
         vHVatuofebTUXXyldscRMyaWXZ9HLFrP1Sw6YZqgzOJ+khNkTVcnSZKVALK0jgyc/hgR
         2OChL43txoUzunFgjM70QNrliU738D7RBuGBZ0Q/uFqZq33pvWkER+jkITAI0G+mXckP
         Dtxg==
X-Forwarded-Encrypted: i=1; AL+hErE0EnNQVxN6bUXRkJ31XadAWnUruR8cLC4QN8H5LdfDa0A2MwT0XT5M8y+vk98PqtI2gTliBVttMto=@lists.infradead.org
X-Gm-Message-State: AB4q+uGmbGR1rXFeGllVapWXeVCCiHxoF++8f8SStARTQjfdZo1jivtU
	jcRwf+YfZRHlEgkQ96xsQhimvGAw135LCE6ojedwjYPHFnbkpKc7kZhD9U9HFw8K11IESA+30MD
	hBzB9dAE0bcuOcAVPF7qnlX0trbBoI7RKlZX3DM7rTuqZDnoKbfRYcHFqJ1J+xSJeccon
X-Gm-Gg: AZFdTZcAxaRvy7F6PWhzrH6FRq+aWnUDltENDthZwmjahw/Tl4etRxy1x8xTOhuftSU
	bdHE4Jf1OU4CT92WajNidT9X/SLC6ozYaQVe+XLpyW4uZk5VLJMGp4p0Q6GBuhnJ6tPB98MxaiI
	t14zD1sRkV5Wcd/O7y1FJhx2XUzZ9H9d7UxpZuLx+27UygZoj22cmGIK/7rRzhbtLRSBA3PCMeB
	y/gL33mJM11c7l6u3qOxjvNjDK7tU/0l+ao1qrTm1BDFDdBflpkXtphQGfXtfNYK2VUezb/DaYt
	N3hbiAtXsnf+EmInpyIZ54F6Am5+jWrJxTERxViwwDjCS0UxTWVOLpWcn32VtwXYgBqzDt50Vv5
	D9AI7RlZj1KQrPJOsAKMzH4YFUUpxraVQioecZszi6elPTSe0n7vGqSguT2Ldrd/PDlscLHR/h5
	6JTXcIrYKEA0dqNwV6
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr1417951a91.64.1797839630759;
        Sun, 20 Dec 2026 23:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:2d90:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bb8a5af8ccmr1417928a91.64.1797839630220;
        Sun, 20 Dec 2026 23:53:50 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:49 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:15 +0800
Subject: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=10815;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=q2LCjOmBoBfVmGAFSJqcsFCWFRsqTrrTPQsHqnmZQdc=;
 b=CNkmOPXINHpil4yZLCfruGw3/Z0iLly45feuBT9JyiQpY4Tbw1Qjs1J3bHRTQeQ8xdIo7V6j0
 05aXvIzB7PSC2LY5j7J3KED8vrzuAQJ3doOtWtm/mcXubJ1yKJogUwj
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: M6lk3rQb78fOE8eo4U7_zPr5iov0WcH5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX75s1Hx+96FOQ
 TkAvuUEG7yTsm3eHK7cJiKbqDRmrtV8RUzv/J+zrOzgbhUt7Hzt/jLpZPkkEdEONW1r8gJjyTp0
 IpUki2kSO+Ils6p+xLwtxfA9R7tzA30=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28db0f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=1U2UZAi2kaSxY6wGtI0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: M6lk3rQb78fOE8eo4U7_zPr5iov0WcH5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX8Awh5vIgAILC
 EaET6JVblPdPgCqO4mWHL80KJMQlpIAeKO8d/Sn6C5425H55pZYjRNedY/u4+CfIO5QLAU/ykiJ
 rdRJKK28iEToTP13PRpEWsZnusqJZdTaB4duTamDjOTq5tb3oJ+N4nWiP77m3MH2CDArtFPU4V7
 T0/464CNsQ/KkwxnyCZhrN1mRGfuItcPvLaoTiuoGinUTYeTnRjblJs7+yyYFK52SoT9usc9IpF
 b7PgtGTXIiZgAbtV4XmaIvTgiQ/QE/nMrvHlAGfNwqppJzeyh/BuHpmtfI/xCGICdU3RGSnrvlB
 0a+mmLs97vqZgW9EqtA+m7HDA7ES7viUkKAsgSmIyFahiEuYTLNHmzpUaUlQ4zgzgvGNAQDpWLB
 qJ3M4f+VogX2crVeLtdmvavnH/VFnNC9g11M0+4t6XN1e/lgJ3F95IaBnRGPdG5QMEuAO48qMI4
 e+hFI7ZD5QqnXY+G/4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_075354_023555_A60F51D7 
X-CRM114-Status: GOOD (  29.92  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sets the SerDes level through the OPP API, which only
handles a single performance domain. SA8797P has two, so switch to the
genpd API: attach the domains with dev_pm_domain_attach_list() and set
the level with dev_pm_genpd_set_performance_state().

SA8255P has a single domain, which the driver core attaches before
probe. Put that device into a one-entry dev_pm_domain_list, so the rest
of the driver handles one and two domains the same way.

The two SoCs also support different interface modes. Describe the
supported modes of each SoC in a table that gives the domain and level
of each mode. validate() and set_mode() both look the mode up in this
table.

This changes when the level is voted on SA8255P:

  Before: set_mode() requests the level directly. The request is
          dropped only when the driver is unbound.

  After:  set_mode() stores the level. New power_on() and power_off()
          ops apply it and lower it to 10, the lowest level the
          firmware accepts, then clear the genpd vote so runtime
          resume doesn't restore it. If set_mode() is called while
          the PHY is powered on, the new level is applied right away.

The OPP count check in probe is replaced by checking that the
performance domain is attached.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 230 +++++++++++++++++++++----
 2 files changed, 196 insertions(+), 35 deletions(-)

diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
index 7885e98c904e..f704fb737aaf 100644
--- a/drivers/phy/qualcomm/Kconfig
+++ b/drivers/phy/qualcomm/Kconfig
@@ -265,7 +265,6 @@ config PHY_QCOM_SGMII_ETH_SCMI
 	tristate "Qualcomm DWMAC SGMII SerDes/PHY driver (firmware managed)"
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
 	depends on PM_GENERIC_DOMAINS
-	depends on PM_OPP
 	select GENERIC_PHY
 	help
 	  Enable this to support the internal SerDes/SGMII PHY on Qualcomm
diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 81bed5702bc1..bd4ed0f896c6 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,232 @@
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
+/* Lowest performance level accepted by the firmware */
+#define QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL	SPEED_10
+
+/* Index into pds->pd_devs[], in power-domain-names order */
+#define PD_IDX_SERDES		0
+
+struct qcom_dwmac_sgmii_phy_scmi_mode {
+	phy_interface_t submode;
+	unsigned int pd_idx;
+	unsigned int level;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi_cfg {
+	const char * const *pd_names;
+	unsigned int num_pds;
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *modes;
+	unsigned int num_modes;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct dev_pm_domain_list *pds;
+	unsigned int active_pd_idx;
+	unsigned int perf_state;
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
+	{ PHY_INTERFACE_MODE_SGMII,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_1000BASEX,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_2500BASEX,	PD_IDX_SERDES,	SPEED_2500 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
+	.num_pds	= 1,
+	.modes		= sa8255p_modes,
+	.num_modes	= ARRAY_SIZE(sa8255p_modes),
+};
+
+static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "failed to power on SerDes domain: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 priv->perf_state);
+	if (ret) {
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			priv->perf_state, priv->active_pd_idx, ret);
+		pm_runtime_put(dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = priv->pds->pd_devs[priv->active_pd_idx];
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	/* Level 0 is never sent to the firmware, so request the lowest level */
+	ret = dev_pm_genpd_set_performance_state(pd_dev,
+						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+	if (ret)
+		dev_err(dev, "failed to drop vote on domain %u: %d\n",
+			priv->active_pd_idx, ret);
+
+	/* Clear the genpd vote so runtime resume doesn't restore that level */
+	dev_pm_genpd_set_performance_state(pd_dev, 0);
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_apply_state(struct phy *phy, unsigned int state)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	unsigned int old_state = priv->perf_state;
+	int ret;
+
+	if (state == old_state)
+		return 0;
+
+	priv->perf_state = state;
+
+	if (!phy->power_count)
+		return 0;
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 state);
+	if (ret) {
+		priv->perf_state = old_state;
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			state, priv->active_pd_idx, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode *
+qcom_dwmac_sgmii_phy_scmi_find_mode(const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg,
+				    int submode)
+{
+	unsigned int i;
+
+	for (i = 0; i < cfg->num_modes; i++)
+		if (cfg->modes[i].submode == submode)
+			return &cfg->modes[i];
+
+	return NULL;
+}
+
 static int qcom_dwmac_sgmii_phy_scmi_validate(struct phy *phy, enum phy_mode mode,
 					      int submode,
 					      union phy_configure_opts *opts)
 {
-	if (mode != PHY_MODE_ETHERNET)
-		return -EINVAL;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 
-	switch (submode) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-	case PHY_INTERFACE_MODE_2500BASEX:
-		return 0;
-	default:
+	if (mode != PHY_MODE_ETHERNET ||
+	    !qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode))
 		return -EINVAL;
-	}
+
+	return 0;
 }
 
 static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mode,
 					      int submode)
 {
-	struct device *dev = phy->dev.parent;
-	unsigned int level;
-	int ret;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
 
-	ret = qcom_dwmac_sgmii_phy_scmi_validate(phy, mode, submode, NULL);
-	if (ret)
-		return ret;
+	if (mode != PHY_MODE_ETHERNET)
+		return -EINVAL;
 
-	level = (submode == PHY_INTERFACE_MODE_2500BASEX) ? SPEED_2500 : SPEED_1000;
+	m = qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode);
+	if (!m)
+		return -EINVAL;
+
+	priv->active_pd_idx = m->pd_idx;
 
-	return dev_pm_opp_set_level(dev, level);
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
+	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
+	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
 
-static void qcom_dwmac_sgmii_phy_scmi_drop_level(void *data)
-{
-	struct device *dev = data;
-
-	dev_pm_opp_set_opp(dev, NULL);
-}
-
 static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct qcom_dwmac_sgmii_phy_scmi *priv;
 	struct device *dev = &pdev->dev;
 	struct phy_provider *provider;
 	struct phy *phy;
 	int ret;
 
-	ret = dev_pm_opp_get_opp_count(dev);
-	if (ret <= 0)
-		return dev_err_probe(dev, ret ?: -ENODEV,
-				     "no performance levels available\n");
+	cfg = device_get_match_data(dev);
+	if (!cfg)
+		return -ENODEV;
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
+	if (cfg->num_pds == 0)
+		return dev_err_probe(dev, -EINVAL, "no performance domains configured\n");
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->cfg = cfg;
+	priv->active_pd_idx = 0;
+	priv->perf_state = SPEED_1000;
+
+	if (cfg->num_pds == 1) {
+		/*
+		 * The device core has already attached the single performance
+		 * domain before probe. Wrap it so the rest of the driver can
+		 * always address the active domain through pds->pd_devs[].
+		 */
+		if (!dev->pm_domain)
+			return dev_err_probe(dev, -ENODEV,
+					     "no performance domain attached\n");
+
+		priv->pds = devm_kzalloc(dev, sizeof(*priv->pds), GFP_KERNEL);
+		if (!priv->pds)
+			return -ENOMEM;
+
+		priv->pds->pd_devs = devm_kcalloc(dev, 1, sizeof(*priv->pds->pd_devs),
+						  GFP_KERNEL);
+		if (!priv->pds->pd_devs)
+			return -ENOMEM;
 
-	ret = devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_level, dev);
+		priv->pds->pd_devs[0] = dev;
+		priv->pds->num_pds = 1;
+	} else {
+		const struct dev_pm_domain_attach_data pd_data = {
+			.pd_names	= cfg->pd_names,
+			.num_pd_names	= cfg->num_pds,
+		};
+
+		ret = devm_pm_domain_attach_list(dev, &pd_data, &priv->pds);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach perf domains\n");
+		if (ret != cfg->num_pds)
+			return dev_err_probe(dev, -EINVAL,
+					     "unexpected number of perf domains\n");
+	}
+
+	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
@@ -85,6 +245,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +256,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
-	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy" },
+	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
