Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B336606A682
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3tMHBXoZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Haxr2kVn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYpPngMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IVJ3xCufJjxvs/e6D1G013vSE4ltncWWL9lzZFV8ADk=; b=3tMHBXoZkljy0r8qQnXi/EbofM
	ABS+3F6+WayGJ7mPyqpo0VjV4Fa74YHZWDx4fskgbj+Kfa0tfWtclVq6g8uZfMpex3lVUOWv9skHp
	GKyWX7yPV5zq8+KND0jVfSP1Py8Zkd134t5M+C4eMq5FGuf+yBEuLnoG1Z0y9zlqJCDdkt/2QBrvW
	VgYwsxnX7rY4zx4U1EgAivwRM6O8JiCFcudlNrGWKqcCmoPGTdU+tR9QCIapesHqec77kijlRcU3d
	7q40nhEcxe5yXOSWTDrKgdkLNnrwnmw3n5dR1v+exKlnD8V2bQXJEbXklmm9qpdKnEcCS2XR1MHka
	DrcnZ0sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18M-00000000tIz-0SJw;
	Fri, 11 Dec 2026 13:58:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18I-00000000tGZ-1E6t
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:00 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDfd3115235
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=; b=Haxr2kVn8eCdRR+G
	kFkbZS8JHtOEIbbNVu+F7BJbtYEw72gwjE9nq9gYOtjQuMiZ+/TxBp8ZL/ryQZzS
	4aGqkbjr4MzUDX3UgBqxxvSG5aC0KtgFdlEXeA6E+1cA9vYUDyTWLa/k5RSNVKYa
	3oCDkvPw/BV9XnSzP5yJznpoKux0gqqWkditAW/DIKnwHEg277su9o+qg/wYNWAO
	dZcTnkl9b/PcvrD3QT18DEt0m/xp58fcq4PAcwR4LejS5/mEZfgqceS9abSMhR65
	hcU4OM4CVhKD30RNrWXIvHzam+lNKftv5x5Nh3KmOgcXXcp9xa/iR71SuRdOkcpi
	A+YP4Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk7j2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so730366b3a.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997476; x=1797602276; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=;
        b=cYpPngMpDdDVFjV7InYeZ8einVu06FxDl5rC99nlJlHfkrZ6kOuIijWkb4/IHD+pvY
         zYIvzyDNTiGrsSN0VNYc/T6BlIt2wyvil7ljHasuLxbsNy2lAD49t7M3nfq26Pb0BOM6
         m8abpq19kYRMGQpsJSuMBvZoCIJ7NeftrJ1I8qAv+Mjtp8BD2rqyaHxPnP8OWPk3wZKA
         wDaqMz6SmgJQdld4iv78f8am5r+efXYQB8ZtwxcFbLy1PIkIRq8QVUQtyS+TVW8Jp779
         sERo/lgD83CwF3FUagRZHkCyPehPtdvHT1DUX1cGe95Bq+VsQERLnvmZfrh5rdJcQXGU
         C15A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997476; x=1797602276;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LZQbu/OAczaPacrfmvxik3/6UXjX6aynP6Q2ZC73+E=;
        b=quji8uhLPgjOywR+74qscza2GA+ZruEmYM7XgKF3bFHeI9CVzZBeIm8B2ck9+d+CV4
         JyYrBsXD9krUlTvmKbMzuUc1L9gfHMDVul1J1D7vwpsitn8J5Bi1h0PhnqweP5FHFo27
         I5r5w7JG2apUmod8jxB3xM2NhN5pM9Rt0QCxSmckeMXcsrmRoasiPD2YfAX38MC9JDZw
         BBk1J3PHaCT00+80vj58P3+QYgx0j34vb6crXx3eToTKOEkPxF0/xdekoFyMnzGirS6Q
         GXBbmC50oT8g1NBZE6YGbNCJQtuH7oXJHT3Q/hazOUAbHQnfaRzKvLfwTMkW2Az1gC96
         LsAQ==
X-Forwarded-Encrypted: i=1; AL+hErFWH4Del7IWRGuccvRafTw7VPiRcJPJ/p4PEycxswBbnjAuz87mDVz1r2z8+A4WX2AtPhvgIYI26+Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNjZ0Dq5Ul05uUturh7g+dHcgwL01e1xBjbiNUSJwX2Bcf1JQy
	N68Cy++Te+0a7l7PpNFKIy21qEBDFr/niHNklIqpptUElonz8IPwxJlX2dO9ntKcBYJMgBkCsK7
	2PomG9ns9x02hOV2ZY4l94qOpdjDAh4jOMwIh2LQiQG2ENhBvlAVP220+l2TfXzvR2XNn
X-Gm-Gg: AZFdTZcHveW9YYLc13KdyIICcFqicQ1USu8KAkOwUj5RuK+f7uSwvZK9goN2DtndxGg
	U1TgemjuZhgXZdaUGNGZT+Gt6Id1+sFyz9T1SsadU/yZesI9p/HAMvdTT247A3FtiOZ9dc2z9s7
	3cUXJ9PWRwui/ZOeMRi82K0SNlw8Z9AHgNdv9fwCFhcjqyW8lTqV7l5ZALYBPCEX4O/3cQKSoj5
	C7h++aNZ9G2z3Zvf1wz8HmAgonkp65zNDHTJP09O6vng2xRYQXPrzHel4AIZIH2+iKYI05hmARy
	b5QzQvVp97oGx8YjqhqrKA8rU4yAGf+5Wv2P0RYcSAsQ+KHLDhBIxhfxLQzHPmaBibebbmM5AiM
	Gdp3AmWTyBjMRAzYhzL41owDSfxz0hhClmokTbQwHMrMWLvgkUv9yObRsSFATvx9l4sqM/iYcpF
	1iplA=
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr2388455a91.38.1796997476153;
        Fri, 11 Dec 2026 05:57:56 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8ba8299ccmr2388432a91.38.1796997475618;
        Fri, 11 Dec 2026 05:57:55 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:55 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:37 +0530
Subject: [PATCH v4 3/5] phy: qcom: sgmii-eth: select init functions through
 match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord_ethernet_serdes-v4-3-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=5446;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=vpqBca4RnrkChQrSTHGMcVVHud5OH+3cQGIEPHymT04=;
 b=OkJDGoyfNKorO9tlyFjYGSK5zEs/Rd+ZD3ZGgqG1UuoF7JavHJAAx1Z5RzFh+cEkBXs2FzxPv
 dWtrs9ndgm8BmrfJogovmxsFMyXziIzDvDuwvZJwweNw8UPyb1t9inr
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX7G4G4gWeMavj
 g/D7WEhV31kBVyi+jKvRxRhcHu1s9QONlIQ/1zoLw5NDYoNPKer9d5zdlR0Ns4A5h0oKs3onvGD
 p9tynrXU5nz+YmBwxJSTUmn1Pq3X6zzX5gO1ajnLhpbP6rcRSc6zl/pgmnTci2Bu77B1Dmg5/1W
 qn3vw+SoIK2JSdHTjXYsvEUDtmzj7FM7SWahCWu4zJ9FLoDPkgOfeulYY1lCNW2oHDyMn4sX0z+
 UDTGYlwMFQtfrbO93j9YAZI8RlBnWA3lrrvh4ZstXQwg/A8/j63lSQUJJnE+FzMFj4ThlGQ3wE7
 bzPf4oTHqsp6kz3R0nXSatD51+KM5zTspf7ARUFkQneK4d1Ls70kfAkvP907K37NN5gqv64ETJ1
 lEoFF4dLvF0B3u2zRAfsgTWFrb8JrcIhi8urHy6ropdW9XmcZW5VpCRaaQf+IRIxIWaZDMWDwSb
 OSp2pyBvQBKCUIZ89JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXweDMzZ/Z5nSY
 X63H2gHSQ+/aOnxLI/YW1nkKXAxSSetGjb5VFBd9RfOopk2yWTFOMHohUBV0qPZ+BrPVlCCD15X
 7UsZ5L8CMSoab7OhuqIwn+6H5XX55qs=
X-Proofpoint-ORIG-GUID: xQSC-85_2ZpURSZqxaMGVk70s7DCg_ab
X-Proofpoint-GUID: xQSC-85_2ZpURSZqxaMGVk70s7DCg_ab
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0165 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=eBomPqT8FeqoaQoepuAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055759_124156_EA85A1A6 
X-CRM114-Status: GOOD (  18.03  )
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

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v4: Instead of using a temporary function pointer, check and invoke the
initializer directly.
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 87 +++++++++++++++++++++++--------
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..fd96cc861b24 100644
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
+
+	switch (data->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		if (!match_data->init_1g)
+			return -EINVAL;
+
+		match_data->init_1g(data->regmap);
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		if (!match_data->init_2p5g)
+			return -EINVAL;
+
+		match_data->init_2p5g(data->regmap);
+		break;
+	default:
+		return -EINVAL;
+	}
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
