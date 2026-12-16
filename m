Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D513B606A326
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2jOIi/Qf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVFZADNq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DK5SjlEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P4FnP1WsSIr4QX4A61Y4PdZVLeE+S4j/CX8kSQUT+Yk=; b=2jOIi/QfOunr7n2F02XVvUdWIo
	zRTpQ/ZoVpqp8mxN7g0t0FHLmbhNQ4zwyArFDkFfu9YgHs3aMtK8pNcWlC8RXsnAwcGeXcSCjFwqF
	x8YOPi8RAA94goihrMv2fs4NBOvOyfU9G8n9ccGbhsPfjRhAx93W9AKa7OcVfFbvCmiu6Gi7XEomE
	cLmI5r6u8zyv+2PvQp3GiEE6hXojeQIMZtTATMmETFf4mEb2QERumR8e0KBsrLtFlkt5lB6v3z8bi
	cgXjHaPrvCPyy+E1xbKSuu/spItO/TmnqdYX13efRv0+M6nrAsJKWLTLFBqFl5V+RS9uyZblU+pQb
	FEpbT1vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr9-0000000BwWY-21RP;
	Wed, 16 Dec 2026 00:26:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr6-0000000BwVP-3aek
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:54 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGusj1462261
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=; b=nVFZADNq2I4/6/Tb
	QpcFPNARolTGbwwHEtWp3t59UuiLLqMWjle8jLEgW8LWpdVkQUwujLSbUHEwltw7
	Xmu8hwY20O5nfTjBXSZ++oZ8K2O50baspBQ+mAy+PVK2RdLumkNT2T2/Khevq7+v
	4LEU8q74364ZqQyumNsd3mobhxuBcaftzQIO1eebSCf0R6qaIxrjlG+yF8CMVDjX
	JHECGQ9Ko8R/yyGqaLvdWz5hKYcQwtiXnsYWL1kkF0PktIyN4cAPWhK7A5DMh2iS
	IWuSEqj1gqQGv/YohRjl5ZUnlopWCClicZejAS1hag6d+7VMM4iXHzlTL5fdfGVN
	8lefHg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:52 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ad74fdeso26598976d6.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380811; x=1797985611; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=;
        b=DK5SjlEdK05Oc/wvqtyxjU+i7580Cbm+Q5GzKJUBL//zysJY+DNi5+uQ4aaLxB1rM0
         wSUtjcZyf4ZuGl6+7q9ir5ikhvuZ2OL9PbY9KnKrQ3qKwnFdrDqwmfPeoSDxeA/xf89y
         KGmNw3qewlRymLOYnJZiyJQhd1IgOntQHKqb0L2BnhU63lHROx52cKf60706K/Vi6vlG
         AGLxrCoL7uKFBMoQmMZAccG15mhqx36MmFr0EyFdcFwMkJ4EwqyU/DGSMQiNfLc0Yx8m
         g2S/ctLQ4+/3b9+PONROoFPKLuVvCT5PfsTd+erD1o/XGWH7Mr5X7mR/WOHECcasX13x
         SrWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380811; x=1797985611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrzCQVFlQBhARdfObBfFY1k1mkpDf79Y8SBRdxb94Lw=;
        b=nYnKJN0TQoeceXfv2/oUObzflTvwQr0pvhz5Iokpyu9v4KRR+xdkolboQpMfVurtou
         aToG4dcR0WveQGeK3Odzgsw+8vf1CFDj/ec9u7AR82mrVs49RbbK0oc7e2oscszNrZ7p
         ssa68P+zFYK5JtrzmEZBYmemHmRtPW7JN1q+zv1GNCrQ2/3OOWNXzWG0CSiz0HLOxcaE
         IEh98uJ/CjQTIVWdGXls4KrlsB437GfADpykZhGxy5Ggh4ntBWQZZ2iw3YtO/wmwmjff
         2601ek6+iOVeSNK+hhutHNyr/BsgdtsuU4Atwu6/S8JE9e8ztNmx110J6bg3ioMKFuIR
         X2zQ==
X-Forwarded-Encrypted: i=1; AL+hErHvma/hgqmzW5Og/kAX+KH8hHXaksOzQTsNTsflgCO6uLSf4uN9WSuiQ7J8lwdJ7zmrJU5865AyeQ0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGzcD6SdXSK4WLqp8/8AfB9aCu6ohO0OPeQoYiRzn6aTx99VULA
	G2RAUrD+Zk+7SJ3L4wPlyI5sn3cAlUFSTYWzpMfrEfWEGvBoYKY+b71NbWwxSofX1O05e8ZVF/4
	zVGt6lZ2uhesqm6Uu4e+LWQlLPAPO1gQ6F+pnWd0wkAUdqDsG1i9TeAg/26jEBBYYfTNW
X-Gm-Gg: AZFdTZfUhQKVdflvFJ1QzyBeptfAlpMCSalYEiqib+Qi2BDfCe1VIRvqWx1pu2NoGNS
	uwDgzv5OmyTkRf68S1KgF/DCEzhq+rfXslrtaXMjvP+fiAu1aBRRsC//E8rEt1HDw8O5ItDF5I1
	QFsW81R5B95yDWp7ah4dJOgIwd+UnvN+SY3ewRLb2hL/11wHKFQ5ZjtxqByPf8qmItsNdixPAkQ
	i/oS37SnktEDMJJIJWYECanc4fXdu9DF1RXNWODBfDeOBrA4Izs0jBndIfTsZsomSU36SSbyOxk
	T2+7gsSrPGkRbMahoRxcCB965X9sxgl/LdbJWdvxY8vJPkuLfeXX6CH/+AhDztgVRFjdxdeD4cj
	4cdCs4s6XuFH/KAR3JOyiSj4kj6yxE5XyR3G7zjkO0WB0yh4k7Qk8tub18cuAy2hVVyK9/5etMN
	bL4Kq3Lvi803naxXdQtclSoDSGYEBucrW0rYg6g6bnQQNCJvbh2WnihAXWjLUi7fzGzQIIZlj9
X-Received: by 2002:a05:622b:3d1:b0:560:2ded:9dde with SMTP id d75a77b69052e-5603fe3a2a3mr5223701cf.22.1797380811162;
        Tue, 15 Dec 2026 16:26:51 -0800 (PST)
X-Received: by 2002:a05:622b:3d1:b0:560:2ded:9dde with SMTP id d75a77b69052e-5603fe3a2a3mr5223261cf.22.1797380810455;
        Tue, 15 Dec 2026 16:26:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:21 +0200
Subject: [PATCH v3 14/18] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nAVxHYXlRUdaLrSMIl21TdJx1vRPB3FuFo8uX7W7Nig=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqsCT0Qe4ZhQw2zReWBT8AlrfroN3vtl45xO
 fULg6U3kUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarAAKCRCLPIo+Aiko
 1cnqB/9nl/EAhcZBrlXaus3ULTGflb04UCnPzJWVjd9K5JWY0YOYolVtXpyutyNujkX6ajiLwxo
 ZcOfWNoOfrF6o1vDBsIXg3pRw6NLyRDb4UgpTG9NnrYMiOMGFlIwtULHS2pVssoWmY6U+N0X4ui
 FOweLfJsyGH8g57q6sHWguxlQBuF/VuLtAY5M10aAO82+L7D/9qv5VzN+mazjN0CbeACo1Lnuud
 xJCyf68IQD+6TlGZqnpUfKJqcrzUEKE/FDIHuKU0kBs8g02SHnrd7c67FfX8mcpHDVg8c2+krsQ
 3/pwueqPZUqxFJR6ex8Ca7C80rYxYqpFTefQTpDbe5yf0oqY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6QWeqLHtUW+r
 A5Z40/ojV+rM1B8mFsrBOmS/usoWaiFJinJWW6GH7XNQaMKyHbYs5T/ZM64kyUrnc/tOJ/jrgKM
 mhGeWsGXpWxXYNBTLEYTZbNnb7i+LLY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7nAqTgfpJqty
 C07sRhdBpFCmh7p2wP3NNrwbqTK1mnRQ96tmaTb0PRkhehaSLr9yLCVYy0u5896QcCgZ3sERhm0
 olGaIYHY69GZSoWL7bWx0IikhcGVfcCKrncqWnpWA2FUfztIUeOoZpIfxfBoHbMVh5PbbCycPmn
 M0ipMtYAb33WEoDxTlZs/3j2/Zawp0n7TYBXVyQbo+5lDhWGiTkpL/uB4B8+NIMchToS13zgGuW
 nbf2jMizm7t1jtnAVw0Wlv+uIfKSENWi5FTcjVENFE7UZxCC7Grrh6PQMT+4R6h9fNgD5HhLoJ8
 QIT6CSZ3mUzKYozuSNryxGtPmi3E2cyEBFnpm0rs/+hO01xj88sEToxrXlCFEEkTq97aHFgIuoz
 hupDanRq2xl721wSmqgWvB05ENa0s5rmMgrHdusWlYTVijFnksdXNRqiA+CAzZ/3RkBVYhtLI+6
 ctJTycDvvTJkYhXUaqQ==
X-Proofpoint-ORIG-GUID: 1IFZ9O5RdFrNYvKx9_hLFGQ1J7rEYrol
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21dacc cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=tX19C6wS6ul0tIveOTcA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: 1IFZ9O5RdFrNYvKx9_hLFGQ1J7rEYrol
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162652_924771_B7E88DB9 
X-CRM114-Status: GOOD (  18.32  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 52 ++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 762bd114c174..8abe8fef4401 100644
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
@@ -123,6 +114,9 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
 };
 
 struct usb_phy {
@@ -443,7 +437,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -454,7 +448,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -468,18 +462,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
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
 
@@ -515,6 +510,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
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
+	.clk_rate = 125000000,
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -524,6 +536,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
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
