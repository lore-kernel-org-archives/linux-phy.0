Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A806606A322
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 19:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CdIsF3vF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aYRyqP6h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XKhGrQbJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MgG3asHOrYTJqrOF3zafbDvVz5Z+CHDMuY4cPNAL95Q=; b=CdIsF3vFjZJUTnA+6YhBvYSQsQ
	CU9nczHv4piNf6ngXDzC4vgb53KD6ZLAQwu/EDVTPvHunzSNCcZjRtuUS5j+z3dTqEuO24r5ZxMa+
	rHg8qvS4nSWICj4kKtg3LCXe3XcrnlHys79aW2GGUYIRolBSivt47u2eLMvWUL94+26rkJqQuopBE
	+Puh3otaD2yJmhAYZwWYGmnvKfSzvq2j7a994NTFUVJz0Px1x2nTqLdtwjbziqkINSJz1NlVQ5RCW
	g1PMp0GXo03EuZVomeJTCWx1/IRFIT0H/IKbNb2ZwlaPYc5QF6MvGt3awx3UAzesD2MJL3WHpDWyg
	9/Hslj0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU19-00000009Hnj-1W6G;
	Tue, 01 Dec 2026 19:59:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU15-00000009Hmm-1U5S
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 19:59:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JelWO3566395
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 19:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=; b=aYRyqP6hluwdAmX7
	4RrPwLSVM3miMYyBK11lRO78vQ4Kikckf7/Jaz2RFuM8YF5VPGVYXGmLowhDNheV
	E0tvd0BpmGHcM7t2/Pqw6u8eYcPzwozTmatG/+kOUbhY6xPEne6C+HToq/FN4qF6
	8uoFinB2vSqJ2hLU8mk3skL0drR79ZzavV5qa0ipka7ZoQulUZOva4Tc0OgA6W/1
	O5GavcHV3rQTM6BBZv/miEJn5oUHQGpSQ7JPDK+tW+PnHFhXSmzsnJTkWPBN6cTb
	PrLD6MmlYQ+vR2aQ8lw8AAZp4Kb14dsNTHkt+gw6e98RWsVUFMJA15MpjPwaF5ux
	7srV3g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky82j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 19:59:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so17756643eec.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155194; x=1796759994; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=;
        b=XKhGrQbJMiSh7QQ50QazgnktGQI0+7jEipsKpKsu3qnoUnU3hUrxpITSZIV5hPMgNw
         NONPLaMEU9C7oaG+dSwvRJM4KCCzMDO4wqarHClGvavfTALPJUmyQ2fgZUl9HLAIhkYD
         gv1x5HYkyRfGJBWdECcrh00vhMnt19FowoY9jtTKUe9VQz7Cmpv8TnFJy9uyQAKA1M15
         EJo104mHxXE9opt/p9k8JKa2aJDTyVKlF735YkbEPsd4F03Mg/9dF2JA9l7V+rjDT3+U
         c26lYG4N5Z0D37A9kwc14MPzOMWXDNe642Oev8j4qCcI/+wN8AhUmkcw5lDL0bcXeNkP
         Fu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155194; x=1796759994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imb1tfh0OUKLRlYwp5rqeGH4CeeP0TIg+8gpvaN6K04=;
        b=zketX5Abf3iEIBdDva5VXBywUi5qSjYPL4r++5wUuBTdPiTM9Mg6JCPVB1HPDuIeFQ
         9HP3qeCDTnyLMbEok1IDhtk26XFK0S91bATCIa9hqMzWrlmSbp/bdyKL7a2O4HFsdeWC
         RjCE2kwpA449d4CJGNXf3kn/7drpYUrQaZ/M67WF9uPC80KQq+JTKdpYGQaQqoca6V/m
         OqJOYvET6KhFqK9DYxePBpqonwHPV33xlrRhh6ZeyUACZFLV7KisfgJSu/KGpDbqgxBD
         XBPSE6KYNaZAQL9OFrTZ6l/7dcP0NCZkyXqiynLskf7Qc9ZEo1lYDN2HXFxCxPYnsXLn
         NXDQ==
X-Forwarded-Encrypted: i=1; AL+hErFt2HxM+RCWRCZKMYBvxHpWqTXjeoxfuwqWyuPx+Vu89hjFL2Uz6WFXJo1nTntjoHVjcDlYEKGAHo4=@lists.infradead.org
X-Gm-Message-State: APuU4Z/lO8ThtkVx9dkXtfd8KbqfvWhQWjnPH64LHhEYXwknkWjKorIQ
	Kd62T5Dqtxe6gBHRhiglbDkpS2bUuPc1yrsvBc9iD06GNaQMS91tw4S5a31neQ9XtrCRxDz4zfu
	fKWkyThBe6kO8XI5LYQ1ZYCCs3efwgqYE4WE+P0r5YYD19fKwYFRoVZBcaWOttvTtzEfR
X-Gm-Gg: AZFdTZcZrtQP7ouo9VwfEOerccR0wDxksMUEWh8YIelzMrslH9919nRYq8U01NV97CX
	UPIRiZxeBKDBxkzZ+LSH4FEO9gbeaqc4V0mqyEMBkeVw5skDWHnwr+UPUquYI2fLkwcogYz0zLq
	aSQjVefO1BsaNvXHhEoi3Z8oVGDhbKlcz86Z5Bin+VHnjWoZZPLCWcXfjWMiK73/1ddWscr+9J+
	ec9edtQESo88VxdnbJmZqSY+1SHZqAwIHzlwuFruL2l7PuLsmN1H59F9SImhmXA/sQCpoqkRExc
	mAJuDwFIidtIcVE2dJ6Mqh3lIYRoX4mkJ5Uxg5ZimBkdPJ7eLClAZlAiyezy7f7RcgvJXlcetaQ
	Tth32bqI+bz8dm6VWFwao/2+/ixxZxuhwhoXeBSgqcmZiPJbdL9Ic+YZhvzu7ekrcKwxm8Aw+91
	tbB/E=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr33407119eec.37.1796155193936;
        Tue, 01 Dec 2026 11:59:53 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr33407089eec.37.1796155193166;
        Tue, 01 Dec 2026 11:59:53 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:52 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:13 +0530
Subject: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions through
 match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=4905;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=pM21n7sqz5+SF2+niEtYxvBOPg2Uuhq79Q26Q281xhY=;
 b=k10I/Vb0E3wJTdCM2c4Fp8PfX4+nGWnoVnDCc8ueEZGzz/ceFldEjeDNUj2ucNYk8VePlLglW
 fjdnGz98NfJDpDtAxSM9HwtHaWJ2BWABRz4svGL0ArO03c0R4lwN9uo
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f273a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=WVwNEp7YhU07apHQcCgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX+gVKezNvn7VF
 6z3SIhP3CRJXmbQK6y1mK+nwS8I0qGp2y0KMDlLMsU5dorSfSSQnZdt505KzsbMjasq8O03G6lq
 lIJJ6I8PlOk7aOWK9aefnUgfgftq4DU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX8n2zuiO1kaJF
 Pi4o56HCJ1PkkZiEzT5XqE2jvLcOIKoK/dyVdVSKveZ64aEiXl9egKv8szkZvRu390Lt1z0hzZ3
 ZnxHDOdszz6vklx6j1Dz0aafWPBQMiaKoZEGT81zk36ex1Y+aoJNVlr5jBVCRN8K3SfQkd3RURJ
 iUsWr6ldCTHjAhYpCtNZ6SRy/y8dNOJs050Zp/kNOasb/wGuFQRC3vwEzdZfrWjSfSBH796fhP3
 A4NPVG7rujOehF9E+ynlv4aas6UlqLDLg6hyvexoz7Hi+Lw6Ag3UlyNHlbMN2k4i7CPpBJ0y6uk
 QUQJXLCjmlqLnWfg4KxD2/wmsEmr6mIiMPSGpwD2IXQ3s4T5xd6noGW1rEG1H0fXRLqBksCLHAl
 ozKXMSYTvnQ7Mn12wvferge0xqJvOpQHx+b/tY0I4ba90RYaFB2c1TKfWxrQ1sU+4M2+d81/MMQ
 OU9oZU2ybxiTThpwK3Q==
X-Proofpoint-ORIG-GUID: OYUfD5r03ochbuPRHu7iBLpM4LxThzgR
X-Proofpoint-GUID: OYUfD5r03ochbuPRHu7iBLpM4LxThzgR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115957_701461_839E5BDA 
X-CRM114-Status: GOOD (  16.77  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current initialization sequences use QMP v5 registers. Adding
support for a new SerDes generation requires selecting its sequences by
the compatible.

Store the initial interface and per-rate initializer callbacks in match
data. Use a selector for validation and calibration, rejecting modes
without an initializer before accessing registers. This also protects
calibration invoked directly or through power-on.

Populate the existing SGMII/1000BASE-X and 2500BASE-X initializers for
SA8775P and retain SGMII as its initial interface. Register programming
and readiness checks are unchanged.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 76 ++++++++++++++++++++++---------
 1 file changed, 55 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 196e9f057387..25e49f2b6824 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -34,13 +34,42 @@ static const struct regulator_bulk_data qcom_dwmac_sgmii_phy_vregs[] = {
 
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
 
+static int
+qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
+				 int submode, void (**init)(struct regmap *regmap))
+{
+	switch (submode) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_1000BASEX:
+		/* 1.25 Gbaud */
+		*init = match_data->init_1g;
+		break;
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 3.125 Gbaud */
+		*init = match_data->init_2p5g;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return *init ? 0 : -EINVAL;
+}
+
 static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
@@ -231,20 +260,14 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
 	struct device *dev = phy->dev.parent;
+	void (*init)(struct regmap *regmap);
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
+	ret = qcom_dwmac_sgmii_phy_select_init(data->match_data, data->interface, &init);
+	if (ret)
+		return ret;
+
+	init(data->regmap);
 
 	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
 					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
@@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
 					 int submode,
 					 union phy_configure_opts *opts)
 {
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	void (*init)(struct regmap *regmap);
+
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
 
-	if (submode == PHY_INTERFACE_MODE_SGMII ||
-	    submode == PHY_INTERFACE_MODE_1000BASEX ||
-	    submode == PHY_INTERFACE_MODE_2500BASEX)
-		return 0;
-
-	return -EINVAL;
+	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &init);
 }
 
 static int qcom_dwmac_sgmii_phy_set_mode(struct phy *phy, enum phy_mode mode,
@@ -385,7 +406,11 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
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
@@ -419,8 +444,17 @@ static int qcom_dwmac_sgmii_phy_probe(struct platform_device *pdev)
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
