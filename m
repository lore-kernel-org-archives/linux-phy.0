Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBAE606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geymD3W0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jBdNEpIm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffzgNqcL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H1IXc8odJEKAy0aEqOBxlOl/V9LJa6SZDMEETxDY7c4=; b=geymD3W0DRC1W6pcpjn1PCbXli
	ihv0p1qwhVbi63AX9eUvDZIgGpSr55C4OyiTiVIfVQp7I9pXd2G4urRtHAsMTp+paH4tnpZJm2frp
	03mXco+XoHw4zuNZv1J1+6KVcWLgGglokO8YQgM/ciJtPE66wrwny/2HxT/VZCeeyQuYMa7/7lbPn
	1Oqz3neHCbAK+p9bGa3IhjhN8z+jjd4y2Xd3Y9okDeoGQMNbTmkmWw1QCFaNKERG712olA7qAOLRi
	/QRZg3ADlUeTCHxOXcf/u11Z4aS5tLRtOLvjPYpvmMQq4KqHja4WkGRsojIsh122UIH28r+HAGR6D
	u20fd8+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7j-0000000BFck-3flB;
	Tue, 15 Dec 2026 17:15:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7P-0000000BFXd-4AGl
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:23 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdlQ3730654
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=; b=jBdNEpImL8G4eyzn
	dS9ckDackwdpyLsE4/rfLKUkmf9TViHHL0D/mBWLJq654hKgNx5Qo+0d0DICu1g4
	TWGWRHdytHM+X3KgTEeQy9zCo1Rc/91JZ1jCqbHRNeuF7Jov0qq+9b4Gt2L0f/+Y
	NoOQ6pkXomUM9mz/8G1kuhtO6YmlU4hlDYIVoOXz9di7i+necazH/bqw87Q1G8hO
	9FTN+URPSKShTN7J2ysXizMC0d26sARKdTm+qBr2pQER/VEiMJJMYetCKKAo604B
	VgjuOgdLHTuWz3kmwjTgFql7FJTAJ9WWkqAs3BxfuaoqKy1ZXLdrEsuFCTeYjm7K
	YzoZkw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2hys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so398659241.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354914; x=1797959714; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=;
        b=ffzgNqcL9D09cgwaBNy0VHXGTr5K7xr9myUz5nT8BpeFCX4NEviZC3HkLlxmuQov22
         tgMLPP28No4IZ9yk5l9BMcRsgBfmtnNJjtW9RagFyg0kbhr43/iVII22DgC0Wjln1JtV
         YeWWZEhUjDwW4T2zCxF7sgAM2HMrwxp7Qgh3CDykwP9h8GQ4LIy2dsHH33Y8J1/cbc/g
         Q67se8doKU+IZT+/KOyLEWsim2ppupF0L2CHAhqzKTkUEPmYNLKuMkRWuE9Cv2Ul/gLf
         aKqzInyGKzCvLlYayXnaz5TtBt14LNNmifbMaMC2birhKk6BzH+YFcxqBNxt+lZbKOiq
         jJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354914; x=1797959714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PTfgsfZBFS9MLTO+4ypT6h/2sp/P09D48sdyLeBYFAU=;
        b=XGnkr71fa1j6gBtJ7c01zeew0vteN8qpG8dt3wnwsYHrFkdjgNbCt4Qikxd2vSO34i
         y19haqB6HP1wtRSFW8VZ3S3ABjwON/iGKLR+seV+JEPWSUQjLmOVeLvRs6576JwALJVC
         XXyO339GJFgN224hVAvWXEo9l2/fa4odcthsAhgXkVk40lfqnLhnXsNaJjPAEq9IcCZC
         R0v+AX4tqWm8BKsWQ+1Ioo6AsEpZJrV6WKvWd+wSEXzIB6vjr05E86bUogwdKM5xwGsb
         CNLTP4IAI9uGTu+o5u94A6n3UqSxdK7b5B1B1tGfTP8jN9QguPIx+quGJPFKfiHEkJp1
         vG6Q==
X-Forwarded-Encrypted: i=1; AL+hErFPZF+YQkY1yj7Bgp2Y7d1K56B/x0gFELUatIQT+Kq3Y4AwUd1raKV+kaMUdOjgwWnhfv/NliTrqfE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFHGwcSalUcN6bKfsnwgMputKEvHWfr45ln3N8Y/nB8ygjfiLzX
	0MhGRTWbbAzUKaLEuzjeECQjG03Fg9nBbrBj/hvB0N44Cv/0ipdBzl2tRmxUHS5BI3/qsPzGqGb
	N7XwkgQIVAOrfH3Hwd7Vgg03E/OMGNacLXDTh8iBlFn+2w/YSzToqkDkF5QhkZ5of5M3I
X-Gm-Gg: AZFdTZdMXjJJkcHgm/Q0t/a+Vc1GKGXyB601gN5tTv20dQtts7iri/gYmFgbEegy66x
	l8k4DXsROWYNMtpvHsEeED783IYbA0b0TvEzFq2N2pa9ByLARf3YVTkassFjQ3S4teiHR4KXDxA
	khNy3MqNGm0m+GABfPLm4dRySDcb90De2mzU0iw3EVqhinA9UXsIzV9s2Re8pPW6Xzo5xLhU5rP
	8yvI6HMtjfeBrwJdzPElunsnu799V5LIyGV8s/57mOCVh/A/rKqpyW1CCU9gW9qURy0UcVbzMtu
	8tOFEHM/G/nX0MhJTV3N2GlhS5mJO0PFpNB09XQSEnXkVFcY3m3rKmiXIQw+Tkok+bMAfaLFfIz
	2ON+TZe26mGPi96JI7P8eAKTABWbxja1HtHz13JGtTuAh3PptAsq90ygvoVSA7c/9RQLl1swp2H
	hMw9hjBkY4WM5hnzNRSAAIbFPQsKcR9SDXw7RhpKGpkTn5NUDv5l+X92G4zQlb664lrIwVTIXV
X-Received: by 2002:a05:6102:15a4:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7dbd0243163mr84648137.17.1797354914179;
        Tue, 15 Dec 2026 09:15:14 -0800 (PST)
X-Received: by 2002:a05:6102:15a4:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7dbd0243163mr84594137.17.1797354913656;
        Tue, 15 Dec 2026 09:15:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:49 +0200
Subject: [PATCH v2 11/14] phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-11-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4376;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3vskoQ3E8fewgXd4cAiyTAawrQyXLF0D3Y6aBE9+FTs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWInKm52COFnKsR/kQg9Eyb3HZ/F/ujmUeyp
 slw/x25bn6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iAAKCRCLPIo+Aiko
 1bR2B/4jPlhuQOojDObRjiZCL5X5njNGpWfLavqSjn4gkPmIazcXGqEjJMbHDSk2sgwgqeqNClc
 zcw2zNamWxTcz+qeF/L4AY5CZcR5knZ3tX9NUmDZ7HSnAARoOet4q8xmsRgK6T18JGgF55MVGD/
 SF6L78YNU5KJv71rvpEGIF6hQ2KNXPa0fUCJ5QU/wS4pfi3f23BM4WorYocVQD5+QefojCXa+zG
 B6Tnkpslc2YRg1mLK1e6eFG0cQc2icFfd2nAYEdItqIq+H9xCJVWvMeBZxE54j4CYvNi8I5C/M0
 vezHhhFPiMniodUlnBTz3mlVrJu+iJ7HjpjMBcuBo4Rfm/qF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXxEVhRCZE9DOl
 gvM3ERGe3QOqFJijvclAbDdaTrWfTbYLjvFoGDpZqkdOU5GThJ6kxQBMkhN3Kf82kBVHBazQynv
 BGvszFc9ualIabZXWRvhQRhusMIGMnc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2175a3 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=-gC3t1Fo2FXkLmGSf_YA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: ac2JcomRJFw59kI2rOdhSIbHRMIhTltX
X-Proofpoint-GUID: ac2JcomRJFw59kI2rOdhSIbHRMIhTltX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+kz3Qc1R97uX
 B0n1KjMlwF+sGmEtjxQbtz6UK7IWWc4/Rg+MaPN2Mgje9Hs7xazKplB2E0cAhIZCZJ22ud7WISN
 5Ue+HeO71iC3dYYqsg4/o66Ftb4ZuYtTTN89PCCzDUMrNwXMjbfxc6J7uU7+Iatk7VAlcrSL3s/
 yzqO3D0CIubhGDfsZs9Jnb99DP8JwaZsc2gb2qRxk+3C5OnzThcXAhZu1i2r75FOkai4QO21rr+
 yscSIRuzX02CGVv7xkge5NAxS9fvvcxS859VR46UUXXAHRaSaVcVf43ESyNGNZ2Wkxsq7SfWnCQ
 T5o5HastPKjNH3HgLFXhgDt2jOrbPZT8XwuXEzY0fP61WCgEGc6+SAE3I98Sju58p2gUWLeh4J8
 pNKr4QqVgs+z+F1d5BKa/R6X1qUAX8caOsG1nyDdEZm35ULczDdyFqBvv6oqPzqXbLUkrecqWEt
 VQeSVVe3QPrIm6fVtYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091516_046148_A40CCB37 
X-CRM114-Status: GOOD (  21.66  )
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

The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
the IPQ806x variants, so on MSM8974 the controller runs on whatever
PHY state the bootloader left behind.

Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
following the vendor kernel. Unlike the IPQ806x one, it must not
overwrite the whole PHY_CTRL register, as the power-on values of the
reference frequency selection straps have to be preserved. Only enable
the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
valid towards the link and disable retention, then program the
SoC-specific PHY tuning parameters.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 59 ++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 86caf9320683..5e1a7cae5cb3 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -17,6 +17,7 @@
 #define HSUSB_PHY_CTRL_REG		(0x10)
 
 /* PHY_CTRL_REG */
+#define HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N	BIT(26)
 #define HSUSB_CTRL_DMSEHV_CLAMP		BIT(24)
 #define HSUSB_CTRL_USB2_SUSPEND		BIT(23)
 #define HSUSB_CTRL_UTMI_CLK_EN		BIT(21)
@@ -30,6 +31,9 @@
 #define HSUSB_CTRL_RETENABLEN		BIT(1)
 #define HSUSB_CTRL_POR			BIT(0)
 
+#define HSUSB_PARAMETER_OVERRIDE_X_REG	(0x14)
+#define HSUSB_PARAMETER_OVERRIDE_X_MASK	GENMASK(25, 0)
+
 /* QSCRATCH_GENERAL_CFG */
 #define HSUSB_GCFG_XHCI_REV		BIT(2)
 
@@ -115,6 +119,12 @@
 #define LATCH_SLEEP				40
 #define LATCH_TIMEOUT				100
 
+struct phy_drvdata {
+	struct phy_ops	ops;
+	u32		clk_rate;
+	u32		hs_tune_val;
+};
+
 struct usb_phy {
 	void __iomem		*base;
 	struct device		*dev;
@@ -123,11 +133,7 @@ struct usb_phy {
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
-};
-
-struct phy_drvdata {
-	struct phy_ops	ops;
-	u32		clk_rate;
+	const struct phy_drvdata *drvdata;
 };
 
 /**
@@ -298,6 +304,36 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(phy_dwc3->ref_clk);
+	if (ret) {
+		clk_disable_unprepare(phy_dwc3->xo_clk);
+		return ret;
+	}
+
+	/* Keep the power-on reference frequency selection straps */
+	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
+	       HSUSB_CTRL_UTMI_OTG_VBUS_VALID | HSUSB_CTRL_RETENABLEN;
+	writel(val, phy_dwc3->base + HSUSB_PHY_CTRL_REG);
+	usleep_range(2000, 2200);
+
+	usb_phy_write_readback(phy_dwc3, HSUSB_PARAMETER_OVERRIDE_X_REG,
+			       HSUSB_PARAMETER_OVERRIDE_X_MASK,
+			       phy_dwc3->drvdata->hs_tune_val);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -463,6 +499,16 @@ static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.clk_rate = 60000000,
 };
 
+static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
+	.ops = {
+		.init		= qcom_msm8974_usb_hs_phy_init,
+		.exit		= qcom_ipq806x_usb_hs_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.clk_rate = 60000000,
+	.hs_tune_val = 0x00d191a4,
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_ss_phy_init,
@@ -477,6 +523,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_hs_drvdata },
 	{ .compatible = "qcom,ipq806x-usb-phy-ss",
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-hs",
+	  .data = &qcom_msm8974_usb_hs_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);
@@ -495,6 +543,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data = of_device_get_match_data(&pdev->dev);
+	phy_dwc3->drvdata = data;
 
 	phy_dwc3->dev = &pdev->dev;
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
