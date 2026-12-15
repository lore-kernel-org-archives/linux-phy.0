Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68769606A322
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QB3FeWR0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GlTqkrP7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pgqq+qZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=62F/71F5deBtA8cXOWOJwOwA+xm+FlglMeij73K1h8s=; b=QB3FeWR0uKNqWidrKAiR7kSLKI
	6npu7lpbEBRU4ENAP0FJeVpDpUs/5APgz+DmCe/A8Q/T3+mvwNkkCCguq/+Hf1Qkj9xFcba4wPupj
	dFtVWoyqctK28lO3NpSrQr2NnsCYh6sCJBcrGmD+r9OX/8J+2lN69FRiAh6ql3EUQw/qqeE7v770/
	xPcoyhlKwggqYk10cjjjB3OT096uxpqKBVib/OkhL9NWeVg3Th21TPRYu3GCUMBYSSXNtWSID4sx6
	j7Hf7d8mH4UrcVbxBlSD/t45FhVV814AbiS0dm1An8v8FHK3kE/our8PVrmvEJaCxicLOU4FJed7G
	OolaizWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7Q-0000000BFYG-1IMw;
	Tue, 15 Dec 2026 17:15:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7J-0000000BFUd-3OlR
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwWj74032072
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=; b=GlTqkrP7p4UZJrzA
	I+bQbVIdoNPGUhay1uNP3CGEVjXICWK2KC/ALA9m7RuU5ULbeBJ8LG2CTlJzhpsi
	wG4rcJQT66uPe4ZaVMhxhNzLOzB1llcLqCnN1xfCov1ayChQXl40hbAwrgvFaFah
	9AXKd5nNECMmIh2zF3ojAvDj8P2dvsgmU+u74a3NjLsvHQMACWzBdW1ELFP7TOCr
	5htiGk9/ia4YPRm52qBuEcwzJP88PhGgofFSaxB1EmBeSgQpJnhA/hqtHoiizEYL
	jydpZM90kqSBSyZFj8FV5bawaLlwVbYv/MaQVzKY4sDY9JmdReI2VqeOvqgF5PCO
	2Ha/yg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabmb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:09 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc48fbca26so114129137.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354908; x=1797959708; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=Pgqq+qZGpWTgC48M2n9yu06+zoMDww5HYiLX5zpyXBf6Fm4KjoZffg4mG5vZZwyywO
         TQuC71w77a7ryJ/Nn+9vIv/1DiRp4KilkOJLaC/ZRcWPHVcfo4M8t8vcVgSVeZJcOJz4
         fklP1ej0Xvbd9i5ewraLZRhcjcm0enYHaxrmS4UD5M+KzgSLJ7mUG6YDnyiaGxTrpTYA
         vh8ezyS/SFt1gyLTylbbHN7KS9H2i1wHZNaTLuTh4zerieuNjkvtOJ5+e/FqjZDA55RZ
         3KisFoGJ6m+BGuq8j7NO+t1SLadkOq0j9gxtDX74aGc5XyJq6jT9ZzAxhqM8ov6QQ2UI
         zLrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354908; x=1797959708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrX3nLnAsHDdT2AzvYF4h5EGLIok5b5k+N5nfxr5i1I=;
        b=TGTmaA8h4dYG29ebW+ShzBRiXxPzuCv3wkEpxcLQnlKKGrTkoSU+3ndx+hv3tw8+JJ
         OJCENGJBRLeTUY44llaLm1YYxrYawHRA+cCwsXSiFUVfVCdBLIvfHhYkrV1UdxJIOrPt
         G3q8Owx8pCK4iOaWDklT1YS8VcgXfY+/Cz024u2D3zFdK8Pt/RHQDS4W2eV/P5Wvp6dP
         1G8nXS0dbn4AkUB4msetwnrSNHGUxPO/WRwO3QWeAG0TG/t9yXzsRX7E7tM17uTKp7Rq
         9MC3ph/t89em6DOEqoPHPLX97w9zHPRFn3wpw1gQNhQJNqCagARI1OLtIJ5HA01UlSDV
         PUDQ==
X-Forwarded-Encrypted: i=1; AL+hErETR1CrMu8h+Fn+lueWqXzGZwoc5rNauYxrr+EjHaXR6wUe9nIvuHh9j5aKBKZJ4MWpfBEEvw51CIY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQMz6aYVA+NxqGacqHibg7QucDe9xdw6Bc3Mg6HuSK4orTy7Hg
	AEZg7O2Agys/eZWyhssn4fXIAe0KyJePdVCP2RVwg+se+G7EG/+GXms0sDxYX6xKyDUNOpuCrpz
	nb+Bv8A58B+qO827aNq6KqeNsZstsBeURBg1k+FhOx25WgrmSKQ8zXn0eKNS1JK49ng3b
X-Gm-Gg: AZFdTZdf8+hjwhPadwXQgP9YC6SNd0rDHOoCmtKHXQm7X6UiHoDE8bphn4u+vass1Fj
	equBY5Oa2MxORAXbkn2UcEPJXfyhYdiJI9v7aoyMxMnVKpwCugpWV6qqeUphD1l4LcK0SYUdLgx
	/Jq0ROOv/WhhlDWjKxO7rvQDBcqY5hR71xPRahMM+R3UaTr0FkNk5C9cCHZ0FYigdzk3x6P9c/a
	jdcSqIXXpaXVUe+Os/QgneiHOWPvjkeaY6/OJGAyuya3pOIrm4FcBqHc4vK2xvanR3DoMvKx1ff
	z5kSyrz672Krz/lS5vo+0Kvwmnx9WXo/MasSxH+92k0tjnIMwVCuK73WmXTiIR/Fmz064Ed5/u/
	qWsadRFqsos7y1EsvPsr0UNBfPqD6e4TDzVuT2G9PrJztVJ1nojuN6/KYM/sOIW6wumGv+UcxQ1
	rq0Lt3f3eL+4Q3g30eIuqP8FL5aqG/+huMcmiGsV0vwE1jY7hlrQSaca6OVm6xS0rVnbybeICX
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71360137.36.1797354908270;
        Tue, 15 Dec 2026 09:15:08 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd02d0ccemr71326137.36.1797354907655;
        Tue, 15 Dec 2026 09:15:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:46 +0200
Subject: [PATCH v2 08/14] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-8-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ie+HQTxP3XYoUSFlTfHJnJeAxOBIE+w1wSnm1WJ+bSc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiadsPmcuPd7683H3KIvNt2clyP5XDSz7pHRXc6i9tE
 nljwT/ZTkZjFgZGLgZZMUUWn4KWqTGbksM+7JhaDzOIlQlkCgMXpwBM5HQT+z+Fl7/8ThjHPq/R
 dZW3/B80ed4zkaDF3LWRLhLy73mKlTrdnu+06A6+58j0o3le/CbF/Smue//NmjBv26VQcTFft9K
 ygrNn17mblXgmianc4Og6k8l6scxImXXiYR1fzdVsug1lJUm6wWyHD5hu2Bg1ffpy84WvIub8bW
 FTtbNz339/buYvBbnYG6ENmbr2yXEPfXVO8BVG2515wTdVN2CRX2qMfg7frw/buRQbYm2rVs192
 yIjmlv4++mVQHc1I0m9mkI3ozQrbrafGfvnNK73PTxzwrG8e//efdSfLG+w45lvxiLDBy337ola
 JvTrzTkjdHqullzFo2MMs5jyP90z5Uuu+7fs0KqnXCYWAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX3rtKL4+xfEaJ
 JRe9fPKCRMsRcifYfLN510d8zfxcjPH8KxkwFTFMK0bEfc12g87WFve0wdSLwENxCs9T3wQePgw
 S2hEMj63zbpJ236HI8XPtDhon0rFgFU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21759d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: __VgUuK9h7MWH7-ZzqgX53JZUE1_bMYB
X-Proofpoint-GUID: __VgUuK9h7MWH7-ZzqgX53JZUE1_bMYB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXyuN+PWiPzLc0
 4sBbAhOZivNB70GDec7Ab/0NmoVIBpdtDddzWaXuTlQYO6urzK7CSwi18Xhm51NE9r73fbNLejT
 EfPMwRH4CYfuiuB4y7a3UV4SkxIR4+w8RR3fqCe2LIkWu1K0h6K++sUjF0n0es3CzFGg90evnah
 k8ITrpxxaoAQ4hxj76A8fo50TtKPgEpTmaRXcTMozugTGXRGIck08XMCVQT+vjBwPR6jkKzWdCk
 IvyjbkB5X7OAGfX1cRr+18a+IGDLYFMiwKu+q9xgqFAQQoPKitNhLTofHYWTmxXjac3L4XuV2L5
 BLZM0nTCEFV8s7lvREpmYaVlzD6vJ8LCFKa3qly/QYDd1FRuBQ4gVF6X0/3Bh7NyN3rIVePM79a
 h3YSxd+DshG+R8egXOWTUgWUP0QCmEyT0ZzbDxaJa7R1Y3fd3gzh7F32UHhJXemJUDkaGyZGB9P
 +HSC6tfkLOoct0aY+9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091510_080602_69A355BE 
X-CRM114-Status: GOOD (  14.73  )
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

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e90a1383d435..f3a0999f6f6b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -517,11 +517,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
 	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
-	phy_dwc3->xo_clk = devm_clk_get(phy_dwc3->dev, "xo");
-	if (IS_ERR(phy_dwc3->xo_clk)) {
-		dev_dbg(phy_dwc3->dev, "cannot get TCXO clock\n");
-		phy_dwc3->xo_clk = NULL;
-	}
+	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
+	if (IS_ERR(phy_dwc3->xo_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
+				     "cannot get TCXO clock\n");
 
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
