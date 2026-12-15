Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C983606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BRnNo33m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvrLNsPU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FugJjd3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aG2vSYR7Tx4wn87KsTtn0q1l7s6Uy1bQntXa8v/Ypgc=; b=BRnNo33m9Fb0DFD4bHymAGBjhQ
	OwG8E8GVf5ynbVv2tq2MJa5u+FEI8N52bjLemR7DTlaJUYhfH4agmI4Z0E0//s0lW6lq2qOEpSGXQ
	ndrdOP+0cLWwrq+C2+61oWIfyC9kvMeF5qulTlxW/TCInhbi53dqj2r/9pCWaeHcKfxOtDCatAdHJ
	jOvMuwSqTDMU/WP2tQ8SccdJ8KouqsrX884fgl7+qp6Jpu5fHxaB8benqEnd8S/hVHphVgfR5Uqf9
	X1SY64QgSqK3O5PefBIBZib23D/m6Cj2rq0hhfhkpz8SYzq535TvMDukzMKoAS5mUF7yrhPfU5KoT
	uURlhXxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7j-0000000BFd4-3y7Y;
	Tue, 15 Dec 2026 17:15:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7U-0000000BFZp-0XvD
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:23 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw9Ji888912
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=; b=hvrLNsPUPsLqZs63
	/Ubfr/MPpq7xqtVUweQkrABsjMxhsjE2jVlqJNFM5okDO+/v/MNp/lMTj3XzZe5D
	VmESeld5yp/g1bE63fC/zphYB+EwxWehV7dMrGAz1yep3jDbf1rnFhaIkIPKiE0q
	KGunzntbiT2kHGCDcKRmN4Myu1EYpay2YD5AO700KV1wiZoVF/Nuhr0z1pxxuA/b
	+Avyr/AAry9H7FgACSUKDWiIM2SFgiRQRBoZ5a//CbJuWf3whmVzrglGY4feNMFl
	PFdfewzVhpawLuP7/IMQxtxA6Amgq92FKuH5Ue5PN8eZps14olEFQpWEVxYtG9s7
	YTkbOw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48b1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602505b32aso9833971cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354919; x=1797959719; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=FugJjd3TZvUKDca16SlfR4T4agfWrwn/MsA7Q6taVh8/KvgNiIvgdxSFs4uyoUo8DK
         rvZN7990ZlZQfVWwN7dzdZYGyUSc7Ej5pSVB6boy+kGKuxakTBu0kpnExxHfNm/CwHJ2
         2ebGrVYgZgpleBMlLeqXIISmNKsmQ1Oxh8Rd2UKwU8GOJRlZxs325BPgHsdexkXk6Myn
         1n5r0ZW7ZaEdHKjFZ6r7qWO91P5p+M+DQbygz9RXuD2NnxH0/brkQhy/+6ehK9GckzF5
         w58hB6C/R6w3qfdi0LNRol6aILPdL7PZmvwEZWCJZM28GaAbDPWotVHL4a/JopvJ9bBr
         qOFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354919; x=1797959719;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=eyFhfee0BMqIKbfDxzBDx1zzbURFvy5YHJuCGI6V7lzASuR3UKnpRkrWZDAaQwi0JC
         EWTznv6d/OwPn4yExwPD1jARTn/gL1NblyiCsU45XWurwRthqgJ02mFDjgGRWXazmSwK
         WJ8jDBrYtWe5CZuW2DJbnNF9Sitwl1XhfLdFYkIUA2TShxiZ6M6bNSt6c51wyJPhFj8d
         5miKGqud4dPkX0h1Q6C0hiU9/4kDo4VtbQTXIXV6OMbmVDNUfFiiiCNuTWxM+6AyOMp+
         F+wD0dL5f6e6agBg2Tl+yP8JG6ZcpYpyaRx4AL2myR1Ff2QDmOfcyDPb2zFa/2t3dDdH
         ZSpQ==
X-Forwarded-Encrypted: i=1; AL+hErGDFUU18hFyr/zqkad1T8KFwBgz3kM7sykMgnmj9Rl6JiiPZnr1vpGZSsFr0wPRE3pCyugaz2P4dHU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFDKmbG48XG0nGgr++7QjekYYdoFTm/iuVte1/jGSTSQdsHfkc9
	tCy2fgeSSum2UrfcfSgMYdWrVEuSnVzIHpE6YhPR5pzo98bLWEB8fl4i3ECXp9KE7gAruxWkyEe
	MubMeBUw2PkRj4C2V8Y+UdmkzJaGV6pkYWGwvMVD+7Y+FF7z8PNtVsnvDbxEfjZKx2Bk5
X-Gm-Gg: AZFdTZc8y6E8uJPtUu7UA4lpVlsk7oZGfYArHAQbT8V6k6ZAqzha/XmhULco8z4Ypw5
	1x56PzAnMp98xG9Wlr4YbAf4nkKQVIeujvuikCbYHYbLkcHLThW5TfOBrJ2sXAaptrb7Rm+Wx2q
	lqZ235mKmyqxpJIWHfOc1w5nO3dVTRbJttKv9xh/YAac8FbG1+CC5ePBVfjmfcELQzyys/NbhXT
	RqGIQkCedpKj8wPo+L+DPC1y0tOHl+nPqGX5OzNVRdueOerXnDKzlX0W8XJ34yKap3DZKRad0Ed
	vPVwmvDh3aCppCd1cmdjiLoxXXBTwxS9ITo1uF7X4mmGI2e21VAx67Ke0uFekY2VMV6pKQVuSZ/
	MaSKaCRp5Kh+lh1hcoJKI30ugAKgb5VaE1peABM5ofQHUh8koJqaiPts7Gv9Lj+7ebAgC1az9Oy
	iVU5vzxhr4ERaDqpdfJE/FC/yzFvtX3NcgfPyZ44QoCNyoYE8QeQJIY5C2+MQeGasCq51g2lfB
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr382671cf.37.1797354916039;
        Tue, 15 Dec 2026 09:15:16 -0800 (PST)
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr381891cf.37.1797354915418;
        Tue, 15 Dec 2026 09:15:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:50 +0200
Subject: [PATCH v2 12/14] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-12-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ckHX/gVvC8DfK2DPI6Hu0QYwZKfIMbPpZxWv7vZCvW8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQd7YxT3y2sGyzUfp+4/yn9x0e+lYm28lQwHFFMdV
 qZ8c73ayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJbGvhYJhXZ9PCohPyfvPL
 iqcObDNP9Flr/1+ebTyrKiOlptBlakefQFVoSbass6zit74tKWeqhLtUnrTrae6bLvszOGF6//f
 CRefXf+oq3Xjo9fsDDnO+LDi14eIHl6QTyapGlzZNf2txsl4k9PtGr9LaSu+9Yc5L1ObdNJfive
 t5JGm/Q+sEr2VtB48vfCTjqpscZftV+nbyukv15kvkQ2oEFiZP8rRI7uddmC+z2TXR863ihZVf3
 kh/0nuUebY893758pbIZVqKHN6nSzqkpuqslklZ6dfzNiDlTMpO3kMn+c5csb2g7iQYfLHKul4u
 /pxdDrPIxdevV8Vcajxmxlat+M5G1UKg0ntKtnCRvOtVAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+cQIiqJD03RB
 Cdx1SyU29SapqPXdJddMlvzfuPkM3cRq2N55MTsSfK78HtLKNC81lw6yMG2gDpG2xfmJr4JICo0
 f1xzJ+LFsq+aEt/XGHq/9GgPU6JPBz8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4A9kxOWpSLW5
 Xse/20kxXt4EMZ9zLzJYvrGMvlJL+81ETutePDrgHtXs0xD/dk/vWTNqiB20pDztWBPTLCMFRkh
 v6ahZ+ngtEibiBngX9XOKahhzSU2dZhzuWTquF2RLm6l0LWQ29MCBrZIk5BQkIo+bV4bv2diuDI
 KHRv+GXGaMHF41VcVkr6C8rW/VoPsq+rBa1IKtjI6n5wDKSrgwz3GhZX+zmz7URQhpZIhUB+gQO
 I935IdbXvAvOZ/OchORX+mJPrIjbOK86YskN2ltF7wIkq21Dr+57l+pZ6J+/pbnXDH/05a4rHYi
 cNpmhCeWsgTU8Ez5jW+C+pxYGpZ50MsAfLjBkvrgGuBdAHT1qu53GCGvUVIed0pKGXVEwY9tios
 JoRqWdzH6DQFHd+cL5KkwvRE5u22pDVVVT9OLMhSU09/Bhh1hCOP/IpUw3KfoysBt0NQyZzm8y4
 5dJz1LhzuY7UDYY+mcQ==
X-Proofpoint-ORIG-GUID: A3wXU9PvoHeLFH3CUd7t9-US-zRsTKo8
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2175a7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=tX19C6wS6ul0tIveOTcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: A3wXU9PvoHeLFH3CUd7t9-US-zRsTKo8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091522_758599_B21EC90E 
X-CRM114-Status: GOOD (  18.49  )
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
index 5e1a7cae5cb3..91d85c02a79f 100644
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
@@ -420,7 +414,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -431,7 +425,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -445,18 +439,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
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
 
@@ -516,6 +511,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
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
@@ -525,6 +537,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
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
