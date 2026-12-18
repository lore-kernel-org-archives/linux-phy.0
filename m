Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281E7606A33D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BSsnw9x0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeAyqgfW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lb/hV8rT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oHHdNmdpG9wMBOid0brv9hiIIw+eFZjfEGIdTjjWODY=; b=BSsnw9x0wAf8xa6wt13rU+GXxN
	Iv+NRek8ocRh0HbqoG5V7YoDcbxFkw7AaI6Y3Cu5SbVJY8xo/StLpjbdij+9sQHrk/XC3YgnTTk/p
	7pnOt8x8HwUO+8xSdFztoeflTM2Pae0S57Rpx1uyN9cAZsRrTGj9lR+aeMYgGAWRh2EZzto6GJMIk
	TDiSl0HQcYte3fPLMrxL4kWplZp31tRJIwOjkEFEstjpsPkUucArX+a0AndO7MrDrHmNwPFrFJCWy
	MCKSZxjPfNnGn9CS3yb2AMSISlKpxUqjdD9qdE/bvCSboyy3Ek3529hnUqC02N8esayF0i7pI6lQf
	hZnvpbaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAV-00000001Hx4-3fqp;
	Fri, 18 Dec 2026 06:10:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAT-00000001Hvv-14A8
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:14 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bXID3234046
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=; b=QeAyqgfW/gOZYIe0
	4QcX+GgC9OWtAbtvLGz3HglrLWtMOwWc7sJSS7aJDV5NKC0ZMeVHLL3bzpzJfstd
	/Og/mbSKb9Lw4CsF1pdzPVxkcxmPIpvJ/KOfsZOs9oytloCWLINuIbghCkQJZ73M
	EyV9GfWMY8d3ZabNM4NNCKS5PIavzVHHmFoiaDy6OAp1d1bmvrokjxdfZNWGLvGw
	ADbRUYkESNoR3l5DU0FIQfC2Tb61zmd788jae/frJ/9ErvrR3KPRtFa5DZhUeAaJ
	TwUouDH3XHI9VapGeUF3dU+YL31xhXwU4nzF/dVEMYMGIHDlmw0NjTKcpWlgM6VR
	6dQu5Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u970-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so440621085a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574212; x=1798179012; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=Lb/hV8rTzP0gtO/qdei4CKjqNiMCVvFu1mCT6FjcC/oHYQt+neXUrZaoLAJsW/xz1i
         8AguIlT8j1f2KcHAUqaHWO/SH+PYISN6P9wyx624Em6oKto5Hfq8fFQ7j82zQ/bBO3M/
         ABrD6CFEWkpDE4IDFB5rgDtAANe/X2eG2+RqyHCss4rEq091lvUSGqHmz+HhhqgG1LXW
         G99QAMU5jHVCJKbESCpCkx5R1sA4abSG6ZwfxMzWr+qT8tba0wdysKLFXjovt9h4RGMy
         dHnlLTwchv8ws2cURIP0tQQeQhz60gqD3dKuKZN2CLH6SO6V45Dt/6uLTy2h1RiT9bBB
         KvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574212; x=1798179012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/TKGuJsBx+9liNljl/t+BkEzga2Qa4w7kHlNtSWp6I=;
        b=toOhpuzepQhDvj7PFChEPxVmc2fMApmVaDiiH0Ey5IK/nIlM1mUrH7Vt+L0YdPssc7
         3mZNS6fSPTUqIvKF64d+D0ExR/jYnZ/5VYdRCxsi8LYkAUgkP8aHuAuarrQZsOy4flQ8
         H9alNvfnBtcEvaVeDgUHc69p4B2Mo1avp8bIYtfz9KSbUIGLFkR7AF2VgGxCQIt/tPkR
         1RWRxfuDVI9jyvVMxkre3HD6KIlc6ZymqLAPEtYUZke7Tfp03iqo8dV8V4duR59WV39E
         j1yNCaPRKQ1ZSifBdVuypMCgLzAj2nF1LzDfAKo0QqDCwg6rOIlpo9C1U925nU75aq8a
         +kGQ==
X-Forwarded-Encrypted: i=1; AL+hErGt8XvR5Ii2/mpWliFc+LKeUHxIkVdTfEPSP10gg6QS9o4nH5khs04+YvKfNWkwyYwITi3TLYp7zro=@lists.infradead.org
X-Gm-Message-State: AB4q+uHOgikc5fkRuqy7QN7CFmVTiBJOKQ4seN0jldD6hIe7RgofKSSA
	4i70H3NaV+j8v0xOukDZUXpjqozQW3FvQUnB2L1xNkTzQtVuMY4OY8EpKHWjrTUa6MWPAhs7z63
	Ep1nmolLaFhQWUMXwnX9FbRiWa3fduExQR+PLMafclc1cEa2hWnJ2aTd0XTVUdvkBdOXx
X-Gm-Gg: AZFdTZcE136zvIR/PbQ/EqwHjF/8glPK9d2Q3yUA+dGVnfzKs2fPYxo769sYZMziByB
	j22aHomKlyygszUpUeN4Nk4UshEPcWwcwvp8aC0DI0OD7RqEljkcTnqibsgoVRddSZedUiceLwz
	G9r+OcrRmRAOgFcsJk/RLkN9Gd6aAtY3MVc2ALUy5BM/UbCnZFZCjp5wcAfYafgSENa8biw0dFP
	YI3E9PRsfSZnNy8cnkRZ+8poAUXIH4Z/c81Qq1+DeJM1XLmN6HqaUqN4wDp4EergsOzn6BQl6Fi
	ncg/LTatfotwQBfN0tUW4vy/sH1s1DYh809+zgBc7a6kokpkwHGoJvzhF4EQQi4YgZEmkODsHYF
	sB5imEy9Oie63xAKHbRAqoAoaswfsrYnDZJ/b8yReouKpic9VvAZM7KZGxh5aqnSAl2NeTibV40
	0ZiF0CNOh+Y4JOmVBD8l4ldQ4BZaUWPWm3mB412D6DW2f2UQTK46o+7pF6Sq/eJ0NyfdNqBQuN
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601095585a.45.1797574211669;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93e:fa30:f1da with SMTP id af79cd13be357-94f12ba04admr601092585a.45.1797574211085;
        Thu, 17 Dec 2026 22:10:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:35 +0200
Subject: [PATCH v4 14/17] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
 block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-14-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QQMwhdZfvJGQe04MWKGV6WtWG9M3XViPKUlMRoFvwLU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4jWViHsLAyBASnjL39QXMvHZtNIV8mGW5tO
 eBF2TrCTeKJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIwAKCRCLPIo+Aiko
 1U4iB/dE83sS00EqHs1cBDfHOuK54e3U6O5F18pr8GyOvkVheBSf3+eo6xEb3n3L+aaPjwIQ4RI
 Fbzo/rdLCe+9UWFZMo5tt+lKVBaiMy7X+6+DiNdHlK1qChUIaN2UiBhZK4jYIlTqhNaK4uHm715
 8yAKUMP/uFbWtAPh2BE9Tol2zmCqLY3vjB0lwyyE8OpCjXdJOYlRVCCZO1+EzA9k/oUu4WG96An
 SBJ/23QSzP5iAbHhzc67gSEmJBiifOWXW21/1M90mJSLgyfj9DsQC6+fhPVghXD+iBiUjH5vA4b
 Oogu7g3vZvinTgMiHcQ9nn1rt51esP/u55NGH04bT8bQZno=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Wm3XVDvJAGFl9YR7UkLQkB3pxt2KpQNW
X-Proofpoint-GUID: Wm3XVDvJAGFl9YR7UkLQkB3pxt2KpQNW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+6ncqJAvj6yx
 5i8ZSJHjYEbVMpCOmNTUcjzuPIak1iLy+lumIirkUMWDjHZBBHE98tiQN4uEVUeuEHlOE0n8E86
 NrocSvPSCQ6/LAOmr6zMRkSZ+r+bGdwlFYnXNy7ota+6vzguaRhBS+mBlsXqD0yUuT9eHS7VYAq
 Vx3uljckTTF+4muO5Hjhy8dCfuU6lwSXr7lB7MKVWbAV68eKD99xeT1JKDFekPM8OzOU6IeamEX
 PXGYuN/smnIIAZWveCye60gpPSFLLv1xLLAkAGxK79YTB8SY8BDYwpLf0XUEY3dU3Yv6amH2spj
 CpYdH1pRU7n4bwEWW4I/b7hN6AZNyIGh3ntMvkCa27bpHRdMuqu3xDq+VllAqXpdzn8KM6V7Ahu
 0KVDXniqpxIoM3LR6b1/NAtsCPSku0o90Mk7ZZHnBbYwOGj27ihOC/GZV+0v2hITRquoKRiTbiU
 W72HkiXENouq4+GwBSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXyoywg5Ad6tre
 pjKJPOhjVY5wpc4qJn4PxPDM44PV83coW/O25q/o5m1OiiMRvskYSJgCsvKUM9sFWhJsWUB+eR8
 X62Z0ZZE1aswMVBrbcXCQYUprJEmtv0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce44 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221013_308567_6B74B8AF 
X-CRM114-Status: GOOD (  17.46  )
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

The MSM8974 SS PHY has a block reset in the GCC (GCC_USB3_PHY_BCR), in
addition to the PHY reset bit in the QSCRATCH control register. The
driver never asserts it, so the PHY starts from whatever state the
bootloader or a previous user left it in.

Pulse the optional PHY reset before initialising the SS PHY, as the
vendor kernel does with this reset on the related APQ8084 platform.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c8a6f6efe9bf..e4098e2a02d1 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -8,6 +8,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -129,6 +130,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -387,6 +389,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
+	usleep_range(1000, 1200);
+
+	ret = reset_control_deassert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -501,6 +513,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -618,6 +635,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	phy_dwc3->reset = devm_reset_control_get_optional_exclusive(phy_dwc3->dev,
+								    NULL);
+	if (IS_ERR(phy_dwc3->reset))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->reset),
+				     "cannot get reset\n");
+
 	if (data->num_supplies) {
 		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
 						    data->num_supplies,

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
