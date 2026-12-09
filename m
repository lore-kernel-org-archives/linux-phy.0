Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC5B606A334
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v8l1OQiK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRXHQqZ7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hE04aEZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S5RaPWbtONkghjL8jVH2WwHEpxssqz8ClTCV6yzVeDA=; b=v8l1OQiK4VMmPMBjpMTxQhDXvs
	Y6ij5noowIx0gCVZMtqMqCFs3HComL1qxslyrmIXLP8M8gS+gXLInHExSV5UfReZfaIlN4ZUh2Srk
	abgBrwzi2Kvzqp+kflAckQKWpeVtyoLTLd2so3j5jVE/FB2YrrhVdqWCGzSw0fXfXpmAh2SAmnr2h
	hUn4JdBBIyADngzSmOxTzSNu9KYPnvS9X/NwqGledkXGKkFm3JetsKW/YS/sg/3EB25dUjzERImBX
	tUmgQv2yUVmuiKd01inijjppgUL2lqqPGMd5RV2zYaKZodQFOH9HGn4o8TwBHq24QIdagpCGvhy4o
	4TMby38w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXr-0000000BJVL-3l5w;
	Wed, 09 Dec 2026 09:01:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDX0-0000000BJJC-3wB3
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:56 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a4xs030791
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=bRXHQqZ7+/ZjYlC1
	dsXB6wTJy6jBrqSMlgojUhoYquHyQvrIrd7EMPwM6UG9kVkpZQGmRMgFMApLaxzn
	vEr83GadSm6KOYCEdgPBtkzB3cUql6EiZ5k1GSFqyYHub8bdKHdI9KudTuo3Zv4A
	4IcxWymsXKatKqF6KGpPYydCbjCZp99OxzI2hdNxNC2ONwk0tAEayrNAFywiAHu1
	nkXqK0faLcdI9hVLolU6Iul1D7gOMsYYaNIOYwCHy0il814fcydN/nVKnoCmh4n/
	29JYK/BHzw95t6g1l/4CftNcRUOXMp6KO3JgaXNts2x+xULGdAyegBGRVpCLkJsH
	GCGCbA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2t3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso8218985ad.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806810; x=1797411610; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=hE04aEZXVBIsSmKAs03/Kum2CyRz9LCEyNlJMs9JZXxDylyg9oe1FDHhI2HWSnDhlL
         snMnrCzatwvc67zvH6BteOVfPQhnBkXzg8UOPqDbe6xjdudNqYvDEGaBct8N9+cp/R/C
         gFr1kfZcIvp1BgmtLA/csRTET1R7xsWKal6JoTZS6Cqub4g61rgpLXUESNN0qMEzOCgZ
         7byyLuT533xMmHPZCUpj7VnKqh2JSJZTGShXe5elMqUUkPGz/TaYTkbG2qhlbuE1g6L4
         doaalmzaTLneceQkLhZlmlw0ItLwSvnVFLj56JUMtDAKXZQLf+WA2m72RaOxKQE4ioUg
         pKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806810; x=1797411610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=0bSU/LM4KHWbQIBiSvLUl0+rd+2nb4r+5iDMSLwKvQSdKPzlgY1TBgX6PZzBJXGY73
         EKVFn0sHBFsn8vE5wzaLd+cikOpMQbSwrT8wNEVOl5CSPeMH53BDdzhZeSxKQL5fwiep
         Yx90K6a9/V7HLlNYqGwaZM7yxIPNsOkhuLxAsFaTTnOLxNDpqHCLDFjwdcQmNg6+HHrz
         Hzf5udrh3iT3quUgr8SVvK60nj0OeAETYZA716Ve0QqqDkNJxtKYWLS3X+Gzu20QwRo/
         GHgWGd+i767an+8P+8cXtYS7kHWGud4YVQJbJK0ku6rOAD/blpN1Q+j8WH5L9Z5qm8Mr
         EBag==
X-Forwarded-Encrypted: i=1; AL+hErHgTW1pSqACsqFvu/9IrliW9BItGlfvQbBAsxKkYYq6X7hM/+3h6AyC99ZRzVeEU/4Q4GUZezps1o8=@lists.infradead.org
X-Gm-Message-State: AB4q+uG7TgYjOilGVcsYyLjbonTMesJ2Cj+ZiWSZy5phn2giG0mEvHbd
	NJmt79TrTq+8w9kVTN7mBTkRguIsuMd27x+zC8C8gIholVH6k+104wS+x1QnsKQTI8eHJp/+VP7
	32vnAD44tXHp32kVFNVs4nUd5l2ndggVp6/7tmX3E3S1e3XmvRpR/1dqyzaE9RO2CR8xV
X-Gm-Gg: AZFdTZeDQ2xsybLIl/hoa9xz4rYfMNSGIFNJAgtmdCdFox3pAbL2187n4ojMMzwBwuq
	+vy7bkwA728Z/UU3d5Z67+GQlR8huJ+pUBJAJzY822nyBx0G6rj7Gy4BkESv0Yj7TZsnKHctdR4
	FrvOVb+Kkwb2xDUc+r7PrOki1hNKIqzZ6/Av/Ht7L7ep6hKUdx0nqviQP+qC0LDerdqvpV0OJBJ
	Q63OSD+3FXDH/AsS1YQLMqh70geXksEUJc7pVqPY2snTxEi4x0eAQZcAIPVJk8w7O6Zpi2hyiS3
	SJhuDozFHrCduu+KNKj5qNW9sPNjTM1cMCup7PHo3DR0VlhnaovVzs8HpJlTm/z0mRhuLqEWv48
	LqGkI5YbYLZzvvE96h77sP7TLjDuYU9buf113AmW/EBQg0jdSCcrdrXqw5P7iaM5cbc5fz+ekQ8
	jT
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20400385ad.61.1796806809413;
        Wed, 09 Dec 2026 01:00:09 -0800 (PST)
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20399965ad.61.1796806808936;
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:25 +0530
Subject: [PATCH v7 02/11] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-2-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=9f/D1YXtXHq72ZvnKnddXLbEyen5OptYKzTn0v9NXS/WFE+q+r48pnCuAM9nEtCCDsIfl4HIq
 2+TMu5N1sEkDe5aFuruUsNwYH+I0Pe+9pJUEhWWua3ZTJSpRcgloSU+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: yttxWBc8EoVE450FZNgZZzu9PVU3X_zy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX10oF744CkYSl
 xiibnKmtXUnRolQg/givMF3+TS4OzypfiXMEPA2L0UvIWFm/zlPScPtEW6I/59OAD4BMrWWXSh1
 3oZeVVPRukwSbEr0Mw5cCsrTYSj/vcCv+ZuIomgKR1GZLgVhKxCQR0154NnYX3Y8V5VHZU9MC97
 EnTnJXeWRnUEN1DBavSIZsC2pFCBEGX6/F50rgwTvYIP46n8ErQVaCx6fwcFxTWL46+2eIWWBHU
 pPcBCvKSUmgNTiAnFQC77i/Pd1DUycnjTTo21cXkvxJLBcSmx1kbbwc7S8u32nfOiv0cLDBKjY3
 lriJ00zAgknfeltLyANhcoo5OpE9/fcplaQveUAsTiXU8GIlmusRqR2MHCW7jWOD2OTs6z7S3Jt
 ixqO3ZVGsFWd0yS9OuqVWbpQCZy0mbY2gcBQ2j8tQXBLFhrAO0usfu3/fe0VwuI++I37o3EgtfN
 Sdh+5kBuW2I8U4KZb6g==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b19189a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: yttxWBc8EoVE450FZNgZZzu9PVU3X_zy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX3UG9b/NcEAhY
 +D8P6kwgWYyjKGy6w+U1fE688VqsvWKdytngPQ9szqnHMQoQM/2pB5zPL5DPuspC3yPtJ4TjFH9
 1czEjhVtIMKoAzPimqVRhbLK+7LZobk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010021_435863_0DB2EC5A 
X-CRM114-Status: GOOD (  10.47  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
