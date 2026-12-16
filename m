Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12648606A336
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svh4y+8o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQSDO/Z2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IF/3M7O2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/W1vuhtLVssLGhjcTKW5JAGmO0pA7pBHlvoLylnxuEk=; b=svh4y+8oHUi7Cak6HosywVlTfX
	Gmq+4Lcg9qli9Ykt5qqXpYdSh8paON0chG2zIYAswK628jQ+LSVFMosPlv2JmkVpmk0ze9bLJGXb+
	ThniMfwAhgbuzm8mNSLULU8ZM8cNUb7QMxxhX//edF9oL71kimaKTVdRcsqRkJ8BFHlP5EsJqcbfL
	WYeCre0nGndeletun90+k9lKqikiO+cxc5m0EkxE+dc2cxBffXtcu68f5nghqXNKwzpFTZ3dHZOo7
	coRJaKz2is5Xt2mlDUGmdN90UU0J/dC9eFj6M21OmR50RZ6G9rk9MDJGMm3QtM+qJU0ey5bTuSeVj
	6gpciBLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqw-0000000BwQ6-3Kfy;
	Wed, 16 Dec 2026 00:26:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqs-0000000BwOe-3FfO
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:39 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH900109452
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=; b=nQSDO/Z2RDHyAMwC
	G/49UBrOzNlBsPzppVRVxITxURALtroXrMQtBi0inKQyqIGKHIdXK58JtVxtVrxK
	IZp2qIheKgLUevd4nJTuhPhWgUh9XRQXXKlneh0p7/J8Wi2HnE/Nd7OYj9jOJvcU
	pdW/EM2ByWdGDG7rjpdpXbJqC/0hFUAQvKLPfFwU5hwRrIgwLkpnese61y9zQpQh
	ld6RzrgjG+gF94aiqzTzpx4nTIrNd+4w3Egrk2PKYGRWjPEsbYUP1g/Ku2lxevq8
	/uio9gVjrNhUuiBcADr34RYoo6X1zUy9sAcxEZeQ37uEBSnK7S2DMF3udAfIP/4r
	T/2nFg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3xyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56025714867so19394251cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380797; x=1797985597; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=IF/3M7O27KEPgnEUOZTLapk7NDbALz4vuWWMCRv1LbpVWukgsCvwSZlgqX9DpwVYlE
         cxGuj38S0U1Jbp1DMUIVBdtLYA+iRK83b9T5/K9oudYpn18NK6geNNQOiMqebmZm7S3E
         IbnAWCgD+CM0HNjxpHR8jbrADRX3qPwNuisI1KhzxH1SpXqQ53g2I85ad5sciqN4WXdL
         sQQ/36kXkZecELZb6fiKtoNzpwYtvwzFRwjphBNJ4N5ea3VJvuRqR+z/PIk9hUvuMk1a
         KCBnJyquOl94Ae8+O+B5sl6JQNWp6C2HwplRDoYusuAlWmecrXxtJRLUjCRz4a/lGaH0
         P66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380797; x=1797985597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=U29/IayHBxyh+03hYopXf3PwK5F/YbsDlJPpz/vOYAeoi0CLe7G5pn/FgSRhvlptqX
         JGEWbyEZKbl7OHDIeOl3GmyoGGlcusaarJEpsrlK3OWe4PiXP+9idsjHNtxVEhVlBuik
         AcwGZGGyLQNQld4blVNk7nos51KV18tqsTpnzMhfXWkC5tHeOq9DxT56NAMHhRaX3yTa
         B1erTVeoDv1I6pbiqktemsEM+vwpBcXWZFzOnv/ughz3XS++9m2uKV6RLxLMrtJ9Z6lp
         eGogLRHHa7G8+kiT7/e9OD5BDfAVEiIu6Uc/tGo+tZ1Koxgoe0nlS/ZR7mTQGg+yAoPn
         x9rw==
X-Forwarded-Encrypted: i=1; AL+hErGlPhf1fESY6t3t3Eg1/NXnQR9Tc3l61ZWBoDEKkShTDjxlfoO/0aGYZ6wXdaZA6tcdfgBShSFovzI=@lists.infradead.org
X-Gm-Message-State: AB4q+uG6rysKdB40P1Fruz/TeMPgnZE+bzbq5if7L8xaNf+fEqIzKuO0
	P9uAJa6eZPXjd7Grq+QaIc2UUjWRAmuRjIZHOOeUqw0KOOWv2086mr6BeiU/ectDUyBvUgxMvZo
	lpzrRXlxPbiXZ4Y8YfedL5hFeSILXCceHYTNzO/LghufcbwHtOoaLR0yjwgws1jWwKkDHh/JTkT
	OU
X-Gm-Gg: AZFdTZdrVG/6jSNbQhba+O/wgFu+WDNMY25Fcvdy8fWWpQJMfX3GjgYKQL9bu+86yBN
	NovyTYlaxuiRDIwjbCQ8DCJuxgyR4ZsilJaTHO/leHzecFG2qQ7LDT/L76rspO9rtx8hvDMgUkv
	p87YQEf+tEPKhK2Q1lBOS9Un8Vc17KoikF21cd9PqaAD7p5MIV6+SF0oNJY44JUUDAFNB+OhjUo
	DshCYHXIch1fmj55iOyLfpuTj/tKNG/G44/XzYPmhdTL9oCMrgUh/MK0lIsoFi5Z4MohMqaCKOg
	lvxMwONXbc7uB6qsh6CHjq6eL6worW3zIzNCsRfpCWWqWHd3fAOR6eb8iexgUZLshjTY7ErOHsW
	2BrwyVK/YOjQo/KqAYg41ep7Q50/j3vdzGbe5fseRvm0zFHCXmrPySmSRPpFbkjgJAdCZVvY7bw
	+JjrViCtWQdgJp88s46WAxA7gRYcOu/kj8cBgHkaoFHayRlTp9JwHDWXlo1RubC77RPXztRiGJ
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719691cf.31.1797380797076;
        Tue, 15 Dec 2026 16:26:37 -0800 (PST)
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719091cf.31.1797380796563;
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:14 +0200
Subject: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wAXlpGxTsdLJjafYhYuNbVjlVVvZM5CPDqBbpmjG8RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoVnpgW56lhKIZcv3sTqFimpGAYIv7UfzCG
 F9bFgWPIJ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1R5XB/9RlYXT/is9Lj0/Qd/vEGdpYyX/qKjax+UZ5PXq8RETH7UjvroFoZ6N5QrB2bA2m3zqqCg
 3FjfQ2IfK3HJnZOU7YglMK2Tmi2myEj+3YQjXt8CUNPxkspcA5kudjm5qkeepD2OMfuIEAC1Sly
 BMY65TL8dfTtLEIaos+JOqORRqswy1DbQaZ0gy5eZDft5RvQ81MraC6PPW/r9zfHaMpakzln7YA
 AeSGufnJgbq8A/++juzbOy9sNhqFnSLgFfk9kEuro4EzvC2EO2Jw9MYsVBe1gvAM2yQp6iiUmfM
 4M1kfRWqBkfGfkw94KQqUwFnk8B+VUxmpP8DiPHSMapehBlb
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXz999mC2BCFNW
 /I6aH9OcsefI7VEURQFYwpGhZqjZaCpChIdOjo2rGpLASXCBVteCjLsXyVFcNSiIN3Cy2YmmBX7
 TmuP5UZmSlxoR8LJqVQQrZm+F7xr2w4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dabe cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 3n7RrUXNZ_VIj2JadWNcCNK_Ls1bg8zU
X-Proofpoint-GUID: 3n7RrUXNZ_VIj2JadWNcCNK_Ls1bg8zU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+ew6AQ3cOfk8
 IjXZAditdm+v3jPK/ViOvYKTA/WUYT9bpBxNJCCzZLaXzsYx27KluXBTqLv+cU6HOyCX7ogrRiQ
 qfkrQIW1IMMymw+gYiLYt6NfPfC/EXloQ4TSKskdgApCFi0HBzPEpaJ1z7eABoMoUpKj+tgDGfC
 NHA9IwgpnJC4iLjKOgRAHUJWDU0VIbhT3b6JWQ29WYP+oCmZ5Inwn8vAnE+d5mKn757FRfl8DYR
 ANbRpf2tFP+IZQmb0gIYH/t32E/g73ReIJpRbS9hL27e92vG8nHy0s/axe4nf07CH1L2LP1awJl
 NBmI4isR+3sgf+uLi8wQw0/MJdAIBjLPFGQS+O9LUJ/pL1hdLYvqCn1nf8dHmO0N/+chUkfAt4t
 kvzsxHxiHpx05qd7A7bxKAEZvt8LZwa+qxuUkVfJfacPdR1k2qc9yTl3lNTPAKVyXL+Y1gKTlnF
 r5CoDfP4aAbEqhKAa/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162638_815785_E654C477 
X-CRM114-Status: GOOD (  14.03  )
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

Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
to FIELD_PREP() every value lands one bit below its field and corrupts
its neighbour, so the masked write-readback in the SS PHY init reports
'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
the whole register value instead of the masked fields, so any bit set
outside the mask fails it too.

The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
[2:0]. Align the masks with the documented field positions, rename the
LOS field, and pass only the field values to the write-readback.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index d708f06d3a10..e3b1e7a1666f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -63,16 +63,16 @@
 #define SSPHY_MPLL_VALUE		0
 
 /* QSCRATCH PHY_PARAM_CTRL1 fields */
-#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 19)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 13)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 7)
-#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(7, 2)
+#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 20)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
+#define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
 
 #define PHY_PARAM_CTRL1_MASK				\
 		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_BIAS_MASK)
+		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
@@ -80,8 +80,8 @@
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_BIAS(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_BIAS_MASK, (x))
+#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
+		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -412,16 +412,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	 * TX_FULL_SWING [26:20] amplitude to 110
 	 * TX_DEEMPH_6DB [19:14] to 32
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_BIAS [7:3] to 9
+	 * LOS_LEVEL [7:3] to 9
 	 */
-	data = readl(phy_dwc3->base + SSUSB_PHY_PARAM_CTRL_1);
-
-	data &= ~PHY_PARAM_CTRL1_MASK;
-
-	data |= PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-		PHY_PARAM_CTRL1_LOS_BIAS(0x9);
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
+	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
