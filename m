Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C805606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EG7On/ul;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ql9uGtSd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BsjgvsAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HoQTMU2iHARTEbUo22z+T/DtZMIVes0ZWbj2wF8ntNo=; b=EG7On/ulbQC+xTpqLHLT9KM1LC
	+e4P2Ry4pvjNkM1oT09mL3d80H1d47U6U3hwr2EqXuXxhcq9DCJuesVyAG0LBEgILcZjvyAqDLAew
	SEyJ8hkM+enFMkQHWvDA8vYXFlyz/99HPCkCdFZ2Ftdnzite0+3gtO37PIdXMyKKtW1jZTr8yFvmk
	7wCZFR95+TyNwHD7PY0Pmbn5OqPnOhOEiaXQK3BfsB2EiSxFm0htlpm6LT7/cdcusfIqTEt1PBxVs
	c4h08Lhb5xV6uogusCNpMP5vK+Ip666TDt0FL6NlSKwB8Rd0DXKZNyvtNzrtgqcjxBf63SRTo4Wxe
	8Hbgo0Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7N-0000000BFWJ-00hl;
	Tue, 15 Dec 2026 17:15:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7C-0000000BFSm-3st8
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:04 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwwID3110043
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=Ql9uGtSdQs6UXCoO
	WxPaut5A8qY3J4AffKPjeVFUxSqV9NqmKlvbArSztkc5AjjeT0+kFIxAAeL+jwwS
	Z3BjeUBnwS3TLOgYpbkQlOBbLV7OSp50g5eM1y1+0/ckA/g/1xZVnfDX5qgpoiL9
	cFIWyGH8omOgUh6gAxZ9tkE8mNISmXnOmsf+hxEqkGWo9YDZoO4S/xr811kDOZ9y
	5sEYLpQLpqwMz4yRId+eJ92KbltWf8rckBEPlbnT90qIGgm21E2er1zu7JAvuVJ+
	zVjnhB0L3D7DTb4DnHagblqHr/Q762aqikGXBb32Tm1qXNMsqWGZ7RNNm06Qsjqp
	EI8flg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy434v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:01 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso163060137.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354900; x=1797959700; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=BsjgvsAvo8oO1IAexgMjXGe6wy8VpcGYetODTpa4wib3ncFWE8q9dG/K3wTPPSOVYy
         yQmGXGmMdv3xlFKTyif8s20keuuTmBTI9T+rKkDZTrls/DbTqADHgHLbXEo+u4IdeB8U
         AGm2pb2XRWzznyRB/rV7OS06KnfhsscwlCtuu+xkFsp/YEKNOrnKTcbCPFKZo27ZmBKj
         JB9su10Dsv3MdC8ERRDUNgSV+NFF/XqxDbQ2kbYbcWeYo/H85b70zjT02diz/QaBCY/G
         Yz6X6Vhn1FK9qZB9/pOo+ecHBRebXveTlauzQIdgr1jV2MGUaSbBzA9y5rUb1BkSxoeQ
         tedA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354900; x=1797959700;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=Y3FzijkjrLM4WTCLTjppctrKjBrmwBLWDI60q+vwRZ4tkcLnvMJJEY6TfwokHPqlFS
         EpJNnUjVx+uAclaIRTF0CdZu8mvuOQnUaUZjGvXr3ohi72uOuTeyIP8CjNq9K4cOpIXM
         6zcXTMcLpl3gZrF7bKxxLEsVywGopBf6lx8cYEoK62ADyHCuxg5VTXGfyEt4nr9GQ8sa
         a+EI6HwwJPKLgBVMY2KAaNffJ8hgI1BRxsaZznzq9c6psc+Sgwrri2xh4s2fUmXvompj
         jUNyDoekvZmB5Exfjg4ZD9HpwQAeyWKDn1AUSJH622rHUoELYdb5henv8dDjdwrD6I1e
         Ajeg==
X-Forwarded-Encrypted: i=1; AL+hErENNdsJxeGhU6Eo6L8LDjButK97TW0Iz4KRRcV1ODYe5E47dQD7Y6L/vIwolxQLHeTRAf8/i5L0Bfk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHLQxU6EfnT6nc6pEf89kGsXM6vUctUx3rz/3AXMO7HGqF65uVR
	5+OHbcwuklNqIr3e0hCtSxAW1EEMk/X3xBEYz6wL5S3cRmZf6fdartTGhjIy6c9F8ho8p6ScdrT
	aiCQHmZKYKjWq3dYFYq5LuqyysJPJStjgtii7XR2BgNKwHebPA/8r82czSQwiED3ji7kF
X-Gm-Gg: AZFdTZeh1OrXZPYPvNOCwVO87SVlUwTUCkHplH3JrU+BLXxFC13AZgBJSmacYuVA/Nm
	i2HDO0tufXQjBTQ1AVUu1Y+oTJZ0lEo7nbL0YG67uy30Z160e0xTJY/7m7z2RyPQ8G5xFr38y+N
	Y+RrQFcmxQGyzV5YYHNJR+HxXdb2wZodOOVH7iOYlpt6NNnlTQBLQgHeWEscpu6Vt62n4fIsTWe
	K0SouL0o+1bTvkUGzDpM7VbWXQaVtMdU0yU3HSb6CVdiK7nDeQKhfzfCekEHpOWjacNjV7SNsqK
	kiDYW1WG6OCyZE6uPmygtBh2YA33cUJtdnzHLXH5FiCRe1N0k4eYNP+LynUThJmoSjsn334WqTa
	nWJ6eP9Vw0FDQu0yfdxbHBoNPyerAKpRpQ/xj4XjVtpsyYdKRl7wbjILqFf7bcaqTzJLEr+9wAW
	1cuh8C8e917eTzRdXA8RORuu2/Ukrj8SsbbKsFMtNhSdYpmIboSgLWuYsAMFIu0FvByJqMEQb6
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45894137.37.1797354900219;
        Tue, 15 Dec 2026 09:15:00 -0800 (PST)
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45879137.37.1797354899739;
        Tue, 15 Dec 2026 09:14:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:42 +0200
Subject: [PATCH v2 04/14] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-4-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWEt4wVmTu6IZ/DUJaDEFtqoacLBCL+YCRdq
 SE4AUSfuc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hAAKCRCLPIo+Aiko
 1V5XCACBUwjyk+xhN3z7PdzlKed+8uh3yLZq48MyrvgkQMhQgW3O2XqRp0ybuFtkpvykit9G909
 pxlQobcb5qsB0wVTjfJks7b/D6OtYpaPgmjYmPZnWH8Wi6Ci7xyanF6Wc21eZ9gzpX3O2KZFd/v
 Fm50eI22XYSyNAzjGFxU0h3U4qDarnou/tWa+IX+KV4J+oKtMsC/icMaB4lteLtOi08Q/UOevQA
 YNW/cwO/4iiXnYGHWcEtN9OylfYVwiBZawZyXnvGMkwwTVuICLiY9icScbbAwCVQyJy8i9rTB4i
 YAVAeU8ahN0iwqLXG11dhLc6zf4iV8VUQVr7gPxHB1glLZQL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b217596 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: IzAB-rr7QSvl4owaSmIw_mLQ3KOk-g4L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4HNpQW1UKtM/
 4rgmxc4Pve43n6YxR05PRPZCaXlHhr6mg+UjjKSOMRKUTg/rH63o+VYyrkNX9JQDfPcTaE70BWw
 USlue53KRhW3qcNwKCL3WIWOHXB2QI4tRZHExps82b0UArhRNI35ggdVXEn0L09CvgGyc0uR1w8
 9lMtFz6WRqFX968tRGAQ57Z5jCX1SdJ85Ym66B+v+Hp2sY9iWFROPG2A+bDaICOWeAzi7NknOXa
 aQaIf5J+hzim42vTxTdhWkQCQbrTCctJVGpiVG7Grlau41BkrUlqLVrq1oJ99aaQIgK/+6tl4hO
 1q9okqveDXtVOdHVuNcJ65B5k8YxV+mGVj2G/b1GJ2v/gq9vNy+z1cVxMhzED7/E2XynS1lKdLq
 JlpqqN06/fXv83EqyZvJX5mAwmV2Qdon74S1tbZKBgPrGUiMsqRzVxkX2TiGOb8YrYbqsO54XYw
 cEq477OljIdxs6Z4eKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX94Scgkj/KYEP
 aF8eH2ZCyigLdIjhM4U61Bow8jnB3pq7IXENG0DbrjP2bJqgT/MnEqOIAUjCd32DwkjQ38wlyA1
 Dae7eYmqkABf2QQXLPt7EAlqXl62I20=
X-Proofpoint-GUID: IzAB-rr7QSvl4owaSmIw_mLQ3KOk-g4L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091502_994766_07F321B8 
X-CRM114-Status: GOOD (  14.66  )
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

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c41c53828f51..d708f06d3a10 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -316,6 +316,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
+	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
 	writel(data | SSUSB_CTRL_SS_PHY_RESET,
 	       phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	usleep_range(2000, 2200);
@@ -443,7 +444,8 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_REF_USE_PAD, 0x0);
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN, 0x0);
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
 
 	clk_disable_unprepare(phy_dwc3->ref_clk);
 	clk_disable_unprepare(phy_dwc3->xo_clk);

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
