Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C788606A322
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ZRcYlJs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjipcYWl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBD7tkK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=znno/KXSgAtg8mdM+NXWDIy61fXoxOE+11XikSfNpq0=; b=2ZRcYlJsqe0MY4EWRbWQbjIO7Y
	aHcdflfx+l9Z3j48Hp2gE2ZDl0dSC/8t9GaVRwde0O2gKgVkq/uH6y4QhgWmFyRADIqEtmZA8j9B+
	phd1uAEIiTuXoan2QUT8wNd6KpA2c5itEd7nWURV+aN69Gxs1kGSZnUpaJ0rj1TTywQzgvb4PES8Q
	S0xD/yPhObgLwlgZ88vvlybJubbY953JjsuTnOcL1rEjRPcjva/5CveIvlklJxEnuCIG4WVto+xX9
	PG7egW5YyLRj1dvkuRhmnHBviHZwK3yJaXCmP+icArib3sFoOjCB5DQaxRVWjeQKuQFS23dZcMvG5
	XvSjmmcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr3-0000000BwTo-0LFE;
	Wed, 16 Dec 2026 00:26:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqy-0000000BwRU-2De1
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:45 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGDjE412694
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=; b=BjipcYWlOroOltDr
	nWxUMkyPa/OQPFLfncXimtvwh9/bYX6lnowkALmbnI/w5cXK4QK4WYbrY4/V6rRs
	SDIlMRYMebYwiwnU2cmQ/0mNyPZcvZ6NE1LKZLt2z6TeKBIxFq5x8osVkaW2ccUj
	PiVowSCSbmDGATE4aq6j5xjFmkp+pGBSjUIEbfVX0Caoijtnnxy8B855MPqFNWts
	e2jET/x2tBzO3JguIkU3JbCbhbgZDFAE/987JkJSFrpmC0AYqg9eu9gShybeS41b
	RYBJRuPnYShOfHZww76b10YRl22PA3mTFJvv+hlkySJUI7k+SaU9lSBJxuXhk7Sc
	+DCNrw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50x4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:44 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55effa881b1so19231571cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380803; x=1797985603; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=ZBD7tkK30EvA3t9REhkmayYDmPrlaVdpECb9nLDFFQcTVkauYd8MUub8/TLZh3s20q
         nxtwp9R5YDmzilmvEpYt94Tz4SxWDnHZhjG+33XqXIME9e/pv7EpdE6sER8s3IeY0w5F
         0FpJakjIND5ZN1kpmjKfrhdXPsF98sWr8DKQoa7AiuAQ5KBIcxgX8f3E8YS/Nj+5j1Gj
         T6eo/iYUlSvSFL3yXzEgWa+AYsCJ5FYUjXt+nAGH8StxNbJAX3s8Kni5UzM+xjdm/H0n
         S0wKakOKmiJYYNmM5uCKslvz4q/U9PNjwjKlAiy5o16L/4T3RyQUdRhkNuA425SJOJmb
         /Dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380803; x=1797985603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=SUaOK3x/+KYlsci92RwD6wSMsADGMDFnnO8Syf0WYh1j7FlV9+T9FKnENZCQPnLonp
         rFLYO816UBNaOKdvJWihX8gua6R3rKnTX0l4oscUAhBa9YoAGjIPLpZnoFnbqx2RaVIR
         GUdl+Ecq2Bpp4N6rX/coPeHsRSJmiZWb84rzaASmSXw/dwzHES9VIb6+/pTzc1LawAfF
         51ip9f2l40SOoWILSVd5OvBWSr/ZvcGoQx794r3m4e8D5FPLuewK6PgI5lN1Sx8jlkP6
         4nrgl+eKKlWQ6xnPUtdAg7daTFIr9Lyv1By+thL7WzyVzcIwP43aJSiihb/16Ip12UyW
         eebg==
X-Forwarded-Encrypted: i=1; AL+hErEZ4lsPwY6eeZJwIBkZdAY8CjWhwNw2hFKpTGBWDvLgfNrOxgafRVcGzARZIzC8dDEZT1oEZef0vzk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgxA8o4L1XgLba9x8c+6cdyTshi1CpoSivEQJTDKzYizUrhZkO
	oaJxKKySc+IZdON0cemzy6gg6h72LgAGmDE65sXjqSrdcpBv3oFP03PkAEbs8DORJ8fpf6Jc3Dm
	cY/iR6idTtAe22ofKDiXOGboOg7Lh/lAQS9JEF490xLsersT+wlEQm2RQtB95YWO092S8
X-Gm-Gg: AZFdTZct7aKpyisXnPnkkyqFYePzLgD/b/86IKFluv31fQx3bPmvB8K2/pah+KT9dbF
	quALGR0MZK+Uf1PEPBA7bofxBVAKt+0YsM9vIh2kAWOGtT5o7cwvDFQE3VXui6u/5snrme6GCoi
	wjRvFIQP+Tbqki91L6/I0+fsahWpwWTS6z39P/dFQ2ZshmdRuDaBrGlCKTpvEFoyxSoADFqnDhZ
	5maM9fpV9VZZcu9fS75UiPjHy42uOImn1S/hfU4NmtxnZZl5+FR4TnYrytF+Sh9iIYBpfqzPYBH
	BmkbYH+3n9SvVFZa+KqiFS1qeeeEUNnCnW8RNaMDpOftJa5JYKUPrsx7Bswmqcpm1Q4qKwG8Q4K
	T75JC54/SFLB9G9zdvfAUareHNnx+MJqst8NIipiks5e6JGjrgOpKYGbt3x+9ywPuT8WQzHcjPy
	Ijn2Ubz/DpGD2cr/axd0rbzWtjJB3Tgu9Vj4Z/TfygsVnpZy4sDli9sTLel9ii+8dO4NuXlA7/
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633671cf.47.1797380802916;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633291cf.47.1797380802344;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:17 +0200
Subject: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Scnok06KCuIC02Mh1tvKX8UOo3K6zqmSq5JeK07jgV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq0aiz2kME9KPuSkfmFsJOYkT6chf04URuB
 6FM+bXFGh+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1euyB/9icde68K3mg3DsR8SBjs+BNBhaltbVN4TwfgRtm9NO1ox1Zm3865arfKvbNh5EoApELh6
 loElxFisyyj4QuKO40N1oOXgUdez9NAUIIfUAc/mGNRlmfg0QZFlrGcEmvJp9btL7P/ZkIFfyu8
 v7X5jTvGCMgk/CFJYQ9BLEBNswtajicJbaUjwkEG25fjY6HDOAN6IUuIFBRByUXpJd/xQJfNR//
 42pQRjVppAvLDuKu6onPpnCEFIbqrA6eiiWdmVEafwjuqwJgEz1P3RexHnrO9VDL9yNrDUJ3/ql
 cva8Hlsi90JfmVXE/PfbRpfj+UHaTTOUf2vCvgZgNhX6UmDX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 9jPJnifRNx_TIg5iOQ6ZaKMb1xqdCHR5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1R3j8q4+XXkT
 1RdgWECeGdxDW60BX4SqOMcKagXimq18Wnqx2JMNO1Jlso4Cbk5pSM/VY/xIw9Nf1MmSyV5szsw
 y3xFW0DKodVd4YAgIRZQ2XPPTAGm0/g=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21dac4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4VpQysCUcZzl
 pzZ5yc4LXECRBxswibofpFuPOQAIWOr5aL2xx/BK6pO+DEG5riu7h3yo9VpxHA0RGf01ewNZklq
 kKoGPKID0UMWZQliMIX4U1ABh/Ay1Q3IsuRWMSevZW1ojB58XTZw3wW+XzJsUvtJKWc19Scmfpr
 r5J9r05Ei5wkpqkmKRIO6OPMC9AWLEGjVeRHvYdHXiyvrWKjmcyvl16Ccw737vO28NunDjx//Ra
 Tvz/AddDPaPHaRl1LsCeleWJ8CiHvc7swF7AXiYQjPUth86iaKOSUpMPeXae+pGSagy6Qh3UXL7
 cn8JjuYIg3QWLQVR6ywUiWJa96F9di0MZsqiAQz0jMTyUS8kg+Tj/Bvn+YiEO8hoCIbwtYfBa50
 V2XZaG9dmFfNbGxunF1D6Mjk/9rWcDw6akLOR7x2d3M2iiZCEJOtI+VySiw/zRBA5LtYac4AzKn
 II5mjJMImhFDDefBK2g==
X-Proofpoint-ORIG-GUID: 9jPJnifRNx_TIg5iOQ6ZaKMb1xqdCHR5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162644_590713_40B6EAEC 
X-CRM114-Status: GOOD (  15.19  )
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
index a228be0d5977..3d8c6c1ec7fd 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -516,11 +516,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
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
