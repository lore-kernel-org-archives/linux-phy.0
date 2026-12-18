Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B52606A336
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QmnNcdVN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S3xIJcnT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWy/avub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7jMMDD5nV1RPm6PVnC96goNv6QHtMw9pPT5Xqs2D+Zo=; b=QmnNcdVNGnK6XQWMyVkxTSOxyy
	61R+nyhBGTUIp/mz8bkQUTQNteRnCeVlqvNzbnei7WXC6tNlTQ4ydzhRIZT2knfvMdLI7hNdegds5
	FYEXo3Kan+TKVqEmvtTSBaKkIB7sMnAIxVgjKyHWBNSZVVk7tCo8pcBee4qJGZAtKA2i7fayKyoSl
	7s5+ZnYeV1RO4f2txQYoEFxqlrMdf4T3y5idmdgY0jO2JWFuU4hhsP5HmcUfNkb9/gD/JaG/qo72j
	Y/MmccCaPOioQjELVTylbdoXbIwo0d7MgR2y2TZM3UFyoBOjfRSidLLRILbTj56RVQCP/LLW/OLfX
	kbklyVAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAT-00000001HwB-3CcG;
	Fri, 18 Dec 2026 06:10:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAQ-00000001HuB-1i4p
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:11 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A3fT3608410
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=; b=S3xIJcnTro+V+FwI
	ZsczNUAv9DoLYJ82KjoP7OAvCNQyA3torgZ1Hp2jxQi+7rgwKjvtU0biuv/CoPKY
	gUHLmXkljGO1oMcMSZetwg2MML59KO+S6UOc4P7J+/applnaHgrfyjk8gJNMQ7l0
	2JC3WzDAI5ReTh7ph3/0JZjLgutPgAbfFKGU/N1FauvFrpMrbR5A9wRFy3R1/QlD
	J2u7cmlAqAoJBjhjmY2NG1JW4OMy/kk7AIOqWn+adnoE4bzZWOQ6D42dk9RnorkR
	DOVg5UMx9UE4PJlGGqs6jw7nhLLFRvsq8nmkc+VUWfcF2t6JF4V2A5hvxrOyKeMn
	f23BuQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8ev1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:09 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243bd38af6so39683666d6.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574209; x=1798179009; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=;
        b=RWy/avubN5QBQsE5In7qCO1Yn7i9NfqZJyM6PwEXg3YKFTzpfYkFHB4BAfL6tMJCnk
         YiUgFPKBTP7FrpWrvJeIEsKHDZVLZc2z2WBCbrobNIkjn9XMhepAYGUexo3JiXM3Au73
         J9muG7b3WAGHLJ4AQxBxOoe1tqobNzmWqTpT78AtT7ohKSIF1uBf6IlHYI8Ls3zZu4BK
         Q+zuHsMwL23gXOcH+lYrpTFI/7Ll76vsfG8lbsIOGiEWpwIubV0Pq9iUPk2D+2qzJzHT
         r/q3SS0NWmnr+qUixzxD+x7cqkUU03mYj2GpjxatfycOlXv+k49AUsAeTANyqkCyWm84
         xBow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574209; x=1798179009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8e+OHv0gNz0Z9YYOEzxJfPoFt39if4aFmPLMUrGHN7E=;
        b=hffA5UhuwQe3TTDwTbH89LxQrkg2f9ReZnFHB5Iwpo9198/Sg4Lproz8c0ZaU5YvxC
         SiYyytDQ8ulJUbhpD1Z1bJZcTrRCUXuxhEhmNZikhPf1BHtZFrht9GUUql3F9ZYgi8IS
         7Ed4nNR2irGxv7Dn/ltyjtORVx6u6wV26qZA6DKM6hyYytF8ZlPY2gtJatrFGJVe6ksi
         +QKtrNJYvzHxsjUPUynBtTHp/opuuu7JAKmfn0BFvvMio1r+v3xOT5p5pBGKu0y7zFRR
         2RGf0Xf698wJKTxVJ0KRZ2vTZnJuekyU4UCDX8ukB8EE/eipBzJ3/uk4hmqNBWFoK8/g
         6CJA==
X-Forwarded-Encrypted: i=1; AL+hErHl7Gm2BMUKvNMMwkhSVnlrvCj69zxlx+MdmySnEN7TGEWVUfAbiE1KmXerJ8sYdRZoZWFivntzTqM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGW9N5lIcmgu5EpePeJ2vONC3J5hAqFzcqZ7ZvrKEo17nu4MuuB
	4ztANQBHHH/NQTHwe3iVOpf3GP4VYsiIwlTtHzTdgIJ9vz5dSk9zlqlIPsmyN0VjlDKFBmN2csA
	+6efGc0azmimmDQI/JWvqjMrFsRW4zy4aMtYNCzNAe+L9txi0z4+Z6rluk013jBThAFCp
X-Gm-Gg: AZFdTZeMt8NxpinHLBvFHCuohb9Ij+dZdeol1Qdf9BwBs8wkLhR1SrGF1231lIzjsDM
	/SNacIJ3iQ1NpK4qYKxPbSQd4+uuXr4knvv/zOcUG1HTQqY8q08wi9xeI1Axdri5DChDiap7zs9
	AvHm47EfnoeGebsYhVXPhyGnBRJEUJf2a59u39XirOb11YTzNcA/eV/O+s3dtuyCkgHh8y0HuEo
	ytVIh2ZpcQezPXS3uoU8iOd9fFB3QGgfFiJFNQhzS6nrLuQBNmGtq/ZeaNSjEwAE8qucFNGwt/D
	fyj95Tvf95OByy5va2+AFLQXrT+LQGSh7/7ZaIIsCKaV4Ey6nQET+k01UFTV9LEQZauZ6VNBo61
	DTkXFZ4470srczhqyQ/aivoS3tY2ZmfGYrhcT/BnabUi5qfKpGl+Y7mZFfRlHCybfxsq7MuTLwm
	RPsxZECAIYCaHSxKCImOqSzzsm34LLz76r1mDdPoAgDtLrUdOqj/v6n97jk+rJF6Sp5ITSNLDQ
X-Received: by 2002:a05:6214:e85:b0:920:ee20:af2f with SMTP id 6a1803df08f44-924532adb95mr90993636d6.6.1797574209028;
        Thu, 17 Dec 2026 22:10:09 -0800 (PST)
X-Received: by 2002:a05:6214:e85:b0:920:ee20:af2f with SMTP id 6a1803df08f44-924532adb95mr90993306d6.6.1797574208469;
        Thu, 17 Dec 2026 22:10:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:34 +0200
Subject: [PATCH v4 13/17] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-13-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6991;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tJTeVkgO1V2oa+VdLvTamanWxsSB1mRaHshG/ROngRM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4iMMm8XSWGVuJOq8uwPxujZ9p5LU2V6C0U3
 /ayWIs13KuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIgAKCRCLPIo+Aiko
 1f4qCACCpbul344Q0HKuJj9ZxVMJyCQACffKCUt/FmsLfvT64ZH3DXlEfSTh48zkKgzXXzECmkV
 o8tmYuLoHxezijBei5s4jKvDr1cbmIQKPrOK2bUi4UJNPir/m1hQE9iV8ne/9JTqx8bq5IGlX4R
 fhaS6NHloXhkFiG2Jbsw/3XuZ0ogELT9Tzr4XVxaGxrkewze+1Pz2kkfJL5hs05N1ZIuGt71F6Q
 4opqDhrmrRNGLoAExN1dJ+wxZq+rX+7wHSfrUCEadkDiGukjTzkZpkYAisxWAwe1Mb+pjrbyGOj
 Oaip8ACqio3LNseGqc38aeKEHec1YQ+RyZl0R1Yl6/Nnns9r
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXzbzwWgNt0HNA
 jsHerTs6nA0AZlGf9P6rwP1USxSoreiwF5CPAgk2Vgmvy3q3ezrSpl3nJmdMvsjDh3SqKoTGSPp
 GzKWa4DHrz3iLj4mOH6CV6/viLw9KSo=
X-Proofpoint-GUID: Gbvnv7hw07mkzBENg1f3T05fJ07ARmNk
X-Proofpoint-ORIG-GUID: Gbvnv7hw07mkzBENg1f3T05fJ07ARmNk
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce41 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=MXCj6J2x2xs6DkgNcOIA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1aEq91frezyv
 DN0013ozX5USOZEeWcqb0quyvanWtz/lczHPgHXWDEssJZ8ykGKDL6Hs7bfTmq2ej2URDSUoHHm
 VqAPcbDus2ji3ECZYwvJZ8PVmLcG0O8Zt0WzcECGx0tPl59WdxngEb7/77VXn9jrm15Xd7QOVgA
 fUaA9gY6bb9yKPBGOQEGCFo+GKX8e2paZmHahxXnairK3MBKbxk2iaE+f71CwcJEyQ9TlVJ5rDL
 VSFO7fLZ8q6/VLX2usM/HtcPR6XgkFMSgqD0/f0MeaM74Av+bKkVsxAYJTWYAuCm72t/HDNG3TO
 i9cKIffsRrCC1SHDlbTfnNy+3kkzEQxp/Lu0LC9mzC9J5/Ww7f9H30mC/58yZSzpMvfwlZA9Egj
 yR7RxLYsv4lq5ok1T3Iamn1Uf7yuCFhhUUAXL5JseKD8x3ZCXZKI06RwfMOW5bmvnPfq1MNEe1A
 Iqz/Uu+SvFh2YcZnpzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221010_465307_626F4F34 
X-CRM114-Status: GOOD (  20.42  )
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

The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
never enables them, so the PHYs only work while some other user keeps
these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.

Get the supplies for the MSM8974 PHYs and enable them, with their
loads, together with the PHY clocks. IPQ806x has no software-controlled
PHY rails and is not affected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 93 +++++++++++++++++++++--------
 1 file changed, 68 insertions(+), 25 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index da4ce46ef61e..c8a6f6efe9bf 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -7,6 +7,7 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/regulator/consumer.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -118,6 +119,8 @@ struct phy_drvdata {
 	u32		param_ctrl1_mask;
 	u32		param_ctrl1_val;
 	bool		ref_from_pads;
+	const struct regulator_bulk_data *supplies;
+	unsigned int	num_supplies;
 };
 
 struct usb_phy {
@@ -125,6 +128,7 @@ struct usb_phy {
 	struct device		*dev;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
+	struct regulator_bulk_data *supplies;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -250,21 +254,50 @@ static int usb_ss_read_phycreg(struct usb_phy *phy_dwc3,
 	return ret;
 }
 
-static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+static int qcom_ipq806x_usb_phy_enable(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	unsigned int num_supplies = phy_dwc3->drvdata->num_supplies;
 	int ret;
-	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = regulator_bulk_enable(num_supplies, phy_dwc3->supplies);
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_supplies;
+
 	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_xo;
+
+	return 0;
+
+err_disable_xo:
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_disable_supplies:
+	regulator_bulk_disable(num_supplies, phy_dwc3->supplies);
+
+	return ret;
+}
+
+static void qcom_ipq806x_usb_phy_disable(struct usb_phy *phy_dwc3)
+{
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+	regulator_bulk_disable(phy_dwc3->drvdata->num_supplies,
+			       phy_dwc3->supplies);
+}
+
+static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
+	if (ret)
 		return ret;
-	}
 
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
@@ -293,8 +326,7 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -305,16 +337,10 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	int ret;
 	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -346,8 +372,7 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -358,16 +383,10 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	int ret;
 	u32 data;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -485,6 +504,15 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	return ret;
 }
 
+static const struct regulator_bulk_data qcom_msm8974_usb_hs_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 19000 },
+	{ .supply = "vdda3p3", .init_load_uA = 16000 },
+};
+
+static const struct regulator_bulk_data qcom_msm8974_usb_ss_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 23000 },
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_hs_phy_init,
@@ -501,6 +529,8 @@ static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.hs_tune_val = 0x00d191a4,
+	.supplies = qcom_msm8974_usb_hs_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_hs_supplies),
 };
 
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
@@ -527,6 +557,8 @@ static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
 	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
 	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
 	.ref_from_pads = true,
+	.supplies = qcom_msm8974_usb_ss_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_ss_supplies),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -550,6 +582,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 	struct usb_phy *phy_dwc3;
 	const struct phy_drvdata *data;
 	struct phy_provider *phy_provider;
+	int ret;
 
 	phy_dwc3 = devm_kzalloc_obj(&pdev->dev, *phy_dwc3);
 	if (!phy_dwc3)
@@ -585,6 +618,16 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	if (data->num_supplies) {
+		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
+						    data->num_supplies,
+						    data->supplies,
+						    &phy_dwc3->supplies);
+		if (ret)
+			return dev_err_probe(phy_dwc3->dev, ret,
+					     "cannot get supplies\n");
+	}
+
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",
 				     &phy_dwc3->rx_eq))

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
