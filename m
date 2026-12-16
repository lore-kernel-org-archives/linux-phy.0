Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20311606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OPKhTafs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=im4q+eCk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFtV5nZr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rar3tmbOq/lbEUXrbogAHU6FmO6ySUomVYGyD5+Pgp4=; b=OPKhTafsnpgsSjd0AFC+2OpITI
	LGqAplrO2OgSWIgmXlqHT9bpMXZnm/BeYcEBhUVxDw56kS31gBd0aYRyrRsvZT6p4H89LxyrAf9Ru
	ibyKacsR84fK575u6pmHYL6nj3dBcXqQhaOAMTvkUDGO+c9hmNYybJzX6dJtCt04tWAnw/2TPrW/n
	t9DHsSIz4M8GPqls/Hy3OxUyHWZsMI/7xWxZe1ECfXLrlPW2CYv34QybYitWiFJVm5iWUfU5HjpJo
	xzOhrubzYXJV5qo6oXbSGvpnBn78rz4G7RjsBP2gKa86n6SF6qI6yHlXmjLbxjkJw2aUSzj4aZ1be
	BXsLk1bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqx-0000000BwQx-3cNF;
	Wed, 16 Dec 2026 00:26:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqv-0000000BwPZ-0SOl
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:42 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGEQD412697
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=im4q+eCkq2jmNZVy
	2KeAefL0KlMsrw+YJ+TITrStjElTbSYaZf4sBAkzvy36C+qiKbpbhfTqDFzf6trU
	xqiWvq8deKQMagnsI4s5ucowRfcJi0UEmS1BsKalBgJIA0w2Y/0fxJmRVM8Rbkf/
	3hLqnbbjQ1bcZ4Qpxqr9s1h77YPgu1NTo8d4uhSd+ZevOlj9vhdL/+pBJcAY1oiS
	zci0HGOKwrhwSla+K+qfPaLjIsOGxvJfbsaKE+jivQI98ogImZclrVSvK8fVnB42
	bnP+NlDl9X6odAiWR/I25jl0LYHkWfcrN5As868a+byMpF7+q4T7InrXwTV6TQMj
	Er0rBA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:40 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243262d34fso10338476d6.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380800; x=1797985600; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=AFtV5nZrawx5R8CPNGRrio/8/vXl3MajalOZ3oyFQIZx039yyuO7pUvam1ynUbHu7x
         LKgzaN6tG7xMg3YlunDQWPwzIrbhErl1/KOhtgPUavtRTwWIoN/16FrEkjbOEn80/X09
         tRAuJEk+NDf55crhf3DhQVYTYWgGP4XjHVY45B3Wvmzn2dPadrKac74nduA9ccoMvUS4
         439tVw3k9i14nAssyOCz2fgt5kU8EV1BECUEik8+Zg1vRSbDGvnCMFfNXxMKk4rdsdo0
         xbhlZnyj5KqALiqZU5aqK5bgO0PGGEHunHYN8YLvQIjF4R9EAPK7XN035BpETKjbXRaw
         lcYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380800; x=1797985600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=aCAwEUCayQ+uO2nVOHg+eFVLPUCoRhQj5Aizoi+bsemas71y+/nusFpTKpj6uUHNVo
         KXaLKnvca/nYe0GYI2vhxHJF3ARkCld3gd720vMEYco05FFpNI95p+3li7Ko4qHoDnqS
         R9BNGFISllT8k1H8cWqRFfyvRcpV8xV+ZtImAWoPqkGcQ7FtvP5HrDlNVIRqwvg89QLn
         OPgrfqt2DY+tlNoXnb7UfBIONCYn3Cc3jCVLi2mQEjsvVEbWtH67x3V2V5vN8Y1Gfsjm
         4uKpsge8ocBvRqDo4HmtdGgA17Dyf5HdmZ7y2FlyHGD+TxDQAPi2R6veo2Ty3XW+sU8F
         nE8Q==
X-Forwarded-Encrypted: i=1; AL+hErE6lH3DvhSmuaFQ8fI2A5aCwOVteE7oalvwy0Z0cGBbg6zzcH66bXhRlTvxGjdCf2cIG3JPRPwErgg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGtIukE/5xgTMKco/jZxJ/DPmgNaTTg0CenCHSX2wLiHJcj696b
	SHMUF9apc9jN+mn03zLsN5pU+K89oRRjQB2Tc9yd6llIXySFPbzcZTBHq5Lkx2u1lfNeIKBoHvL
	lp0754mONpwBNI291sgOGNplznjOPB9h1vEETHSk6q6oqieASMeOFHKYNlErb5fs8lLX3
X-Gm-Gg: AZFdTZengQ2rPmybP9E1xtzcNFwDTLQ72w2B2QjeQtKUGzJ1oDs41LgVcgYDWBWn8te
	Nj5lZTBsHwB3LyfMsD8pxDsQG1MhuUnADViWdmEntsstodTncUGh6cVtDEcQis/DXGPwz0XsFZz
	KctLgzTOsr1l1lIFLJgSVYmUjx6AyvU6wnEcdmWSvgwK9CZNO4YiOy/W0Sj6/TDOVJmJHochDPh
	m14ywAqlYoxP+g+wiZ55flx8/IqqeCxoCeeNBw/I3y/Zcsbi1FSLSUkErPToe8fUV7T3kKd8U30
	PMsB1cXMVMX3cf6XrCE0kxQKGhKCG+X3jGOsP+tn2VciDzjhQlnirlxLbKmqqCkkwl/gBCP6bad
	J/YfgDhLTgiLkOO2hEMjmUJJ17Fw/jargrybm/Sdw8vok6D2hnqjfkM2/KEojbxi+NN1uTp7UDF
	jcuIeTMPM7KGrNAsDv/WorJaH3vpy4CV9U0zTQy++z3k25dmGqLg8XDJof+sQQeWDFGijbFJNO
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200911cf.41.1797380799672;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200481cf.41.1797380799045;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:15 +0200
Subject: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqpBpmgrykXHv79mF4uATXRGQx0o2ZKTSqsj
 5UH3UNb59KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqQAKCRCLPIo+Aiko
 1cJ2B/4tbl54gRAhmMMVwuXG0VMlgKd5oVoHKiIDeTweZ/Jn96HVFYE1+/mE5C2CG9cKtP/RYGa
 NH9ygl5zdeZFlX3G7qSmEH/EnkS0N8UBRxzAY9T6qqPutMF9g/AjPsSJUpkbeNV8pPBCXMQQMwc
 A7ykFjfEE4y+ajnxlFZgHMnXsiEnqOUuiQHJ9cx385NT6rt4lechRzo8WQ/pOv//w8/1Y4mdCh8
 8Bhe99R1yBH77enSeLivA+sdEk9FNGa6P0lT3drjv5ZOKBQOyMvJmCyZCLzj1oEDuYPHtcw2c3L
 kYVrcFL3JipRBui/03V15c84ZnZQx1J15iVRJMX2XacBaugw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NVcV7A2Tz6WnDGnPdg4YjR6HyLB_poBj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5bgj7fJdcgD3
 WkrUeyllySIWDBWOHilrZYG6TQ3Ir6zPC1+rtOLIlTOd2YoqutVe7mnatHW6VUsk1m8P0IhwqiS
 ymQG/9UsX8iRAYRwXxfRdSrzs1bnssI=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dac0 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXz+UHpvvItFs3
 CBSeExcGe+Y1lBsGIUWjkJzWdPtqzrbbrPf8lQ9PkQr4eDzrQqs10fYQkR4TsUHTgLcTLDcLF3F
 KcCfHuAV5frIk3tnwJLSeNFfX736tq65E/51b5qZRz9WotNE6uKvd/gotk1GkTK6wvOFpaZ7D9P
 frYPOgjCkHY9Zr1aEhAM1dIrp+9fMgAAS5yHrPmhaKa7tPhq1tWF07yIAKX4+1gHUWtq5ioiC3t
 SHjXlOZU3lSWzGCPC6cCwK8FhWzWyfOtqImkTqtEWzLkwabwwR5epkIwmMIqLgzKv8B++yG00gA
 XmPZXggtVzVIWmpWcVppb6IUWDq1mdlMVr0Klhgo+0jDKbI01+XGIK38LEsPfRgcxlZh0xPjNTe
 8rZR+MEu6414c+TdB9XSzW6GpaA4D+oBtCJEl3Mmx5lMPx+sHKXcXkbIgtWPixxKHmpIdrqApQz
 4yaos3WmFpkqo4TpyMg==
X-Proofpoint-ORIG-GUID: NVcV7A2Tz6WnDGnPdg4YjR6HyLB_poBj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162641_145973_813CB600 
X-CRM114-Status: GOOD (  15.17  )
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

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
