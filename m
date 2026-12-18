Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C185606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HUvO53rJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gogvPMcj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW4wFfnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TLVhqZe5DwwBAmmxtYvm+TehAwPMF85F6NO69H6GndM=; b=HUvO53rJmNq+k+41BPh6mXf3RE
	cXCggypL6HXDTsA4BkgrEzEZkUCOoNOhP7wzoIV1Q47v5HwY7lGy6kZSlx9Aug39XXhYbyqLbr5xY
	P+KD5Jju4Zj1zpY1gN/I7p+TNXXlSEQ4vMn3nuC57OD01UbNFyNNyCpU5+ZpE4O1YHzzOsCH+I+/h
	4fIiHwY9Muot1LDLKal3HCK5uyvXt7a9bkP6Mh5j4iEfRoer4285Mqj+1iCr8Db3ClCxEiktvdeNk
	DOiNlRsB3fW4VsG8uPfGxWC9N/UQHmdIQNoR6xGWuIKJRGTAQ7ltdfYT+Jl4NTiXWjeGdnQo/p4pi
	erZ0dVKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAE-00000001HoT-3qyz;
	Fri, 18 Dec 2026 06:09:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA9-00000001HmJ-2Xto
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:54 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bZ0f3234080
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=; b=gogvPMcjyLAHu0ty
	X8FZhDIpigk3a8UdChuz3wP0TWWAOpwpNCIpOhXrcOdET4qooApCfOnXuiGwcWEu
	DkQNQBdyop/s7c5d0sq1BfCuAQEgGzRibltxXUicziWPBWldJDaBxVU1RrrgbpvT
	AJSaq6EVRSKeq9LtjVkLZPwJyWt/HyaXoX7QkPm+443mKAWKbHEsUCOqxcNEKVi0
	sKBMQOZoLp2SULRkCHQmPXnsfJZkzX03EYx6wPRHYnErOsKk6FAeCwtNTBcIwv7t
	hdOJCn+C9jgVuwtJYWeByv/x1ChU21FhBFf7F/fZJ1UXA1OfyNYIN6HfXZCeEuf+
	k0AB5g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u948-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:53 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243bd38af6so39678816d6.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574192; x=1798178992; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=;
        b=CW4wFfnGdyxU+K9BsOcdeAo1/M1oYD0C4vH1qp+fv4v94rsBNu8AOOlQTAkZKm4uW6
         hDXC75D+Fba70892lF6yXb634ggcAn2gu+1gFxO3o5wITeoV8YhylHFl4uqaI4fHHc1m
         LQuPTtOqT8/tbO2aAKZKHhRFw9p4DwnZH59iIZLRvL+kS2CTPz0c5A/N/MVBaQ6Spn0H
         FkjzdfWSQmiI/a0CYRCTwg7faIimLu7F/qubdSSTAyNZB2jdxzTV44zwhEMEnJdX06f3
         oWwxe4OKlU0+KYjsAhMRk261tH1wDx3MYfwdLGIvcu4jGO2RbFzcL/FNdGdJ8gMXOlLk
         Ijvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574192; x=1798178992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=;
        b=mPD+QNAgV5eK1cjZR0a7GG9g3SEbPdTzXmNY/OGdiSg73fiyDFr12INnDNM/zcQOao
         qIvxmTmE/zGuP+ne6uKj/mLPKhX7zEJoP7WgVmSQmbno/FkJQ0j4yQC8GbEbHJiKdU35
         MOSGu9kIAWR+Ll8mAe4Q1fQ5rXIHGh480jFDFGD5u+EhNyVS9LcCcxCu5IOS+2BzlABP
         K5HS1PTA/+3wDW4tDHYeqd4sQ2Y1GBLUKB+UMypzbWc3w4W/Wyfbjjm0T9NB1GnpA5Xh
         fbIsNGyJT4BQrzFMrVtkQ6xk997yrEIX/iXjgZcbMAUfXxJ9W54sALs+kpV4wSbt2O3n
         iCzQ==
X-Forwarded-Encrypted: i=1; AL+hErG2iGot9r2Wo4WeojVUvgfBkPr6rN5vCvlnxkmzoYgDwNSw+mcZxpNpVRKgx+PrDUdR166+98oCAXE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEfZVXWieZ6AVflY/uWWpepXVRVp2HO1R3ApX2lWlkuPca8/cQG
	CAjWCAFGtfo08G0UvM4ewX2XlKXI97lH4LOArU0upePlzmR3z/aY9eSoVPPZS+/vcvRJnDMAiQv
	y7IaQClLIIBWMJx7m26kTVP9Y+oH9V5pP+5/o8vgE/jxe21bhNjcJ8MMQ66uDRplrtqXP
X-Gm-Gg: AZFdTZeGVnRQFya+QQacXdQg81NuyyNn9wNP5nuWLolOMONCFILUBvD5PCjlRbE3/Ki
	X8NfRnYQcEQVqPGsk1iOBv2jV8PqiPq8g0ErS6o3jYGskn+3M3VUkh1OpDscswMiR7+adGCVvai
	QSks9pTIk67ZSjVVPjSlE95Py6vplrsi0iGOZIbyWVJwWWXu89COFvy6eR75sAcu68mxtuuqhz7
	CuHXT4j4dnKazAG1+zqniZL8hBhiW0Qu8R0KHUYrBBM8RIJt2Vowf1ae4te+TvcdlKbRfWavNnC
	i109OlA07N/4/MDIiBQNf/Nedrr0tTqtnfDFnjObWdZnb5tHbyatlig2VH/YeGQWS2lpnwCbBcu
	dmIH1990h7lBlS9sLkN+rEg14KG48hU5NZdLT6iIcF886KGq/Sk3xb4t/kd+cnBfXXKGt4F9lYx
	lSCIZCwZ1pz+RDfvqC2etLXbvY6vqPlnVDZOK879rUKzCOBxpcXrMVGO3YNOHZBEyXKYlMfxA5
X-Received: by 2002:a05:6214:53ca:b0:924:3f41:e319 with SMTP id 6a1803df08f44-924533bcea8mr89501326d6.57.1797574191748;
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
X-Received: by 2002:a05:6214:53ca:b0:924:3f41:e319 with SMTP id 6a1803df08f44-924533bcea8mr89501046d6.57.1797574191236;
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:25 +0200
Subject: [PATCH v4 04/17] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-4-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1641;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DlsD1kaxmMSQVdhynih1FMn5OhyVK2XYiNkmk8URMk8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4dxtpiaRQf61t/8Df5lcRdHphANeSEdxAo4
 wbw7H5T4QKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHQAKCRCLPIo+Aiko
 1ak+CACbbgm55qrzx8Ffc4YB5G70AG13dwSx4aZuHROsZC4NZdNmZtXUUtNVPBX2ZoJICjVq+ll
 Jo0Jtr8uttl1+5V0pJHPgflltiarvk7kQqOGpcSQ5FknAS/MAGPNR91Tx2r3EMQCzEy4Ap59KOy
 wCz5dF5QSlwlX0TSx3lvoAyI3NioGfQV83/EyhiS/MRZzwaD6y6HgHG5grg+3BAGysH9UcWJj0b
 a4EC2ztLZi7IOEu80RYycQ6iVVZY8Yuaw71QhxGp9+xmWNdf9V7zIUwKFyjozqRPa57fNhRVe2U
 v6DlY14Eg4vd10p4O8rgFjV+g4E+a0BpTGhbDq7ifYz0lK1Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: e5U4b7waQ5eR0Nf1bbh7q1WRXpD7W12P
X-Proofpoint-GUID: e5U4b7waQ5eR0Nf1bbh7q1WRXpD7W12P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX4YdiMJq2P3HH
 RyppxWjKXhnEXGVNxbdHDnSQGBo8cABUMKnFDlNzXD903pfcOFum5kA4pZNb7lLdQJ8OySYcPXZ
 K0sMdyjB5kUXufJMRP6SkIzoOCqQiCoktlS5Wo1QdJmMWG1G6ak5989kTC7MRWLbqkVzcmmqY/F
 iEA6xXfhrZk6VkqdKQMfoGh0ArCRG8TtmxZl2Vzys2v5tVd2zH2Nx+vGvMBHIPWNW/HpmAzcupZ
 sLLvVXlakbwzbi78cfE3WRWsxhlI+bOCojFju2IjsRATfpQVgM7uZ2B2Zr4nfJmGLLEuF0KmPf+
 60gJzEvzRwLvLJhEhC24CRNU6ZYfqME0UJyONgeF8XUcdi2IMQ6KhrpoVGsGPXZhToqAODBDBEd
 mOCXkyddmvhPDLApcXijZyS7sMkqm1BvwSkQg7OSEIdHN3WTpE13NxERFO8w8qdOc3oqq+tIAa8
 oBFPTrUl8wrQscPi0Cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2hsDDen5U2Dn
 LNXhpwwcOYWYqj/M8uVR8qGxikR5P+qCFrbeGjO4k1FqzS0P+MFFY77TW2q9U9rB7OwCCmkBAWg
 WgTt227YKjquxlqeCgHxN6wP/8uvtwU=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce31 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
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
X-CRM114-CacheID: sfid-20261217_220953_757951_AAF444A2 
X-CRM114-Status: GOOD (  14.09  )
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

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
