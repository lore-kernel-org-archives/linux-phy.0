Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CE2606A322
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tg3Fclt1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lARa2NkP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXAcOasQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kCJ2Qsj02SBlxefC3hRfs0xKaczRr8v4Lyv3ZOFUBxA=; b=Tg3Fclt1K48iFm7uI3i8H+r66o
	OoGd46rUWzfwtOiPEu2hOtHbJ0rFeEYLLC1Pj6jiUWbudrA/W8GQNWX4MS/ODNt1WM+k3S8sxHTFc
	3Tmb8lLE5I0vjQLJYeT4/uybPw1J60T2YOqzymP62bDvLvrpjReHIl2hvMjMrgfdhqd/TVfj8QXDW
	NHnaxdL3hOr6szF7atfQ6PNpTVJBKqCdgvC4TvJWX7aqua2Wm2hynQDMiAAT6nZHbeJf8OJpDpVys
	g5kb74o0rQyw86WRptCrNt/tBOyNV61QCaDPCw0e2cvcctGuPa7DWZezAtP2+LrK5zneFyQtwrFEW
	ru8IXkTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrC-0000000BwY8-2ttf;
	Wed, 16 Dec 2026 00:26:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr9-0000000BwWZ-2jV8
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:56 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGDjH412694
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=; b=lARa2NkP0m1qXzd5
	gtDt302GqxtuSFzuEH9g6dXImfA9aEY6TegQZSvl59dNXVisFW8In/kAPH8LcGgX
	DLM/Ih+c3PMzkUovQHP/ctww/IAKJ5rSj4LIV/2X/QDJazP/ZnAAvnxJiBSfju45
	FuxAnGJBDHzfvgmt9RtPPUMuYxcCi3j+VvogxjCp5hUf/MPBQr55Vk9APXhse/26
	9tlee3TyZ4fL8SoKBsb6JnuhIjX966VjXQTjmYbIik5mrSUvEJ970eaGVM+gnJXA
	kZLLEBlSe4AsSqcmLdrvUeqQyyEet2hoCFJRFfZZyPCRJF842e50b2eXSR+C89yP
	2NQduA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so26397671cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380814; x=1797985614; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=;
        b=eXAcOasQ0/wax06olXRecLkXWevN8ZpHJCKMK6Xcyzc+ilYwjP1vkDq1/Py4llMxXC
         4CDtTuYsy6lKSsI3C/OiJlA8nI7IcPoyA9QzXqQ1dgHBsVtpJnMfZokw5k4GJNN8a2Zz
         d7oOx961DuywhkffKu0SZqIpE7tSHaXMQRxeFjX2U/Mvgw2n/fHC4OH4FkzlB8/l6Ez2
         s+/4GCCRqy2LlzPkspDgwwzQrSXfCQDACIymEz8xBxgAW+yU2SNlCYOjyxaVXa7Ijnnx
         Zg2l6E7zE+1bXemhfJyjaBaBAPRtiZ27Vs3BNGazM4ofgdNy6AAyWfV5q3VOBK1OM5pG
         jPfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380814; x=1797985614;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=;
        b=FlqUcS/P6ojzVpxwPYHVfAjZaCqZMxIy8sLbgaojnLvBU3VqMxhnYpj13chNO4Cb2c
         nP96gq6plJCQngDLo+66Do4lQWaz8KiP1B+gAXYDM8+SHuU7V7ZFZkRJQOpBXoZpxYu8
         ikc9yF+Yz6aVmMBOxuTkvdqXmXQotbCJFZ0jtHvnU5ZGlStRFtrgjF4ECVbLHlwVQOP8
         3R9/t6aQY3bCRYrsEefnBeEXjy7cYPdWG03CUNqyqWuApjZY37EHhJGIa/+RaLV4HWM5
         KJtHs6ouh549GHM4zhEjJHIATdKCfT4sqfq7voML/oONhNipaXANzbMMevKQhG67HGj4
         t4Qw==
X-Forwarded-Encrypted: i=1; AL+hErHtpmTf8aUbKT2WRwEgwWY2xfnB4r95IWTAO/HZ3Tdd+1AzfIPO2V6C0fh+nctxMt+LgegGqsGlM3k=@lists.infradead.org
X-Gm-Message-State: AB4q+uH8WhWsQEeDQo9PcuNr3CGaqQiQeoVIVg5ZLIWQvruBlxdREti9
	lb2PLQB5qa+ZRAOZOVr53tr27TWoZzCOsTAhLGNhHCuhKyzrNN043PVrqnYLGXlkH2SDJGzwp0w
	2TzRicmfr/AD87LiVpQdEgIwq5CCmgOGaTmV0G4ieJnsJciCoYaebMBloczXPCKHbUdo9
X-Gm-Gg: AZFdTZdtUuRtLgyK3FMxDaPbBGHV/TsSCi/ZAOnjwA577cC3YGXjBmSlZO03Nkolkmn
	rO0/UWocvwghBu1DigkFl8MlwIIElUKeFD9H8e6p76Rzen3iDjBqdMlOPHLrl+kuNYxQK5E508t
	tsdkZ+ArVBU+B6sklcaz+RpeivM3v+/e+2TFoFl3/uqeFxpQpSgfwV+i6TeWWpOWp7AKE0/FwWf
	NslEcdNt8kKax88ILOJTTRwkDOkIikPZd1ltB3Mhlwe148C9UL1eEq6Q+wwgW52CseBBeuwBtr6
	T6wPhvS9EyvNJLRCMW47CSzspgLij/N2l6KU+1+zt4kwt3vPJv3X+S02pn4S8c4/fr3L7kwvGpB
	FezRk/5jqoVdIe+MFWKhpE1ekQi3UA9DE7nkRnBexoYb/C1XaWZ2TY/zsYbEbCiBGxcoSN/yM6p
	GnKLZNYvDMiKld5OvMP/wYnJ2bb5B1IfnkUbu6PZ7w00LJWbfunAeyYMr7Ysl5JavUiS2ckI2a
X-Received: by 2002:ac8:690b:0:b0:560:23dc:6065 with SMTP id d75a77b69052e-5603fdfd6c9mr6347941cf.25.1797380813951;
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
X-Received: by 2002:ac8:690b:0:b0:560:23dc:6065 with SMTP id d75a77b69052e-5603fdfd6c9mr6347721cf.25.1797380813449;
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:22 +0200
Subject: [PATCH v3 15/18] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6917;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ukwdTxBKUC42brVoHMw6gtCbrU148TenrLzOfiKhhmc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqslGiSfvfpTHiCiRJuHkLeG0gtBYDRLEk+O
 WziBWGLn5eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarAAKCRCLPIo+Aiko
 1UnACACni9d4szdXzGDfvH7Y1etB6rTwvMuj68kh6jESHSANUniev9VZ7BuEvzuHK2BAh6ZbBgw
 X6rrAAVVKTRjlbUh6eaPnewAsB14y7+DFR9/d3WXK0BwbB96FZPkPPNx1wCazXY0HCVLWdoF1cw
 I35TWueiWcT/+ow+mC4QfxL6gn7R4pguAKAXeQyCUaTgjdSRLccFzkE6CFjUdPS4NZrS5VUb6Lo
 t9U7UvKiPcL7jvffuEbdIauAT8FJCj96wDzxSYSVbyoKMEf9ahRaMUxnui9oeKfyhsqC7GFbLcT
 EN4Z+yBCcX8Kt53pDSZ4/glX5Brt4Lxoyt1vD83a5so4NXe5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wACGlC3Mh2sYuOZAWwqx3sXQUg61e74t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXySYYHfxPGdPq
 2zIfpph1voJils0Wf+j1GDNRu1dA1tLMmPcaWq6hlUkw7eG7k00AVHEk7jY4btwnnNOmU8c5IZl
 E9SP2Ez/uL3fC9R8ett19u9k7kUmrrY=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dacf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=wyHhOgjo-a5JaYr159wA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX7o2r1svAYS+y
 H53VSkqCXjpsvegCNLCA7StgVbXf9Q8op1QeSJjhJZhTusgBhD0j34FJHojayVaUsfAiiEY0kMq
 vYm3WwFRwcB4c0ktj4fsaeuWtPXIgeCnbFX3SD4pJp0DSAHsqlgzyFUGFdvoOdo54T7gXtwrK0W
 xr3v0I4LnZkV8E5KMIZvtXnwW1XaOlmBcWhOpv/u04SYyroROwEr4/MVxhbtKOMUVSiEzw5TFQf
 JkuPrEZTcrEyPjrfZZ6nX8zpvSifZTKZVU+BkPLoYGhX+ch/tbR+XPJsou+Q2jhjdBWDR0TNnuB
 CGJWd1/gnkqBUoMWKLAM8KegWYfLD0FaJdaK+IwBDX6S80zTPvs+qRxDYQrkmZYrpR6PdJfe/KI
 +4dkUlaf6Yz+2+MmefrQ2im/pRBI5lHRMVsL2tWhpAOBvL2UsARv7YZABid9R9b2FY4MpCGTsu1
 yj32Bk4QdM1QxEmi/Zg==
X-Proofpoint-ORIG-GUID: wACGlC3Mh2sYuOZAWwqx3sXQUg61e74t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162655_707178_9D00DD28 
X-CRM114-Status: GOOD (  21.42  )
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

The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
never enables them, so the PHYs only work while some other user keeps
these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.

Get the supplies for the MSM8974 PHYs and enable them, with their
loads, together with the PHY clocks. IPQ806x has no software-controlled
PHY rails and is not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 93 +++++++++++++++++++++--------
 1 file changed, 68 insertions(+), 25 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 8abe8fef4401..7796cde9dbb7 100644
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
@@ -117,6 +118,8 @@ struct phy_drvdata {
 	u32		tx_swing;
 	u32		param_ctrl1_mask;
 	u32		param_ctrl1_val;
+	const struct regulator_bulk_data *supplies;
+	unsigned int	num_supplies;
 };
 
 struct usb_phy {
@@ -124,6 +127,7 @@ struct usb_phy {
 	struct device		*dev;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
+	struct regulator_bulk_data *supplies;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -249,21 +253,50 @@ static int usb_ss_read_phycreg(struct usb_phy *phy_dwc3,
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
@@ -292,8 +325,7 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -304,16 +336,10 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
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
@@ -345,8 +371,7 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -357,16 +382,10 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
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
@@ -484,6 +503,15 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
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
 	},
 	.clk_rate = 60000000,
 	.hs_tune_val = 0x00d191a4,
+	.supplies = qcom_msm8974_usb_hs_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_hs_supplies),
 };
 
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
@@ -527,6 +557,8 @@ static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
 	.tx_swing = 0x7f,
 	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
 	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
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
@@ -584,6 +617,16 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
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
