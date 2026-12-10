Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8F0606A329
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyvcEd2p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5AMAYf/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7oGdLYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/6W1LgWu5qv5GpMJsPqcFF2sAGalPtF58A9MP2MoV9U=; b=HyvcEd2pw37eEfqAiDrhpDb77I
	2jooj6DxTt/2AM86HIzT9m4QTcYIPfc140uSzpFwch42+lbssSS0nCow6EmW/tJ+pqOEboSR/ajvA
	c00qYMVrRCJIUTL6pOj0HOV2rK8P3nehcZQ1r1taXH8ti6upbvsDjMVTYaPUq7Nn3CbNgwxUBV//g
	EB7clv9KIFjojZISG6PJXUhwJSWXkkjpzx1B3oQ4FxwK5nCitzBaY7Jyaz0wQxsGnMxa04eF2L+2/
	hxJvggMcUBkIFTii+/8PT6MB9WD0x2yexfGLhCO1yqsHm7HV/kCET8Go2kcKn3r529WUmTXOmwqju
	K7DokS/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOK-0000000FGwi-3DHA;
	Thu, 10 Dec 2026 13:41:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOG-0000000FGw7-0TrX
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:40:58 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABiAw54012926
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=; b=G5AMAYf/9UHnj85p
	4KbFFCaWuhdiLc/QKV/1U18rgLZ/ASNv4jj0cYMyK9ZuAspgvJQtU0jHSeYpiNnC
	XvU+OKCB7oudv4ZK0cTG/lsB6y24ifXeVuGZquPc/Higum0iAJ8U29a6FULQNQEr
	FMBmFAKqHAAcr8SkDeEMC5MZrKaBNUO+7IWqqjE794FbRB+i/2WMxAfXFwzgHfUL
	2T7+20QVdRCRPIWRCyFQeKdJ78/dv/pD4f0hWe41/wJUL9HU3d9BZFSTA571nt44
	lvmoW6Cx7TMt3JXTYMPq0ik89uPuWPOvVP5gLK3NNcONLmQuDTUoZFiLtAcU370X
	0QqUSA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9mgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:55 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so539921a12.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910055; x=1797514855; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=B7oGdLYUoCt5R7rbumah1TWbCt7NeYho8IFknMe+H4p3g3OkAtQ/z9rQwRb1NHshxy
         hZU0Y51251dqLaLvLbjR9X86eucheFEGAwb24/XohZ27s8L93ULB7lbcyrnKXhyfXA4S
         q0Qw9b+s3VYxiuMqUGKhicpL/8JAZ7VSWszK4rY46GQKj3gatGyEpw3t5lip0u0Yw94w
         EU4xtSRSf9caOv3DVrMvxUKexZ2G9glwsUfdy2cV4S4TU94i8pmebFEG5odmIDAIXJi3
         6vBMpX7PurlrL6r5aot/S8zr8Kq/W2mu61yj72aeJSLOI3d/SIyd0lcaoOY28i95oBsg
         KJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910055; x=1797514855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wrvd7LkaTCQ2YYV2hDcqcP78He/wyuFjIOjol0fD0G0=;
        b=c8Qea+rVKQ48ZafSwv48W15bsJS/ZEXPOUPmSrByWdImlj3B1UyfydjLcvqVyfwW1f
         8mlEct6Qx0/Z0ov1JivcdFajvSSJbywef+Lk9cSvjJi8u3B6KSTvLdgRcL1Mmt4/Xrbx
         qIYr7UznMJ5mnAdFL+z6lcZK1edft9+5n3ZCOtGDmmH6svrj94XEtfJULn8n/EYMTi0M
         QZPW01xzGbfXqz5bxadEWIzfi5gAA0MIqXsqUldt/rc69j9L3segaCXzfeHp3lX/hNPo
         nSoFoErQDT/IhqqEDEMmw3Bj8vTTXzcQnjKddtMvushp76CJNKxfMvq/8QZZln7NI1Uu
         4SKA==
X-Forwarded-Encrypted: i=1; AL+hErFiYKJuuoD2evcHdzKNWxzZ3r6umrvkZNdfi4toLEfiH5x29qoSQnJfzfqFKpajF/kJLRiRMr+5IQI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHwmevhBxbaZZgA+HXtWH5pqynjqzD6DWihgirxycZqcYcGLRPE
	4NHgCTpiuL/S6u1hqrxccF6ckO62SiER3MEqU3JfmI5zSObn9DsoXpxza6Ytp3dPKLxphFJvGao
	WAhAhqBnB66rdBEKMUtP9RaGl6mbiQwC3mqEwhuUk4/Kr2EdAjHh/0h8p8tMRadLIHS177cGWUz
	Fe
X-Gm-Gg: AZFdTZemDSJmGMbgJ1qviCYT1o+mDSLM/xseHQQkyYJBgdtXoGlyO/dQUWOKm6Qut5C
	YdCBdPyRRQHXWsNd5xSdKdsadVcr2peUCxd7lCffHbIuaneRYAJkO7g3BixsTq+EuEg+p6gpyvU
	XVcHs0j4ZQEfuUnX0DxdOEQrqD76JBllPD3rihGoe/dgtIxcTdJrRYND5vIOLAYCYwRO/VuPtf9
	1GVdGODtuZr+K6P3rNW2gaRVr1v8iTX/jPfX6gUZcCz5/DsaDFegg8su5S2Hgjsh60peyZInVoG
	oN+EfrKlg4sZhKYZHDFz2IHK0dysK3xmRLSklAAG+fNgvQBuh2gQpGQk/OJ9LcGwNzfK/06R08p
	9CaYcdKGC1incaR0fuyp8kXTDPg0Y7X+ccdNgCce/w3syKQcvXxG6bcBfjvpeaOv0Hh0hqdCOXK
	1yXA==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772405ad.23.1796910054713;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21772285ad.23.1796910054115;
        Thu, 10 Dec 2026 05:40:54 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:53 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:25 +0530
Subject: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions through
 match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5437;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Am70U7VaW7ZqZsoOTOqJeSUsIGhxFmsqGgEXuNNmKy4=;
 b=ywxY+qZU1lYu7axO4nU6fL1lWKlRoXHQlUPP6NKZ0rXd6WS+PXVrMRXT3Kn2LgLdzFRwAskYT
 xIVBj8QR+r0B61DEPG3IMr11uWnZ1ytRl+MopQi8x6yOQ5gLm9PVDvS
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aabe7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=eBomPqT8FeqoaQoepuAA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: A4d8Y3ZY_0t1Iu1p3jOMxMga43XU8TUx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX8nWFnuKzGkZn
 Himv9zFMU0IFNEzYWK0TlwbTO3ryx7aGjWdggt7J2eC/LLpQqXYDY/50IvzxRKMPj5W09LEHE4t
 7PPwEfPIKNin8o+1fz1fJEPSHvTf07E6gQNO3MTJu7ICaUe7HcBsEI66cN22SE9Ul7jYF+OyBqt
 XaBmcEBXdOaKArVBYTkNVt1TBzS73TnfwRSGc1FW820hlC359vCkRTu/9kv2oMWJu+UFPipR8HD
 ItgjiFTZf1iCFYgR/ap4ZVMM2QeaR2AcFpvePWMzFlfp2dzMN7JAG3Fmrc4/OvsBEETfUBRw1Nl
 hfkHf5bvskv1u2KsIpGFZQbEEFyCqgC0phzXoMr0tLmLxBonPM/BmbwJkN4JA8PXgAZxEN1IJrJ
 NaxXAfHe5v4N68GZz+zwgcokds8236uNAcHWmVe/ldVb2aajywjB0/VcnvvEop3sZDhLwWjxl2Q
 gs0RTXX0YZaeIEN5DmA==
X-Proofpoint-GUID: A4d8Y3ZY_0t1Iu1p3jOMxMga43XU8TUx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX9XPtJugUHDid
 3tBEsTAgnwIXpnYeooCpX0vE68rrtKZYhx759eOlXXwaTLEm44Xp5N0kPgcGb7o2QdmIiXSUvKf
 yPBVtpDl4MTL0ns8Ps4FO1EI54VmO3Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054056_184926_DFEA9FE9 
X-CRM114-Status: GOOD (  18.82  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current initialization sequences use QMP v5 registers. Adding
support for a new SerDes generation requires selecting its sequences by
the compatible.

Store the initial interface and per-rate initializer callbacks in match
data. Check callback availability during validation. Select and invoke
the matching initializer in a helper used by calibration, rejecting modes
without an initializer before accessing registers. This also protects
calibration invoked directly or through power-on.

Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
SA8775P and retain SGMII as its initial interface. Register programming
and readiness checks are unchanged.

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v3: Directly call the matched init function instead of returning the
function pointer; and just use the presence of matched init functions to
validate the current submode.
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--------
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..ca63e0f5e2ef 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -34,13 +34,48 @@ static const struct regulator_bulk_data qcom_dwmac_sgmii_phy_vregs[] = {
 
 #define QCOM_SGMII_NUM_SUPPLIES		ARRAY_SIZE(qcom_dwmac_sgmii_phy_vregs)
 
+struct qcom_dwmac_sgmii_phy_match_data {
+	/* Initial interface used before the consumer selects a mode. */
+	phy_interface_t interface;
+	void (*init_1g)(struct regmap *regmap);
+	void (*init_2p5g)(struct regmap *regmap);
+};
+
 struct qcom_dwmac_sgmii_phy_data {
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data;
 	struct regulator_bulk_data *vregs;
 	struct regmap *regmap;
 	struct clk *refclk;
 	phy_interface_t interface;
 };
 
+static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
+{
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	void (*init)(struct regmap *regmap);
+
+	switch (data->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		init = match_data->init_1g;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		init = match_data->init_2p5g;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!init)
+		return -EINVAL;
+
+	init(data->regmap);
+
+	return 0;
+}
+
 static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
@@ -231,20 +266,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
 	struct device *dev = phy->dev.parent;
+	int ret;
 
-	switch (data->interface) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
-		break;
-	case PHY_INTERFACE_MODE_2500BASEX:
-		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
-		break;
-	default:
-		return -EINVAL;
-	}
+	ret = qcom_dwmac_sgmii_phy_init(data);
+	if (ret)
+		return ret;
 
 	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
 					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
@@ -325,15 +351,21 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
 					 int submode,
 					 union phy_configure_opts *opts)
 {
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
 
-	if (submode == PHY_INTERFACE_MODE_SGMII ||
-	    submode == PHY_INTERFACE_MODE_1000BASEX ||
-	    submode == PHY_INTERFACE_MODE_2500BASEX)
-		return 0;
-
-	return -EINVAL;
+	switch (submode) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		return match_data->init_1g ? 0 : -EINVAL;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		return match_data->init_2p5g ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
 }
 
 static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode mode,
@@ -385,7 +417,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	if (!data)
 		return -ENOMEM;
 
-	data->interface = PHY_INTERFACE_MODE_SGMII;
+	data->match_data = device_get_match_data(dev);
+	if (!data->match_data)
+		return -EINVAL;
+
+	data->interface = data->match_data->interface;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
@@ -419,8 +455,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
+	.interface = PHY_INTERFACE_MODE_SGMII,
+	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
+	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+};
+
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {
-	{ .compatible = "qcom,sa8775p-dwmac-sgmii-phy" },
+	{
+		.compatible = "qcom,sa8775p-dwmac-sgmii-phy",
+		.data = &sa8775p_match_data,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_of_match);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
