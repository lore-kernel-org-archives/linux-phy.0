Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98727606A686
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 10:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0L0qhcEK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CwCiU138;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N7sFLnp/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zAu1HmHME9pWz4QRrSfpEvvSQQDZWsvXUGgWNtgJuos=; b=0L0qhcEKe70qzwgKUq+7BHC5Jp
	XqrKPAC6ntDLhUc4apjf5uO1BwJzDdVdC+9aaXypnyi59i3M4ecWn1E3PfyV//9NLJ8jJGIuewmBt
	FitwEp1QjBKI88KEG2p4lVY56v7qfctK8f5B5YXE7HbmvTaT6LzX4JUtasKzQo7sd5nhkOWC0+io9
	rYofZgce7j1jkZm27cnx63VJLixVoWqmUXHxK6pQqbyovAHYVTwIvinO0EKEXQ6TuESJTDV2fSNjP
	rhISWRS4rPMZMiTHfWhOMNFdQRltD+u5KmxSE/HCkVnPtzPOYBotqm577fw2sbdSUXVB5kEwk8/ae
	JIh+ukyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxa2-0000000ASx9-0PUj;
	Tue, 22 Dec 2026 10:58:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZz-0000000ASwk-45qV
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 10:58:53 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9nhb03412223
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=; b=CwCiU138ve7zh7M1
	5QkgQag4bbphPk6S93NRUZ2ii7o7ZzSvK9U0dDGGvLhFG8W92g8drlon+dmn3/CR
	wvRnMsZnBcZOvbFvsWaspW4V1xqJLcLMjyEsrDocMAOEwsQfTllLXDSVjmej7kkT
	6HEa5a0kyhsm2GSd8uiPmT/jB/vlxS0aIoE6UfqvrliaVqmgSlLwS8d8mnaVrxDD
	R4/JKetaeAGei/bXUPXNa5fwJxhTxTK78FD6I4Vid0wny+0ix2UAP/rAYKzmJ4YR
	+OYjjOcjkL5Xivo9RttQzNUg6Ttmkz1Lihm1xCdkr/vicGZiinPuGm6z7EjhpwGX
	B7pkkw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww07bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so11888815ad.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 02:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937130; x=1798541930; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=N7sFLnp/tbLKLKEzaa23xMkekvERC86OGx71+Zu4bHoJW05EXWLydggTdf0/QC/XV8
         knZz58Mo4neVUeyiFk6+Wekgai/reKqNt2JcLv8mkJN59VCbT9MmyLK86E5MgUA6yLt6
         a2czdQXnmp8pzgSrX0d5rqlrZEkq0/ZvS21wlug+sZYuKHjam0JP9Q9RclPdrLG/exsg
         AZreA56CVBc4CWZ170Uy0tMN/gdrUNWRv5dttLv2KSB1xF/W+pUQYXhCtTOKyZiuIiyo
         7FTZFkqWjuohs7xriTyqaKjYG/qw/9BMKTbGCtIqVS9XFeRZeYYL3X5hChwu5VxqvzKb
         RdoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937130; x=1798541930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=gEeA0HPO0VWn29bmxJB0j7zsXG0Ugj0Es3pHHOWTbqMSmrqrnLTqkBff5g59+c7F9y
         z2VBLCUSSChykJ4xHoMp0ZA8dR8ne1ed0SoXy2AcZAPXMKkCzEiQEYx9USW/LmqtgybX
         4tAXx+cYUqlg4qwdl47I1GPiFGaQfDe/VuzG4s9NhUaBW+u/N1AfZVDjiDXtTjGDOnaY
         6IjNoGmISD2GAsc6+Yyea6k2nB9Jv7eQHpSOLcgVBgBcfjRb2bPVbhMDiwKFOqlEzKzH
         gZHalvQAATgkv8t/0fgV6nAenM5GZw9O6I9SrFReHBIPrzIcU2vugU2PWwQ7+sfAc3IC
         +5GA==
X-Forwarded-Encrypted: i=1; AL+hErEawfgrZhqleCO1sWOWjlCqkkGW70eJrm4K8+CJzgt6X2Y1ogh7V8VhCMTbLl9lApt0NqcLJN9o1+o=@lists.infradead.org
X-Gm-Message-State: AB4q+uEqe9tmyHBvInjiIBrgkdzGB8qTMIrEY8MhfNo98eNwzyjG00uq
	qb3kf60VcqV1i0cvpIEnQo/H0ejiP907X2g/brlH12xYvbVCwoW4usjL845LhCEKw4u6xi3zLrM
	vTq5ReNTV9b+Owl4xCAK3j2Zr+nS+oEcHKBTjSYQcA9K9Eiw2eWnC1pdq/hS+I0U7kRNt
X-Gm-Gg: AZFdTZcJkCVEnxCyG5d4bvscjYO/LY8G91d28/fRP4ZSAVGTKKZxjSjrTLWdnd/DA99
	XAEYhL0STb6OJyGZk1HaEyNm8GEJ8SEyxxnuAq99k1zLrJ7MBR3fbPodMe9psgy+78t2W98TgUv
	tv/Vl5mc0wcVdhRxRflHNlgFW0PQ6wgYpQIChbOcB6GP3nVLEakhjaq/UWxmmIeuMYUNQ+rblU3
	BkR1mrikOmdM+NMxbR0O1S44ZB6Nymhpw+GNklBc1o9HLgO6aYZhBE1/n+Sjl0+07mEPYXPfin2
	YF0e/W2JKgySkPcUHFDBDlRP1WMIO/wsxk8dFRpvEnOl30M8E94ZzccSTyrNs4dyts5Rbdvb/7h
	voZNDMfZebag3cW6/aS8lCaSUvG+mD/Am837y5YLKipLPKQm6wKaWiGZu5JOffls2eQpHkxts7L
	VaHo3ZtnDBM7RhKov4
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572685ad.35.1797937129802;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572385ad.35.1797937129293;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:48 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:18 +0800
Subject: [PATCH v3 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-3-eed7fbaed20a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=5605;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=B+bWrYSDWt08URJ27NEqicTXFWKxumRsJORWqPecWsE=;
 b=swGhguaNEqg49k6APdag+mI1Twkj0PmcrhLJHIy67q8sGICSoF1l11FoFe+RvYfERJttIyRVm
 5IVJ3Nze2aHBBXVkrCQqooZ7lhurDW3lBXbrihkp1SuFRlO+91/INku
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a57ea cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XzBgmecbsX1FsNJwgBgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 3DpNuA_3zTo_GLyxtKz23T_g-daVpVGG
X-Proofpoint-ORIG-GUID: 3DpNuA_3zTo_GLyxtKz23T_g-daVpVGG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXzE6reBlbIJjj
 w84mG48x/FXPJVaLmrl0VK1AWIJu4BBsb66g1d+tkBMLy716KV+xkw4C8Rkba5U0TAFXXXu+RLi
 DaETUDWVJxWb+CsEt/U/+Cq9NB1AjXI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX2wlLFBWo6kdB
 xAmOePfKOddCq39hXVtrdw68AgNNd+baSEJudpwdDKvdk4CFkzQ0tKeRfFw5ZMOaMyd+slf1rkb
 tlCLYZM5Hg+2hn34sK5sbrKovJ7vJKrpDe+eiQQSoLneoBouSf9xwvKrUeAzM3pkOOVBTZdoeyC
 7/UL27mc0G7wNWeN/84Q080/tlkqS5Nm9UvAlPSSFTRhoqAts4/FMdwkrNJFddE5KTOwyjZ5ryh
 DPItv2D7A9G7fC/VBtOwOib95OSGkVLqVILepK5AT2cgMoak5+05NEsPDU6aDyhVVAu8/D246td
 uT3EfbiBeF/J9MogGsl8OBx9B170AQZno5b615koDZZSndjbNpJNsILRrAsFBTttE+CcELIzTx0
 v/kdX7uHv+o45T7YIZIP0ABfWMFU8lniW7frXTz4tW1Zm/uIud5f94ZkakdpVoFrnZ+gMsusmAx
 oaVmF4v3ABXsz4tRdUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025852_135642_AE4F1223 
X-CRM114-Status: GOOD (  26.82  )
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

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while a level is voted is not supported and returns -EBUSY: on SA8797P
the SerDes connects to a fixed-link switch port or to a PHY with a
single host interface, so the mode does not cross domains at runtime.
The first set_mode() can still pick either domain, since it may be
called after phy_power_on().

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 74 +++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 28eb55e0af56..c036a8c57e95 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;	/* 0 until set_mode() is called */
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static struct device *qcom_dwmac_sgmii_phy_scmi_pd_dev(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -174,6 +195,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -182,15 +205,63 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain once a level has been voted. Before the first
+	 * set_mode() nothing is voted, so either domain can be picked even
+	 * if the PHY is already powered on.
+	 */
+	if (priv->perf_state && phy->power_count &&
+	    m->pd_idx != priv->active_pd_idx) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -256,6 +327,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
