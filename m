Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A003606A324
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q4gN6JW1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2ZX2Eui;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+jIf5Ev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0+A3qWtoQ1VSgvaoNx3lAoq+3t128zQMZ5incdJCLEM=; b=q4gN6JW1pnfbUkkudmFgBSmw47
	z1kX54mWKT+AP/MpGOnpnxEEEGWXCvQztWjpiypzC/EcTk9r/tTFTH6HH3+t+a9nRxCIszd5FPTOX
	ZIu5+2EmZrV++gGr1saB6XbQKD5xP/R3KHudUd58eemBkDLXV6vtqVWq7qaRrRtExakjoleNwUD4k
	bdKvZnKiPw69sb5aIiT5lDC3KsWWKw9aqJ/K17dwfX+s2L+9tGcWSgxFDRJlCPTWJTgYNr/Bft7hM
	zIWyaSnFsHjIub69TriOlItwj6e57Hw3uN5IdXkoLOt4qSUQXyPUWBqXxFy7/1j/8kA+wt6CiZuu8
	7iRyySBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7Q-0000000BFYb-1frQ;
	Tue, 15 Dec 2026 17:15:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7L-0000000BFVr-3Kzu
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:14 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwoMQ1802396
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=; b=g2ZX2EuiCFUT0Q/z
	WYobeMbOpuFltTY7PWnY2XbuQsx31HMIxE4I2csTu4tp94Ewc4RbNwOf/m7xeEy4
	j74N2cGjnV2SpBZ7iL+aUQtlbOhLIKyWbc7ZqnujqTPDwG6v9YmGqKjyNprMkTqn
	jPi4XUHcN9muffqCkAl3UODgHoJhzQqJeTCm3pxxG7pWqqHmOqcz8OBwIvg72y2x
	kKsEWQ3EzeOyUtg/8+EOH1NHHC49Wi0BcXWPDqGvecauX3jyRx1LRF+LhfgYaiNw
	nragzsan/hybzOF1G5xRzoKUeTQH/16FarHb5752aOmSP32DqyeK3LTjIfic5Hcl
	qq00lw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40pu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:11 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso216409241.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354910; x=1797959710; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=c+jIf5EvUFFQk++B9QL0rE6r665ajlB4UjXi61Z5tRz1ZOUdHCjrevTBxl3/Vf59/5
         Bg7Ru+tOpkQcKEknc1jCgYDvApAZhe42fQVrytkWo/k1T2VYKvXTBoie/1uk3gxRGWqS
         jqLplGMuaSTR/LP5BazMyCDlnYwL8jYTWSdvd3d/+aVX5B7x9aE16vNkLWGxxIX6qkgQ
         AeyRNRsJyUv+kUnQLy3LmXvqrgpHycfIfG9Qx+KGnfxNl2o42mJSbZArltfjvglkZyMg
         p6flaIcVTz7gM3wYzFdy7n5Yc+ZC7jw4PpJ/SiqRP/YgIYkLHZYD1Kj+RFd/EjBs2Ex6
         Sm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354910; x=1797959710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cacAJn5VC6OZCcNTn6BixFvOVvW0BT4DLV4ApON/QRo=;
        b=h3CojRr6n26sEHSqWCQ+PAHvV3MZAOVdbRzcXa77lo/TUoCbrM7VEDBBsT6f0Oku68
         9Pez0yF3Y9eP+2SHqjiyJq+IcwN4CfmJLvAzst3nZWywqjGN1bkf59nHjSaesQCX+pIo
         NSIJX9pOccxI8YnvWAZnwMKlqcbK1d36Yq8kURAtdYiQcgww4Vt4FFMhl62bUG3XwSo2
         1ts+EAIhsJge0NoTz7b3Dd6iaMRYNjxJEltMujf2EXef90gKgYb5S/afFEcoH1s+O/Ei
         Z0WfW1QiV+7U/umh+XHBLXMrKkvTFAkWcUx4tyysS7wPU3GchZ9IvsiHD03HMPrmwPmf
         QYYA==
X-Forwarded-Encrypted: i=1; AL+hErEqw4UgHQcKggkKbCUgnYCNsi3Wr9nUjPkNBV59stDgDzamvX/kbzddYqSBEzJQC8sTT2YOt5YDtOY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFckOoCIbzvuoddHcZzb4FDo5mAed6uCIhQd6cY3ck7g7wqcvNG
	X+XBp4SlSMCMB4LiSCK/Ix1J2XtGFnRqcm6n4vNOyjsP+vJYiH/bOHCKkbK/qpFA8v4t232v4kl
	Gjt6hAVM+S/PpLY1MwND+EbDrQjtV0XSFsXx9E+ymFY3/Cgb0uJiZwYkeEh/oSKkENl6J
X-Gm-Gg: AZFdTZc45qg7jx8k+a9BWI/shAo+jbABHqPPH70yQGjx2q2H80+GSk2vClvwkDnXVQ7
	RVsciDab0xz5kZyJWCZSuQ+hl3G9kUuSXzNqYBS48vl7fPbNtR3ZSzfBQ5VgCduU+OL+uPN7oK8
	d+UYTU4Cp7Yw+lX9u5q62yw1zTNSpqH2w4PkneRH8OJVgQPx3doidhrkhB/RZ7Jl8Jl5CMVY1Zn
	F7yELw27AFlVqM/ENNz5+VjGPetBBy3Od/5LfzDcl+8Gl/pZ1PKk6jPd5OLT87QsTpO8dgRZkrX
	4e61jvDEDF17JxCmYJB9wBy84csV/BBHgPdHvidmMNUVK2eN5dMXrhSV75FvqOlCyb9U9S/LGI6
	ncPMR3mq5fyeGyRvRU/D05nOvNY4gwhpmntGOgRB8iC08wI4aJzmRdfjW8JvYslOcI7cqcjPyJL
	+w0A6S9OHMGJ0F6+0btlIIm3gCIMtrZmhtd/tcopKIVPrYlNBqjNJ/uwx/9ggAkAF1f3wVlDEC
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21221137.32.1797354910321;
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c82:b0:7d2:9cb2:88 with SMTP id ada2fe7eead31-7dbd04adb18mr21190137.32.1797354909737;
        Tue, 15 Dec 2026 09:15:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:47 +0200
Subject: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/fgZowrWg3Dr9AhZGMy+CfKsP4VcxmJJuEgiyIiypSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHmNT4aqkL/2V2L6DFJ4vug02nHQcCpADeA
 tgndZVuLK2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1W/7B/9nNExB4LjNHB2sWOhV3xxss+OSJtcsErvt3qgFmQZ3OnzqZjlsRvsuFB4Igm2pN0CZz1I
 Ma0SrbY/tBk6J7SFFvHO43JZMZlYNPdf9gtWuUwCr0AxcLmL/64YDmn1rNhed3QbJ21XWm0CPeq
 tYB7GcGL140rHbJI9jkTQ2FI9hGPFymnRW7I1OkRdkiCHhK0oGcd78wPzC1TxOrHtO3OfekyGJd
 prw6WSaPkIPJ3INoYQPkgcz413nF4BtuQP01QIFxl6eltua8OZh+uwZpobHSCdrBCDonKzmwmkX
 7UCMPsb/RAUOoMdILb88ymtacBhMwzimVwJ60EKTPlR8kcxA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21759f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 3P9YyVSf5cpX9HGri-MerZXrvtI_8Lo4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/fqbQEtq2C15
 AJjY3880eNQgPozloNkv2U6HfjPSTqSog16BrZPbi71ucXcZWo1gg1Vrd81I6FzsipjESBaDRuL
 cCshdyn42BwqOztnipcn8GjE58rBZc4PdgCb9Yv2srIebTSO02qQTomRsEi8N6KEnq7ykuYVDZn
 pxCqeH+ozyD6kygv/k9gyeqy9DP2+xDRp94f1mUXr1xlRPLm7U9XjMiAdqcguyF064T8QyRp43f
 OZuKZrR0YVKKrmkUDG1f6ulzKptwiwnCli4hlzz3qZWnisxWfATsPQHMvviWWRHcOYNpeULFedY
 cuLxW03yZWJfsjw32JYAT81B61aZ3f5J4mcmdUkL9phs+0TI+jNAjDATFebrL9Hjk0XrQK26S+E
 a7KYDwlPZlBZ2cmavBwhMKp3OXXA/dMqTfEc2xFLTVODNrIk/5I7HMxGKzNq/BmJgQAvntkDCzA
 VIldFa/rtu5C8cVXy0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0x3Qofa7vrkY
 WI1vQ18eHdpntYlwHE6/qVTLXeZz79fe7FdXEcpLZ4PfSAWcAKLIx3/v17QAsJoBZpcPDfarnJY
 xAYZvvhLuye9Naf2RzEoXrOhp+oUVIE=
X-Proofpoint-ORIG-GUID: 3P9YyVSf5cpX9HGri-MerZXrvtI_8Lo4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091512_354427_206DCE50 
X-CRM114-Status: GOOD (  14.18  )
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
index f3a0999f6f6b..86caf9320683 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -527,7 +527,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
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
