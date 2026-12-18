Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2187606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aykf6UbG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcWsE+5o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RpPq5uBB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oGeZ28S+zSihVRlPQcGsJXNRIF6Hzw9F7jo3mL9hCYc=; b=Aykf6UbGfCUhrEqPwL34V/PoxV
	3gP+cUYtgbrIC3jlHMzMRwnKyZ7GsfkOzkesWpp/x3fWlBgHQI91j1dQgIQEhrVxgjVO4CKVLzX1d
	TiXlyHqpN4XMRalK9ttJjkSb5F+8KAv4V0FVGr3bG5vQSwEku5Bd1XxzgWozsXHPzSJNbNnlKqdu0
	C5VqRGiyliL35EPNPf092I/Gu+x0iYq0rM2lYm/xO91A2kzFp3H+sJIQ7mhFDsl1Jd/t2KNq8dGxY
	BBiEDjadIHLyJkbW+QrYMxOFktr8VLjlbObwZs3rH6WTdbY+CLJ9X7kEQvx4e4VNfmEzbsuS/fitk
	8BnXRp4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAR-00000001HvJ-2xC3;
	Fri, 18 Dec 2026 06:10:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAP-00000001Htr-0j0g
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:10 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJ2Q1305356
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=; b=hcWsE+5o8RTA6snz
	1ST6w+PBY6i1lmNY7ONMlSQl1xT8dxGw64dfi6x7K3qkRmHrRnvkfhL+k23aCTXx
	Yn15vgeCzPnB+tWzFnXPCmXOiNrmhENwEL4FA1JGGM+e7CkUfeyjweotVxToS37M
	eZ/rOFLgBDykgA3nTS6LoOmU2ZoWWHmjnrmo4c2wHtTF1jWl+zufFjdopBBlLVtu
	3GvdljSYRvwFM3TPOwxQYRW5rnqbF61pX/9EQEy+UnPLA4CjcUa7J8HrrxzmXEGR
	tNRRrSsJQfxRXTA8XtDSAK0BzxD4SSJYich7SaL4RTJbCiEjwVR99m6DgWWgatph
	ayhYFg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1471-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:08 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so28040036d6.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574207; x=1798179007; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=RpPq5uBBVT5+RWxz/iYFA2TM5J/ALu5xpjMajItc42o153ZNlm1THSydFe0QUuZjPa
         nz9cS46Ul9QthSeRCwMHGtz4viV2pJNFwgWFaM1ug50wybYTHiLdQW0gob+ebd2TvBv0
         vB+LpWmBlXqLiD8efeKHTnWk+XWevW3p7fkPirJzUuJxV4KfeqlBHV8HU6RZ7+zAQ8AW
         a2f+cv1Vs82YFBkkwrZi2Te3kVcgXBzvfwip4oD3YXP4vbpuqyubdKSo2458JAQtBxQB
         cvCTQPlocb90XW8QMDjtIkEdMefb1rrw+FoF0pdM/CPX8NIVcKOOvpkWBzIZ78sAEjcB
         sCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574207; x=1798179007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKZ3p6VdaS5wHTLuqWRQdtwzqUGONg4yV5tOjiQ94/o=;
        b=OSGEZVG1t7mCn8BFtQ25rt7Jrjywp5Hk5cCzbsQ6jlAoeI+IIts9rafGlsThujfn2U
         /b4ndZoXSjy4bh++2EZUKwoSZf91AURvXZhHwzd8BB898j1k9PKarULHlEnc0DA5/9t/
         2yOXwnqmBm+ZrDgGOtNITJIN+WYe2ADDieJNF+6PU2SPju+SETnLPTuH9WHDtkCnPu1U
         PKIWJUlDfvB1p+3N7nhmOshsVzl9FfDkgFl9CPDazaoXxeLDb0MYL4eRtgr+WJDO8/Yi
         yA3QJsqE4dWhNmBOlh80Mvuu0UzGiBEmrcMTGfYwWiJV662UmBkW4KuNIKlBDqfD3IDm
         vuQg==
X-Forwarded-Encrypted: i=1; AL+hErHeShntx9TBlr0pEVgHWY9p37452YDFfXbxwWvRHGrVLBFl4UiAyPyl5yCde9a0Wvcy5tLneOH+Z18=@lists.infradead.org
X-Gm-Message-State: AB4q+uHjyVNwDjgApQ3gjP94xVLAvuSkbOFxcglXka0eAh4DiuezJP1G
	95hrJXPahP7OxMfOcKfZdPq4mwcWKZzMV2bMr1cuKyQFLUVFnwjVaOLfvgW4VDzW1dJK8+logu8
	K8xSwh110ynFB3evDziaE4k/RDGbiqcD/Orf19BPyBxehMVOJ54c9wtGHvDoTAhljLabw
X-Gm-Gg: AZFdTZfnGSI68LrO6+faJpAfO+KaKlI6Z1sm7j1ni1XWj03UuLR3+KahNlQH2cGl2rt
	qpr/tGhkdvCOLEIw9BAStPe5Q2fbeMhTPDgUpgxr+PDhqaiNVj3sFoi3jMGxHuEkzTx9D99WIeb
	B6v+NN2NOECS81N3HSKEtSdlnNlADDKbkAvidpiXd3Fl9TsdmtsnbGSlqswUbwUaTvpGKfIkFoM
	/Sibosxc8dA84UXLlB5cGMJT5i9M3n69p3yBD3dVf4UN7K83VDYoRaRjFP1ib1bp8cGjVpMTnqo
	i7MWNLzcDZLmKgvMXS3mm6G7B5qUfSYDWHYffWQYgRPOLtTIkqcBODgXpAgFZjIZRNRaEfh4d5g
	XCmnTB+BIQI76y8ANjXDu3ltncjHwUhE/4eLsQ3bR0QUQz+Qd5OLvt0T1O8vIoBy956x6AuyQxs
	poSLaLkwNPlDL1tE8MVx1Dri++BuiN9uSJxNOUrgGRnDsn3y4BCkZ62XBOMqdgoU76r4CILUtk
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88602096d6.32.1797574207472;
        Thu, 17 Dec 2026 22:10:07 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88601736d6.32.1797574206888;
        Thu, 17 Dec 2026 22:10:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:33 +0200
Subject: [PATCH v4 12/17] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-12-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4IOo2dWdbFUjPQeoBAUy8xCm7Ydr3KyQZXy8uDNmhR4=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4i7DF1Wo5Hfq6v7ACRGPkB7YX2NVPTxZTeT
 n41hrA4s4KJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIgAKCRCLPIo+Aiko
 1QitB/jPRAsp6kSrQ5/2LJoObyisLseQEnAMijN/9dDoDM123GTwSTZ19S36PVsJn2EKPEmoXQc
 e+qlQgnjIxOB5GcmROETrDKhv5JQauYU6J8XHISsxXcFLtwJkqESGykuV1aRQUXpUomNmuLj5ND
 QuDdHqu9wBl5qn/e8AHPEJthqyGi8awoulYpgdwOfSW8CHKvC/CvtNOZk3PRqvbwzfjS75kOZJG
 6esjKlg6lTjRI5Y3+zzCeuaTUrVfmcTzyZd4AdkhyNy10KdP2aEj5eb0RwCww2yJmvMXmKMqF+Z
 ddmYi9Vz2pRCD746xaQ3zJGhGGPsc2FnoaQhSGh4cZTFs7s=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce40 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=zEc0H124mKIZqilqbD8A:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX76fi+SloqiNy
 ZgKWoZUKJKqrpEyfv/KjvD+PqstWVUhMG1PMF/9k1g5jn1GQWunh1n1OebzxBpwdaaNk/MecdtF
 Abb5ldvYJbBXCqZh+l/MNNaxV2jWIoeFKNx5hUeq/vOMHkRKkQj6IAsr0x8+8tf8iZtPEPAqrpr
 Lb59slpsgygblo5IgvTtCKHGE3YDq35s3xpu+XZd9dXM0R3LzBsP3bJcr8549/nSiLAt2JFD3bp
 4ai5psfWeEaBbeQaRaECGJ0VcptCKWTUJ+vgfDSYAJpm8mOIBxxeqUb/g1SQQCSu3n5daejWPzh
 7E7JSz9v+554yT25Yz6hNIkmMV/Z8RlDs2Mg3blu6jo6Tq/BDo0zC7XDv9XLE9UoT707UxU0aw6
 oM/cJ3Mk54xUb6KHu+s/guSefA3taEOumhN131o+beJSxVjunj5GAshEQzysbElmQmexqGG+mLW
 n+umXcYc095lVhGH6Dg==
X-Proofpoint-ORIG-GUID: E6Hb7T_F7jeClXKtuW1-G-v6__fZkgbG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxVlfjO6VblfL
 lPcNWjPKBvBHKkAejZ4A4Q3w/Yxiwst/3z9S0vEKrXXoSgqpZ8PLC44TErPmLCZkEEw9RU9V9rG
 nx4k058rzrql8PXO4pZZAz3/NPW6lcs=
X-Proofpoint-GUID: E6Hb7T_F7jeClXKtuW1-G-v6__fZkgbG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221009_235412_3DF49ECA 
X-CRM114-Status: GOOD (  21.06  )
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

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

The MSM8974 SS PHY always takes its reference from the pads, driven by
the PMIC differential XO buffer, which is described as its reference
clock. Select the pad reference from the platform data instead of from
the presence of the XO clock, and leave the reference rate alone.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 57 ++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 352b9fa29ab0..da4ce46ef61e 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -71,21 +71,12 @@
 #define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
 #define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
-
-#define PHY_PARAM_CTRL1_MASK				\
-		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
+#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(2, 0)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -123,6 +114,10 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
+	bool		ref_from_pads;
 };
 
 struct usb_phy {
@@ -381,8 +376,8 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usleep_range(2000, 2200);
 	writel(data, phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 
-	/* clear REF_PAD if we don't have XO clk */
-	if (!phy_dwc3->xo_clk)
+	/* clear REF_PAD if the reference does not come from the pads */
+	if (!phy_dwc3->xo_clk && !phy_dwc3->drvdata->ref_from_pads)
 		data &= ~SSUSB_CTRL_REF_USE_PAD;
 	else
 		data |= SSUSB_CTRL_REF_USE_PAD;
@@ -443,7 +438,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -454,7 +449,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -468,18 +463,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/*
 	 * Set the QSCRATCH PHY_PARAM_CTRL1 parameters as follows
-	 * TX_FULL_SWING [26:20] amplitude to 110
-	 * TX_DEEMPH_6DB [19:14] to 32
+	 * TX_FULL_SWING [26:20] to the TX amplitude
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_LEVEL [7:3] to 9
+	 * other fields set based on SoC version
 	 */
-	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(phy_dwc3->drvdata->tx_swing) |
 	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
+	       phy_dwc3->drvdata->param_ctrl1_val;
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
-			       PHY_PARAM_CTRL1_MASK, data);
+			       PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |
+			       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |
+			       phy_dwc3->drvdata->param_ctrl1_mask,
+			       data);
 
 	return 0;
 
@@ -514,6 +510,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.clk_rate = 125000000,
+	.tx_swing = 0x6e,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |
+			    PHY_PARAM_CTRL1_LOS_LEVEL_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, 0x20) |
+			   FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, 0x9),
+};
+
+static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
+	.ops = {
+		.init		= qcom_ipq806x_usb_ss_phy_init,
+		.exit		= qcom_ipq806x_usb_ss_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
+	.ref_from_pads = true,
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -523,6 +536,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
 	{ .compatible = "qcom,msm8974-usb-phy-hs",
 	  .data = &qcom_msm8974_usb_hs_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-ss",
+	  .data = &qcom_msm8974_usb_ss_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
