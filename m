Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4507E606A685
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 10:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8/bL1+S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNl7Lwo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I61oVTMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WRQW7hBQeUKbAK6256BRElKDCInnJ6a/Dj1q4R4eCRU=; b=R8/bL1+SW5vCMRBG6Ulgy5lD2O
	AJz+lYnAVsTPFUZrZSSMkxj5qgD47+O6iXW48gsSLu519Re4y9Xk2zyRa0UTUuIM3XPdx3pdExhJ9
	07doUEDUNq59/gL8bQD8hgNyI7pZsO8L3q7nzvnHWvi3mn7x64tPHqH5FxbFRVGaUBp4ggpOFfTOW
	cAhI3eEUBKdu+TBgC0Nf9UQhqElyLednmEUrJ+CvdoCZqsRB/Uy0rkFb3IxaVM9r6HbcdJDE+BLHb
	OYAQR2SpqoTvMm0A1tfyAH9pmdmMI8Hd64G6mBY2H0pssf0vgPfr9MSxiR4GTavcuyIkhpU08Mjfc
	oDnrKTwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZy-0000000ASwP-02VH;
	Tue, 22 Dec 2026 10:58:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZv-0000000ASvp-1ipb
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 10:58:48 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BIco609747
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=; b=YKNl7LwomLmcHfux
	sH7LwrFlg0hpZP6IGwSOqLgzvEk20jFwwGTv2nWgwh6UGnzhpe7A3DmIAY51b3zG
	CT4+9xN9KEaRweHI9Cyvz7Z8dAg6vOQmmYtCz24vSr0cTsYjHswzBQbjrExENHOH
	QAKVu08lWp6HgVX7KiKwe2ot5he+2cpN0E6pshIvVEVNRiZ9H0Klf7zYPJpYGtnw
	aPDQ/8u3HcEbXBFMhH1GnnkOONjMI0ca40hjNSNzbfwyFgIsiTX4FycVewLenrOn
	1d0sWNmMtYo4zWMX4hQPBmWXShloce+XarhKKcvhvEdOzpi/h5fhgUS3vUVFQ1Bc
	eVtMgA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t9avj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7779e3249so4456065ad.1
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 02:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937125; x=1798541925; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=;
        b=I61oVTMJYrbrNQQwq8sDrNAGqF5Txw7uLAnaLbS4kT6bnuS7qy3wO/nswTqtD3h0us
         2lMwHdUBWnywap71ETwUdyAn7I6M4nhre0+qRZ9mnTJVNxx5jzcXb+t7dds4E4X4kV9A
         /L8ZyTk5GK4vVdJAAojqX40xfPbzaVA3DcVzJr7c/X8kbBnQ8LRTW4p/iTDOriS80DV+
         rXpwMO2taY0otkNpIjM+Sh7JYrrj9U2fN79CFrxtcCH2AtYk/0fIx3d94aUfR0Lk8cOE
         ruljXiZUNtPIPg106wNNVFIi72KufXqZPGEliC+bjw+7aIU0gFYDgeswVpfYj5BrbrM9
         NiYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937125; x=1798541925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyEIfz2r3Ug19+AicBghYBveXpWOXb13guoeCjrSIpA=;
        b=BQOQUZ1zbPxfgg3DLRHs3BV02lDNXxJtH/8h8LzXtfV65cqMVCmEVn+Dzp3hCWhzUF
         jmDpQ+laWgQuS4VysWOA6jSKjw3YZ8NYnfsjLzlE8K5r1OwvrDAGYh27Nd1wcnxF+3L2
         rC/MvcbuGN+LPmT0VErawVq+Qy7F0IAUKR9NkqVOESNz2QUhnL1T7eIZoQeGUikXlOav
         /GRjv4XYOMtdcPIyKUVJUpkOjDSGuvpW1vonwY4UhbyJ8HBYHaQHb2AHf0mX6Lopg5gf
         suNM3gwC8EREqUm176VCI7EPZV3aRG5s4JI+i8EIiYbn528tG1EsymcaY7Z1ChzzykFY
         8OSg==
X-Forwarded-Encrypted: i=1; AL+hErGaL+2/kEaiXgTU+M2bjEi5baGB/ThCOJDbTxBeYodEYLCVcRVb+7qA77RDQPmOTedhdUCKBzQEvAE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGxyP/lLY9kVxjPo2E8Rk9byW+VasR70dG1pfK5xl3eWSIsnp/z
	q6ccLYEhe0b6Qdo4r4jYx41i2CYR82VXW6XXNaL23KOB3sGDY9FH40lQrbYlXRbPzJ82xjr37Zh
	NknDWZZQo/ji8LEmd7pMi7kTrGWOxBa7fP8P2xkUiMymWwz1/gW5dVuYxytwB+/u5KtVB
X-Gm-Gg: AZFdTZftF90ceXSTLTm4OeEHalUc2EL3ngNC+LK4TJS9fFft0cAayzNTlT9bpUDYQKS
	0Xs5DW3LMB5xr3JlYDl5nxjRTwzJRcnOGaUJllzlKeEiC8TomiLAdUzj/EdGqdvDzIKaUwktnwN
	P1PluK9rS6RZunybJiEFnWJ9ukRwRno1hxBCY67aT6Rl2/+2SM/PPu5injsxCLYNoLfvQfUxvzu
	q3LMx/Ywxw/+fHNt97jyd+5K/mE0AjQ8yskkr2LDnn1Ytk0h1sEf0FbfZZQe7PLkT9qhdawWfCj
	rYUOv/VV1mPqcpHLIfa2IGwjfzEIyJh3BrfMiNMHiLutI3DOf8OBY+rHEYQCbgC1nRRuyMOIpdw
	FtNTBqEwB9wFAbT1ZZsLJ1YkP9om9aZ1cA+xylkxLu0iR20mYMuNtZMuv83dfpI4q1gIGUE3FUc
	vo7gBoB2kiBGqh5m4J
X-Received: by 2002:a17:902:f70f:b0:2f5:3d8a:63ea with SMTP id d9443c01a7336-2f77237b4b9mr13099565ad.11.1797937125293;
        Tue, 22 Dec 2026 02:58:45 -0800 (PST)
X-Received: by 2002:a17:902:f70f:b0:2f5:3d8a:63ea with SMTP id d9443c01a7336-2f77237b4b9mr13099385ad.11.1797937124727;
        Tue, 22 Dec 2026 02:58:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:44 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:17 +0800
Subject: [PATCH v3 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-2-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=10906;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=lCr/eAe/+Q/F/xy7QFzCWcQzflvWCbANFm7dMj10q0E=;
 b=LZVYTEFoyDEiYVo1MdocTUP2pEaG+KTOPLpRMuoBecucx5uQd7WJnvrqpZgK3MaHjcvSHIEcq
 p6olyaHrrMFDjyKvgpxrU9l9IdLlRxuhJgoQdf1nIgY2ali87+73uk2
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a57e6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=1U2UZAi2kaSxY6wGtI0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 3jm1U1gMGeToRng1fuNRXhkAVcf0qWk0
X-Proofpoint-ORIG-GUID: 3jm1U1gMGeToRng1fuNRXhkAVcf0qWk0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXyBKqvAFnvQox
 tgEFE2ffVdMxBzqyfBeFkHY11bXuI+X4qmHJTBMQRoJrx9xd+rOhmyLTGMO0bcepvd2X0XXxTza
 93dBGLd83zTbCB3BzTAkoeFztJqcwKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX8N+9joVMdP/W
 zSxaOotxtebhzHou3nErcbQ/KhsXKWfu3BsON1bNxr6i9eH+kWtWLeRLp0DzInAsQqyrBxm03OA
 XO4mewz9QLgNSkj+5ivQbRYI3buw5bsxZGWyrSECjeux3HaBB53RTKfLoeqlV0ZL/XF9UhwX9m7
 WzOqnUvW5YcjmOFg6U3/3hvljTWXCQL3obxiWqLsLF2xAmB+LZ57TptyF+8ZK7GJqVs48hdDSfJ
 wRByiwES0unSKCutRv2uGUseVlCxRJ2HZ72dFyF0uTwen5Rvs3Kt6IIqrng+seqhc/2DvqDCY8u
 Bc392UqCu0mxm1VzhdcaPoVjC15cFgLFyUu+arTcSUHyIhH5dq1KzmHU+njjE/sqwz2/SJDe5Qx
 k2wSRKRSkhkNBT1FdGirc6+qOOZO6zD9TrzxThN6g2BWGLb3i3gJOfGZ93gSl8NI/Ww9IZxiLZj
 /tGcXpIRWWgjXCzhH5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025847_601517_514B14E0 
X-CRM114-Status: GOOD (  31.68  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sets the SerDes level through the OPP API, which only
handles a single performance domain. SA8797P has two, so switch to the
genpd API: attach the domains with dev_pm_domain_attach_list() and set
the level with dev_pm_genpd_set_performance_state().

SA8255P has a single domain, which the driver core attaches to the
device before probe, so the device itself is used for that domain.
A small helper returns the device of the active domain in both cases.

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
          the PHY is powered on, the new level is applied right away,
          so power_on() doesn't vote until a mode has been set.

The OPP count check in probe is replaced by checking that the
performance domain is attached.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 229 +++++++++++++++++++++----
 2 files changed, 195 insertions(+), 35 deletions(-)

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
index 81bed5702bc1..28eb55e0af56 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,231 @@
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
+	unsigned int perf_state;	/* 0 until set_mode() is called */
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
+static struct device *qcom_dwmac_sgmii_phy_scmi_pd_dev(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/* A single domain is attached to the PHY device itself */
+	if (!priv->pds)
+		return phy->dev.parent;
+
+	return priv->pds->pd_devs[priv->active_pd_idx];
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "failed to power on SerDes domain: %d\n", ret);
+		return ret;
+	}
+
+	/* No mode set yet, set_mode() applies the level when it's called */
+	if (!priv->perf_state)
+		return 0;
+
+	ret = dev_pm_genpd_set_performance_state(pd_dev, priv->perf_state);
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
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	if (priv->perf_state) {
+		/* Level 0 is never sent to the firmware, so request the lowest level */
+		ret = dev_pm_genpd_set_performance_state(pd_dev,
+							 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+		if (ret)
+			dev_err(dev, "failed to drop vote on domain %u: %d\n",
+				priv->active_pd_idx, ret);
+
+		/* Clear the genpd vote so runtime resume doesn't restore that level */
+		dev_pm_genpd_set_performance_state(pd_dev, 0);
+	}
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_apply_state(struct phy *phy, unsigned int state)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *pd_dev = qcom_dwmac_sgmii_phy_scmi_pd_dev(phy);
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
+	ret = dev_pm_genpd_set_performance_state(pd_dev, state);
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
+
+	m = qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode);
+	if (!m)
+		return -EINVAL;
 
-	level = (submode == PHY_INTERFACE_MODE_2500BASEX) ? SPEED_2500 : SPEED_1000;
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
 
-	ret = devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_level, dev);
+	if (cfg->num_pds == 1) {
+		/* The device core attaches a single domain before probe */
+		if (!dev->pm_domain)
+			return dev_err_probe(dev, -ENODEV,
+					     "no performance domain attached\n");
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
 
@@ -85,6 +244,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +255,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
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
