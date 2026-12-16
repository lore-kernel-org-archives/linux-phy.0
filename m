Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69630606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJGXZ5fQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=et0wC5Bg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DK0pGKMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H7EdNy/ayQVW0ZijpJU9eJWYH6z2+BvdMBO20R2bVSg=; b=yJGXZ5fQYV/5OqKLszadRm872A
	b3h+tCdmg2D94pC4UKc7aNNnU0iKiTwJcWi7UJ1km5NKWZwj4TGcpwd3SB/3WOD/jaIAarao5VVbw
	4hQVKh6Huk9NYv3BDlNhPyZvefCThvVZdRl5GPM6HGJ7+lbaGxZkecAyyIhuiosgHRGoH0xvkz82T
	m0Q1x6/CzqqLPRtiyfAMqyfpwE98eM9GD7C8bw6KJGx2tKmo2IEtcHqC34kPtcQkhBDwo5XptxF4r
	yv5zhuZWFJIcJpDuC3o6MaSxhhvkbxOYWSEjPEpGWJXHuJelopJHBIRmk9b9/3O/vaOdQ5SJzorNg
	AITVwScA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr4-0000000BwUG-0eFa;
	Wed, 16 Dec 2026 00:26:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr1-0000000BwSd-0qfl
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:48 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHDWr109582
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=; b=et0wC5Bg+DktG7Za
	UsYzZwX3pWZhpL6GhTmqDDFkaXZRSypGzsYjH9yGmXLtB9XEEJbG4yWW903rGpz1
	FgS5Y6mN6EmUNO7DzfIWmOyQjI0C7N4Po3j1HSs0JEyAy2JN96y9Bc6tBdje28D4
	WkTwfm7fdACsYvXgIdEG/+d1wpag9uYx3r+One61zRwoAZf5FliLl/rDjaWAj0js
	pyDW14Pj2XbeQtX2dZADoNe2Q/qlyszd7dE8M8bi7jVMYrjpW4OK3olVgE4T+/7G
	crrSD0XKoX1ihDXfjPmARMKYKoUxasQ/xEQLBW3RQ2omR5GF/sfj2QXehSeW4ATF
	rNo1ig==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3y18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602c9d9e1aso20404551cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380805; x=1797985605; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=DK0pGKMVjcN7/Zj/FXPBHLy8MGNnFrVtPrpjqKHvD1aiFIIq8rH7kDYE6Lrml2XV6+
         9mZiY5oj+S1mL0q0eZ53cEdPuy0Kpnml16A0/yvUUrSH5XyRwBYXez8HRrEibiHM0bwD
         5Ug43KzyoMSqPpdPNMJke6Frmxa63hmRcM3g22ETdYRraDQ9gvxinmdqJKtGweEBf/Ec
         yy3V4vcmFE7LVoFu8gIzRDLGjXLxHv+aqREl8EMVbjixybKi0eK+DyjrvkiCtWZZTEyg
         wX1Vqj4e3PB8ClmqW9+/yMox66/TwjkLgA2FmtwtnmefwG2TDxycV3wHvX9xT1Yw0WwJ
         qK7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380805; x=1797985605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIJEwF2tVG199+TMog912aCNQ8PdSdbEPn+djhs6Rt4=;
        b=yakNZH2rpcXMbzKt+CZN+F2DawfrdE82sind5ZopiFJNewAM7EVL5XrtwDolAHM7g8
         bE4zyt8LL0wFvfTQSUofLDGLqgEmgnW42i+zbc8h7gvrtlN6bCvktLl8RZkEoydZG1s6
         dmbkS5XyqbX/woZGB0kULsZtA6lbisHLZJED24xG0OSVGNlJuhoAmGofg/kfa1sVXQ19
         FgMpgN70socnlzZiRo3n5o67zEY8TVolQRLDUakP8jlV1iAYKt9butTwaXFGblbFBmaz
         VAKbCfmPb6V6GpDQJ0VipLxwFcv8BvtfG4kt7akMDV6VJjjJgg6fRq9JQp/obJfpUDw9
         GrUg==
X-Forwarded-Encrypted: i=1; AL+hErE+lYShajYPIhMsvwwWOYJKGCp7FJcmVxaSW6LUIYmo2Jyho1LRbj2alatRgaoq0x+4xw+mUJQMMnI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHPRO/60zgKzhJ93GRXKW21xkBiGOQ4fPaJTHeiDeLb3Z61mdqT
	6AE8SKWmFv49JRRuZAai5pj1n3RHGuCT5FhkXcB8a5YI99tKvMqNaPt9U424tyOxUaoleLvDJw9
	iKres9HGwtpDDiWh2SiZfTWI0FP5/JmJDfOF7Zr8cw15YRIMppDMk3yJzMpQ4GAKWHmId
X-Gm-Gg: AZFdTZdgMCH4GwNKHTfLjlrWo+3aRPLoC1npthj0tqTeeZ+RrkSnjaUXfDNn6yBAWys
	5iUGS9FKkWWdt9CjsqnT3zi4g6l1I6EuMCBFvdXkFk+zyAO64ceLQLlUMMswR15AF/bnylDyw0M
	90HV8996/+ICfGdZjxRIqn+KWgviqFyXHrSlUT5rZDkHCQnhuFjxsY9PcpcbhVjfB7R+OVo6LdV
	2jLNnE0ejkjgX4bdAWfTnm33JJVXqf1Z3ANfmfiXpiI14J6Op2EkfKF/KrVNx+6SsqUX6wRIbP6
	8PfyBolAMO4lulExg66tJ9d20ga8pucoqrZ4D6lnnvGYN4Qvtw85IMPxTINZZ+gH35fWZQ7UXZ/
	YaI35G4U12V/Q5hjZl+KubR30Ic6ggF9OWpN98XQx/cBnb1yYba5R3MB0pR57cyU5QRsakB26Yr
	Xvr354DTqiFqJ6ubAuZlnk6o26bz8SUQoR+frTlRodORIRs9t7oo8r8Ga9JBINqYE3y9yxhMSi
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533841cf.7.1797380805286;
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
X-Received: by 2002:ac8:5fd5:0:b0:533:33ed:c39d with SMTP id d75a77b69052e-5603fd76922mr6533551cf.7.1797380804849;
        Tue, 15 Dec 2026 16:26:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:18 +0200
Subject: [PATCH v3 11/18] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-11-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZZqdbfU4LlWcZ4LNYhdUFvfF0KK55w1f8Pj3o6EM4Yc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq/xeoeTn2uA1FHzaod/PNL14TnetXgKtqG
 CSLnAjBPJqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1WLZCACIfOQUFYw5r2jEefWjMRv+iYd08+tejH0hSJEywkbkh4muTvBWG2Bz2cO/DiayR5igsIj
 fEBbM8j5Jdjsv6CW696jr7vx0sulpZ480HtNNE2IH14Pj3ghk3xv9+WQ0LYyjMNxEzbILgQKns2
 QfffTYO3CpYrSVa+u3F5VnkdMsxl6S7G9Ftzg4JoFk1TOiUXXxfcbh+g5E2MAuZEYX+Fy4kZIZQ
 scYneOTuB6S9ZZqgifC68xv2c5+WvSjjsMF+RngpcDKQ7zZC4tTrxly/3bDAHYGm8S9+saAk5iC
 NZf/hqZnTbJK0B1QB3inS6LZyD8kaTHLr/1aD6gaKcRjvdhS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXwdlyNLvUUPjy
 IZ/HHm44c1lXErSzwaAzPoZCxTKl9+15At4qMxIvSQ3qQyQmYuVUFYQc+4g4ihwcRuFXnx9UqRe
 pt9I7GDkcaCWeYIjnFdeRVtD8Jny7aE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dac6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: SLdnhHkZQDHFEg8ZXLQWQqafmCo1Hsch
X-Proofpoint-GUID: SLdnhHkZQDHFEg8ZXLQWQqafmCo1Hsch
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4tCMrjhsnsPs
 VCEQmLGIAurewrMQR4O/kdlDQtV1XewS5VHdncd6hUSIkAoPg7i78fIoZRfQbf9suGJTb+Vqctb
 bsAK0gugVFAjozXDd2HLp6TqbajAijvNzhzHasvq6X3CVZXKVSs1+eu+urm+gBzBw68uSJj8mvj
 2+TY85SxVVxF73sHVNfEWkZSzdcT2LAlXl8X6YLv+Z2xWrlXrPepvvmaZK5+OUNOglh758DGwQY
 M8++w2Bx5yHfcEt0rtEJSaDGcbrodehGuNEEScdXqLgYgnND65oqpeIg//1DBnb0WaHqD/hWJLb
 JpPjs9W5/8YQBJJ64l8rdPcNrjSkRQinCRyhBqFQn1omjDPq+vxK9u2dHOufz+eGOGwSC6IET7k
 lgMqLX4VvLXKtWLgX3M9P7nbdHE1HXORbmVyIgUF8NrC8udyVS+3hzDJsoFXG9QBsqVlhyfQkYu
 Jd4BKmPUkseyx7KG1Uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162647_251366_FB97D767 
X-CRM114-Status: GOOD (  14.20  )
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

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 3d8c6c1ec7fd..1a0531d5edb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -526,7 +526,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 				     &phy_dwc3->rx_eq))
 		phy_dwc3->rx_eq = SSPHY_RX_EQ_VALUE;
 
-	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
+	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp-3_5db",
+				     &phy_dwc3->tx_deamp_3_5db) &&
+	    device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
 				     &phy_dwc3->tx_deamp_3_5db))
 		phy_dwc3->tx_deamp_3_5db = SSPHY_TX_DEEMPH_3_5DB;
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
