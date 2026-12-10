Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C9606A325
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivYNoat3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kYy/qDb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4Q6Cdk4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=574JBtZD5t/FpoePYPLNSgoIySaqqqFIN+LamvwVBGw=; b=ivYNoat3AoDzKmZGK5M1Et+2o1
	bl6zaLIs4sROwcXMs/OA/lZhl1GcZZ6DkCCFTZm6VDgGQxDTsK10mcWqSkVpemvcq0ihGluMZXFkY
	gDb8EbHGRC0N8RELt2WfPKado8qsVoJhGaDc4AL3kidsI4GMeBhAUJXEHE0LX4CXctpc71bIwsGKr
	vRevZgVYkEhMRVspKvlSNGkhp0F7b0Qv1v1Wk1eTkbF6rp0uPhehoCpKJist8+KjjnBFhPBcuVjn5
	eSgsQDPh9cBEF9ohIleAVdW2+bBEY9OWWUh0xMVg/PJHcuO9kFIWVKpRO0OapHv76HP1aDRIM4V8E
	gRfJxfIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOP-0000000FGy0-3Kpz;
	Thu, 10 Dec 2026 13:41:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOL-0000000FGwl-4By7
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:41:03 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7qKKN513613
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=; b=kYy/qDb3Fdp8rSeD
	toZ0RvJCM66ErdSL8K/z7JLwk5ltEihXZd8XIXIPVzGfS5qvzDAqmmvU7AdNE0P9
	EO6wDbzlSqY/WrqPMADllW0utTNnn2uX8JT9EwlyRIpGKWhmVkdOdhxdw/303v7b
	3HC7tZQurTkTOtNofhmwLrPrfSMY3Eujb3eeqv9Yum/KHJMiBSDvdfJ/81+FuZaA
	s5fm+KcaCnSQP4m2u1lvmAgqIYEyALMTI2Ul1UIRD2pytbAwZeLzhvHK+KrXg3S/
	y2MQuuvb0/2CZDIIMAF2uUoiP9p8QRS1NRlbfAcQ8ut265vOPAVkyfgy4tFk223h
	5gohgg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3ym3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:41:00 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso23791235ad.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910060; x=1797514860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=P4Q6Cdk47fe+c0moUFkhGqf6ll94e6TtTV0hkolAq5MDzNo1+7GmLssrTM7B4bWjnD
         upc1L2UMjJGc6NFvHhfHfpOskOH8Eztt5RrE3oRw2CRC/4kYmbcGU3A41o3GXIT8xg7+
         TpRiTht+uahMokn4Cc9nVkYOREVj6XUss6+QrAKKUCyEjk08BFeYLRhptrrj8VkrIPw5
         jnQx04ezn9ztrHBe2HZ9yDj3BkW9UbLaUEHDdLfZaDIPIMTOfMLwrFDeYCKC9YOnzPQW
         LIX3wkl3jZIYiP4J0nvJ4qJu3Gv7K9ip2JckOLePRDnlyANAs3QRjTBYpHnyN6i9XFSP
         WTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910060; x=1797514860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TliiuwHFy3YZkxhwEhACmqeXcSvm2q/JgxWb/wU9FkE=;
        b=04gi5SbfZ4Xfotp8dt5pyP+WrpqWw4hiMA02vfRUx5W/M5HLVPSLtrPHqRK90/hHLt
         I6vmB8KpZNyF1+nBjnL1w87YnGfLNfguX5+im7gzjaga8clE6rq1n9ltDdY/tTWiHo4g
         CVVELYD7eAOrlc+0YUnAfB70nmQ4HslcoBZpFQ2svgtwpPu03Ygetcn7rwf2cOSSk6Hs
         Q3JwI+2yf58yuM0aSuUvaMDIntEZ6c2/9+DncwgtJsP9NG2GJVf9avoIaFmaIDoOASYP
         kNCNxPeqOzYQdbOq/Q3y8SK99Sthi57+B6CFeXtixdWOQoTyuQATeb5l+ya4x/hwJ5dW
         fEfw==
X-Forwarded-Encrypted: i=1; AL+hErGn8nkPmZ9KRXUHLw+QZpfowt55msWYGjbYWCcA7UF+xBdskFtKz5yF4fa5QjxiBg+gc/EDtp8QOb0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGgkNVGshnF9N2GWb9eCoXzA9bVmGoSkWqCfYaVYz6dGLfIRdFh
	U3kamE96lhnO3IUjZeUtBUobeAVpviQ+cP69AYl4cXNFiMam97H+ck3vQUSK3n35CIYklp7bzfZ
	fY4ogwDoP60+HS7ixbV/5AG1kj4pgz9nyEFONE2vMmbZSdasBbneyIgHPeW5oksWWEkuZ
X-Gm-Gg: AZFdTZfFRMmfA4wTk1APRp8szWjpzvHqBm0y5o0/257hkB3JLSNE99ZXOKyxhhIuOqP
	gP4YUNWsIm8YYXh7V+tutgdka/LP9uiYXpt10zgrFu2gkJ9F/Y9QaNz08lD8AvmV7+EG0PYPodX
	Ea3IaFfVPVyY1T0mIpuEIQQBql55mWWSXUfEMzhTQ5aVLYrZ3fm60OYa0+jv7tz8a2XLRRlvisL
	sDpipqSYxsum6LvJTS6CKa+RS1XAjs4nlF5iho+ETdC3RRmQ/H+wNIk1Onhke1e17WT3UGHJdxv
	bYfNq9mlEd99hivK4SgkUZhVfHm7nG1PNhx/EuN5VcR1znb5ep7NQ0nXUa8s1Rw30LWFC3dN4Sq
	P4HFXVQPuF0R+8255mU2bPPJldNzZFEkozC5mjhwGjHtSIR/A/qxKdt+EmP+Gr/zUW/PfmrEHAr
	YxVA==
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644915ad.53.1796910059492;
        Thu, 10 Dec 2026 05:40:59 -0800 (PST)
X-Received: by 2002:a17:903:1b2d:b0:2f1:8f60:3b88 with SMTP id d9443c01a7336-2f42c572a21mr63644615ad.53.1796910058913;
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:26 +0530
Subject: [PATCH v3 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-nord_ethernet_serdes-v3-4-ea7a25e2b89a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=5018;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QixMl2RggNNO6wBkOO9U8yu4zZ7Xiwn0CDfRi1fEUIk=;
 b=cDs5kRWIzLRzfHcL87Bqo6BQDhXxarPZbK0ssOqTIRhammcRP95vkIV0Px/Ed0VrOw9F/+aZu
 OmWdVXcTMxLBQsbR7Un/wCyRHS76emxZG0XJEJaD2NhKNKfAa/taleU
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: MpUIUweNSTSMe_YF-AofwuerjiKyMOgz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXz7Sn/YYiAF4z
 ON4McJZGjAWN5AVnW7Ycf+9T7ScS75q5m4qCo4d5vEvxCZA0/WHK2WV7hfeB5o6w2petaCM6PYB
 avzF95Q24z4WH3NAaWarVIaDv1w/D9g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX+ArejfC3gyDG
 n5Gce9kWkTnwHMxWAj1o56ZjP3Fb0996oV4RwskPLB3cnIvGXxosYUT8uLHcS7UpWKc3fDjvy0z
 hjB5WUrt06V1U2x5oAScPjjmsioTI+euCiBomwqq7RCD8YIVPQtCMHMzqjnzwnZh+P3GZsilXjl
 crMl9QowAZ6NH8d0ho0QyREnWfZWAJm8ugJ7yV83NAe4fAU2JurqbQKEqrcPIELA4mVP6Q7rFYr
 edHLgLbeAIN5cTZQgx++XPR96AkRzupxlVyrKQ8il/o8yEOImG9psN8Vervzx0jyNVShLWcFIds
 +vNf8q5RdUMnjFbkmvhKEZS1vH0XdJAjQeWrK9VzpTKjJJum0Z+ojspZBKjeKqaoJbETvOsDsYQ
 qTL5Q6SSifSzDszmGzIh4VgY+kyGLkOqZbLfrQa8ZxJmGf7o2OvCUosAIBZWxmivafwMLXZCIhK
 z0cp3HoBahju7jfpAmg==
X-Proofpoint-ORIG-GUID: MpUIUweNSTSMe_YF-AofwuerjiKyMOgz
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1aabec cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054102_371429_1456A2D6 
X-CRM114-Status: GOOD (  16.40  )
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
index ca63e0f5e2ef..bfa379b54269 100644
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
