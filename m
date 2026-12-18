Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23AA606A337
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 07:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uq0N7amr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+2lfufH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMHnpvXC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qWJL5N7mli1lYzw/aSzjj1JIimVQ2ubBhQqn2Korn4g=; b=uq0N7amrMyzRk7vcYIIV22jVwu
	RYbC4XYKdG0wolupvPYidxWjUQBSNkKGypsqfAYQmMfObjtApEOGJMPb9Z9wfk1BpI/CCdyRNRxcK
	J75wySS7Ar6YbWn5vl+Gnv/i0ojYjnxrIfCnWoQgDcCLe3em1sQ/5WRP8tfVwSvvvz15vDsDKhKlH
	kLpxdtut/Ou/E6GkI0JXXDolJcHFMgpm8kI0/kmyVhrGapW77OzNcC8q2NT4mgBODFNSajPSKW277
	ouqZuJhs22SIgoEyHQDitucWOngY3KI2DPvYPEWUdlcNQ80+CJztABqWCfehurditOkqMHgLyhNZi
	xhvvndwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSeK-00000001UnA-2yau;
	Fri, 18 Dec 2026 07:45:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSdt-00000001Ujl-2xdD
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 07:44:53 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QC9o480264
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=; b=K+2lfufHWpZubvHq
	SojnPWrWKo42TqeJUqUHeiCPtmMERrcGTZq1Se+QrDwg10yvu/6Y7OjeZLuivQFr
	Qj+xNMHLf1ev9jhxGMnkS6Jo+MgOyc/1WYNcU3656+maP2F44EEELiCoGD/hXMzu
	ShQjTZ8riOlxlNN50MIRGdZYrYY2hwlvhEiSdP25FZJWbjArCuJI84C4IWFJVoLE
	1yXehjqpASEcuzuwZV+WLAF+qZrwHUCCHQCAS98uZdrx/vndPCYMvTT5/ciS7yjP
	mEnDX5iM6LjBRM0ES5mdRY9hUf2t4/AeQiQvzCl4C2DwsPYxCuNnbOl7d69RiXqF
	Am2fZA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hah2d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:40 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5574bcc63so13608925ad.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 23:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579880; x=1798184680; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=eMHnpvXCfdO/no1RSuBRD/IUTsEZX9EApeVwRQE1bqEQ2Zwxo3gpEObtTSF2yy3U39
         vxerLtMgBK4lYfbmcLGALljh2Bc9xZHSl4unmLnX7bLy5lz98uOkbK33RPbKT2sSX4GM
         4O74q7oJ6/XhBWO00CdBxgocbAKGcDMuHOMo9q5NueoPeIViywyDGhKm8YPwD7LjfyyM
         ezr3ImzsEDKb9CoIrYrtbAedw9DEqDqXtLQYxjTpToCG3wfXquw0Ksxvgg7+j473WE5d
         DBbLfABuqUGy8LKG4V1seaUtamjX2bqnKE/3xPLM/OK9zEWLUe7qEo8D/RcYv4yv55n/
         d/7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579880; x=1798184680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=dm0eFgNCiHxsHxQJtSBeC+wJzKtwMPkY2FhSnoRs0qhab0g8yMvfwTWQcd1q7raRix
         hjh5RXFUnpsDpxelbCTY/pfddM5i+9WUJpxRoxpLYN5CYs4vgD8mmfU6Jaw4wm0MVKcx
         6EInXdHyhJKcf3UHvujbR2C35MRREdpsYgNXbD+K31M2xx51pNmF2y68lQn0D7gsj+uD
         c/bk5NKLvsZQWlhNwf/mZVUwUEfFHiZKz8P3+CLs+aFpWzIaibqwPQo5z9Zex0GJ4ksg
         ofMn6a2hyMYUJRxTCw+tRH7KM7RRJJeQRikqy2m50EPvY06ZV5/2wsDS/UEEetVwbbIL
         UUQg==
X-Forwarded-Encrypted: i=1; AL+hErF9Fdn9+OZnMZM3njU0Wi1f59cypkonoTKYjdi9Cedsnd2BK8sOLZWCfFbvkhMkTO5lIH76AJKtaCI=@lists.infradead.org
X-Gm-Message-State: AB4q+uG0N/DhLurzlg+awOD63Fq3v8DH5LviEvBcUvZWkbg1J+ZdiRkd
	HYNHNW7Wsmh7QqPlN75Thp2sILkykRvKg9uK18aMxdpY+JJN/v1EJlrEvyNZJh1Grt8+w8kD95j
	3rAp++IQU9gmv0wQwd/jZDp9EWu63/p7lz0aDuBBVVlSQSMSEM2Tmd6g9+qggOxKQxOp6
X-Gm-Gg: AZFdTZcSpKXKw9VxZKTfUkFNVvibs/5tg9h0QnsJNUNAfEEjCg8OoYQa7djORsrZVVp
	Y58ojbVQd9yXd4M2rDjU5QvPeJSjkwW3+Tdb9C5CpTxwDoaiNhi95MskMTo3eOyVp2W90m/COuk
	TLYpveTa1/+NOlt59FFuH1LLDHrDZ1ZuPabTYYrN/ngs7fSHM5+a9AvohthkiTBtuLUeehQkFf8
	kj3cPwCpdRsrxZeMUsh82WktdmqNCVZ4lxGUcNP8C49p58xKS/7m4KOg1/JF2swYfOSI3JujEXe
	lItnbjYqKRugCvDryC/UBB5IOQ9VDRdZv6gJS5T5V1YwhTztLULKFEYZYI3U/MgCkGb5Y4K6AX7
	QWVJtWkZY4myd1tSnNG8rrfjWA3oZ2B/uFGg4WuRlyFFiw+sS6EZRZPMWvvAmHTUvqHJtKg1ilv
	uZkZx+wBphUtW7qbJI
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160915ad.30.1797579879607;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160635ad.30.1797579879055;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:38 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:52 +0800
Subject: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=10286;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=PQYVflpjbo05uxSbpHLxqiRNutBMpGmnkMXyclWbur0=;
 b=1PgYldOrMnGnD/Y0Hm3EbSQDjTurzzGxDF3Cx4VQ4Xe4ktUK8E7i1TOkNFrVSxZYkglaINmXC
 TobUOIWqJGHBTH/RYLlCoCzij7EBMXhbCYrBSt1Aa2g9LfJvYLJ5w16
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXyt47N/9M+0nD
 Ukp2mZdBffRquXvHoCA2d9qpToMbtT9MyEFPEQr+mLixdWQpDLyrXLYtFJdlHD7nPp0HQn9/u48
 TjJ2tT5lRHG3Mb5WnMjbPf0JNOc/QJM9UtNrsnxlvjVkQGKr8naiDu+SL7mGi5XDFQJM3FhaIo/
 Zag3JB/uMZk1yjwoTwEXmWke9joVoNX8+EvNRZsYb2Dp6OIbTS06X1uV6SVEh2ISRjs3+jnwfPY
 bvKiOPfuOrkpOuk4Ht/nHrqYc+7YOYqg8UFTVowoO+vJU6sIVqvk1nKB6fEqGYW995wUlwkZfRS
 GLQ/8pNBPrnro2r5ygUUSGIx/UfX87uySdUFJhkySAao6Oj/QRleLEm8gG17UJsGoZ8ioDjZz6y
 Cncv0NC+DHhfTaDfZnab/ko54SG26Jp6sVePaaQ7hqwX4gV6+XoH9W68zS2eO5BVvryBFZAU72Q
 6Q5rnLxeRQbWYl/qhpA==
X-Proofpoint-ORIG-GUID: __UC9zTPItgH3E0h-K1EkImITt2lNQrM
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24e468 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-GrjfI8S4teY205YB_kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX6oguCoTFWt0n
 ONARUlugBSN8gfEZXx2/ji9zgkwW3ys26jLO6G9/wAN5vWbiMA22Cj/Tmqlie4FPMBxx4lFvCwg
 rSMxRAvuR0th1yq0obIfp8KCtPfh50I=
X-Proofpoint-GUID: __UC9zTPItgH3E0h-K1EkImITt2lNQrM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_234449_503583_03B94ADA 
X-CRM114-Status: GOOD (  27.67  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
          firmware accepts. If set_mode() is called while the PHY is
          powered on, the new level is applied right away.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 221 +++++++++++++++++++++----
 2 files changed, 187 insertions(+), 35 deletions(-)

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
index 81bed5702bc1..8d9218d9568d 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,223 @@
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
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+	if (ret)
+		dev_err(dev, "failed to drop vote on domain %u: %d\n",
+			priv->active_pd_idx, ret);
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
 
@@ -85,6 +236,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +247,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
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
