Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8220D606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5DE9smI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nE0ngwbL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwotvCm/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Kkxt7HYOS6NoBM2nVAcpBrHaaDCSRuwtUjGZqmAM3A=; b=B5DE9smIgfcySDuBx3xH6+UxNP
	ZovfwK+zKGlbgK20uyPFrChi++O0ZrigJdGnBFK5FPr5x5wWx/dHa2rsvGs/fuCHAm9wiQb4eGeeN
	cCIe53BqWQ+0+86kdLgct92T0kl8TMQ6f6+NceHUIAyTZaP2KqqF2raQ++cM/8w5XGMDHOr/Hqzki
	Nk4IzW4trDdDLaZl48t5pyJ7qxpN9H7XL0xAIK/43AxOnbi5HeZkpJexyZF1ehrjrj4Sf2aBV+obN
	3zv1KBNSkSUirSUNOx5SGE+6dyitQ2UkQiHoE0Ga3jjcPI5c/XKrdbrMIyHH9NX6KfaKRq5/k4GrD
	BkMpsRvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18P-00000000tJz-1D3L;
	Fri, 11 Dec 2026 13:58:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18L-00000000tIO-1VgP
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:03 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCs72380337
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:58:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=; b=nE0ngwbLC9yK2XTa
	iDtkJYK4F2ybP95QyFKh5AoKMxFYcbPU+Zi2UrcygaKcU++TTS2BQnGgXdDWS2AN
	k1ZoKziAhQGKnPRgR02PUxbG9rkm6ygyM9sYEnCro+AVriqy1w60P6P7YAbDoTxj
	BShrOZC6g2a2YuL8NZhfWsIGKqEnnelWnkvaMGO3NeoDg1OL7iXh41KmagPXOWZ7
	rGQpuS3iDFUGc6hlupQixWLomAwjFzgsijf0Y6v7ShRohrMco8G6ckJgkpdRwTve
	pH7PUWAUMz9FpSGn3TUzsiAtlteVDrI5u9vgnx5g+f/6wU4z4AowgTeXdt8hCGPt
	W9n/cw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbamsh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:58:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso642512b3a.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997480; x=1797602280; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=;
        b=AwotvCm/0lyLwNp/QScmRGxZeFqyd21LE+Go6a/4XkEl+IRsYdmVePD/MQlxoNixn4
         9JY27IfPH839WexE0S8SETJ4tyBctJy7ctNjLiKKIAQOTQCatgcXweBxgQGOZYIUVKqS
         24atGIqikREEn9eVkbMsUFK5tICrwOA7qtGP9Z6JfVq3yV6XTaRo0b86ygYslbiYZFFd
         He5ugWxG6+TSFescEBFfVPLUA/3jOFEemTjr5bxInKOF6YPTV/Y/V1oU8Q119AYYpEQ2
         d1w9qticE7z6wjKhZKHgeMlZlT/wtsC0ohqwn5pxjrBtmyJVBuIbn0W17s40A2ZXT/Xj
         k5iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997480; x=1797602280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tE+QUyUUJyCCii18XoU1N9hbmcH3X7mSyclFJE2N2b8=;
        b=J8KeubylCMjzUuCLDn9e1dEPBIHMTwmb5YCUfUvX5bFfaFuTkN+7CslQzNj2+fR4Sx
         TY3Me1W/XFYqHkhQ18McZfw2tlDpd2LF98CWl9LSJF4eAj1UaOAYAPesBDTEKtbAMzNj
         aIHseWZ68/cC44vgH6DvHJfwfFBy4oKS0stPddZXG5U7F+emcVe9Hdxlkgc5XlixZZeB
         T9C9DzXSzoOdUkPqTU1+q2PKUn/Szc1bliDA9LcY7Qjyp91YKVkEVH4eNLkRJV5YZJOf
         1JRwjF1UCnSGh2VIROIvLY6KJyPj2VkWT1psEZXCKwH9Y+lFU7qGAOZQygYtjYL2b1ZI
         pmFg==
X-Forwarded-Encrypted: i=1; AL+hErFcXVl94drthEP/wj7LfoJhvVGTIzBz7/Esjq4no0kWxgL4w4uYXpNDkQaBvY4NyQvUh5ATCLjR8DM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFbGNpJca6M4unNrNHLY4npNw38mih7rtcsoZvz3u0W5wKeFrRU
	MnB3FDcyhzmPWLyEUCCpT1gfkO6ujLXrr8y7XAAHWpTqJtVmh41kPoLnpvxOOXfJENjHzslqHD7
	MyR4KQV7qISn01EuuPBlwHv5vPKkcGdRGWXxop3jrGU7Z5g7/LajpCMX1UR5szz+YKWqF
X-Gm-Gg: AZFdTZdhUw5WNjDFDzrQ5JvwV2VUf22ZZmsD1qRehuo0wzk44Y+ZLfLKKrWf+GCQPH/
	VDKeZxoJXqahPN0P7fP7tKmuVfIb375gIRdyBhk8yFl/u+/IlxywuFr7fOblS9tej2oIzVGMZHE
	P+dL2+baJiiW4H6PFsTJ5kWqcfDPPzZgpHQqzZA3dPtM93vqHyIuBqb/g174V6RGJOqrV9D4u2P
	q7UbTLZWbGzYkBah9pIDTgK+blBCCV4NJ1zL9hm0bEYth4k+1q8OnVit/CnK1EwixwPHBP3r742
	YRVwAtutoU75IzGoMAqSNJDxl//EY9Ehvlxb+x9SoDtnBAnV5ZdadCKjv90RjBIdRGsTe3H0BHr
	TXlOZGTmQf/vRCvA/7UnoTTEX0VWcewvZRuAWlLrIuFaXepyM+9KlodsRUtboEjOByor2jzI38d
	UpYF0=
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8e7c903c721mr3234393b3a.56.1796997480201;
        Fri, 11 Dec 2026 05:58:00 -0800 (PST)
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8e7c903c721mr3234371b3a.56.1796997479710;
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:38 +0530
Subject: [PATCH v4 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord_ethernet_serdes-v4-4-b33a962f5daf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=5018;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QNF4WbLzXBiSn47S8pfO4v7xB8NUFa0rdHy+Vx04sj4=;
 b=chYNmJVL6nyLlDBdWiKJafjtI7l1/OSgS28EwwAZDl8p3EdCO/8in67orgUeclsPsYoDfGeB7
 2nOSw4YVXfMBYVfrYpY/JAbBsX7zEg4KPavf3WZA7VAFcdfQ15lw8NZ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXwcBOR4eEwAO7
 YKPzbuaKy+45CQSCkeZLyuEl7LSuhI559ytnFTg1VqtlISrZc9BeaKyFVdtObxSObnRy7r0B/zX
 BO88xzc6NZRk71FPG2wW4KOtn1nMfM4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX70oH52PuDmEQ
 ef7he8T+PTxVI3SOd7RKc1k7pFMHclNle13dH2/EShoaZvFbA393gB8/vTTHWWRwfoa2Ibv2vzx
 jHfO6CxyzkyOt0+LJus2s5JzaeI3oSYS/2/bqcAxZ12Kt9RnepZc3cD98/51ToriQyUYcHEhbB2
 lA8VhPU+4ITAWuvjZWHPU4wHqcqP0jKRQmAIvmZwe3XX/+h/j9y41txdxgK8IC7ivWsSZ9vUBEI
 hdE1YTNs1fdFJJ97scl0bFEpw3A2KWButUGy4yyxZewFZTclcJNWsRiZApt90Ek+85/VmwPcPMN
 1jRF3s6iR3Z4hdrSS78wY8HQ/MaCDGWAgIQcySTCbV62n0dxquXnroawdbS7zFXcFp2/ZpoG8D4
 kY4eJrfmg3xKwQacgOwLA95s0BTn2SD8geWP75lAuXYNaHU8p2elPmDIn7Sj17IpgSxXMtPOWMj
 fkETVOl/TbyDHD/+z9A==
X-Proofpoint-ORIG-GUID: GHyUDfJhRAzzpn9wagOlbzCRVWcG00rO
X-Proofpoint-GUID: GHyUDfJhRAzzpn9wagOlbzCRVWcG00rO
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0169 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055801_422383_42BE063B 
X-CRM114-Status: GOOD (  16.17  )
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

QMP v5 and v7 use different offsets for the COM ready and common-status
registers, while the Ethernet SerDes readiness checks otherwise match.

Move the polling sequence into a helper and supply these two offsets
through match data. Populate the v5 offsets for SA8775P, preserving the
check order, masks, timeouts and error handling.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index fd96cc861b24..e1ff2df0b157 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
 	phy_interface_t interface;
 	void (*init_1g)(struct regmap *regmap);
 	void (*init_2p5g)(struct regmap *regmap);
+	u32 com_c_ready_status;
+	u32 com_cmn_status;
 };
 
 struct qcom_dwmac_sgmii_phy_data {
@@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
+static inline int
+qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
+				 unsigned int bit)
+{
+	unsigned int val;
+
+	return regmap_read_poll_timeout(regmap, reg, val,
+					val & bit, 1500, 750000);
+}
+
+static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	struct device *dev = phy->dev.parent;
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
+					     QSERDES_COM_C_READY)) {
+		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_READY)) {
+		dev_err(dev, "PCS_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_SGMIIPHY_READY)) {
+		dev_err(dev, "SGMIIPHY_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_cmn_status,
+					     QSERDES_COM_C_PLL_LOCKED)) {
+		dev_err(dev, "PLL Lock Status timed-out");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
 {
 	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
@@ -252,55 +301,16 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static inline int
-qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
-				 unsigned int bit)
-{
-	unsigned int val;
-
-	return regmap_read_poll_timeout(regmap, reg, val,
-					val & bit, 1500, 750000);
-}
-
 static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
-	struct device *dev = phy->dev.parent;
 	int ret;
 
 	ret = qcom_dwmac_sgmii_phy_init(data);
 	if (ret)
 		return ret;
 
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
-					     QSERDES_COM_C_READY)) {
-		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_READY)) {
-		dev_err(dev, "PCS_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_SGMIIPHY_READY)) {
-		dev_err(dev, "SGMIIPHY_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
-					     QSERDES_COM_C_PLL_LOCKED)) {
-		dev_err(dev, "PLL Lock Status timed-out");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return qcom_dwmac_sgmii_phy_poll_ready(phy);
 }
 
 static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
@@ -459,6 +469,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
 	.interface = PHY_INTERFACE_MODE_SGMII,
 	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
 	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+	.com_c_ready_status = QSERDES_V5_COM_C_READY_STATUS,
+	.com_cmn_status = QSERDES_V5_COM_CMN_STATUS,
 };
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
