Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855F7606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hi2dzaeF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f298c/xl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fxcb4BRX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Al0SAK9XzfHunatkqoQY94yJHPRv/1TcpLFMwAm1jd4=; b=hi2dzaeFoNFE7p5q1R89Ik3xVC
	iW4p/EWsAwUEo6GJevT8QFEIL+8Tfvcw6PZi8BPD788uNiZLgfBvT9IuSqOq+5vhwj1k7LbbdvkTC
	oUpGfmHFb9hWsLoz58hcnZCn9dEX+jFUojb1YC9+noveVOz0FAkt90IVPKxUfp3hfTA7hzB9g1n/X
	eId6BX8AXuV2SJKd0Ht9+CKiMOVuKOpa3KrFQ2VFiJUYykrTa9xBUjqwzkQcnW5Ov/u1NxPg+C9R5
	tGgWhH4bv1Jt1XCTLZx7HFVXxLt1PW+N3Az7QscjY1WI5bKYb8QuY7c6xobMuIEtBJYWA3OfBa2Ga
	F83GoE6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAI-00000001Hqu-1ChJ;
	Fri, 18 Dec 2026 06:10:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAG-00000001Hpf-26vc
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:01 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3blDj3234310
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=; b=f298c/xlHqeCoULs
	PBzt+S3I2zJymluLvFC7Y+Jq+ImteqmL2T77wvAwggcsNOU2zVfRc1LITTlSqxfU
	CmW7s8pxPH/nYqZvqeZOR/Tun2Q4iOYu5vy60geVr21nbVe3+bBvjOJLZfAp6KHM
	numzxlpaEW41IgUmsQfIzWBAFQHeNLp3Srs47j9bbtQLR30vs8HPcCv+/4dU3j/R
	PrpQmly475jqJ1MTJyttDxHV4DWo+pxXJurEsl5J/LV1nJLe3JVUQBvYIECFinSX
	V6WfMVshZPkW+y2ysjMTDrk17L4093f7qYM1WgYA5PAfUqrGhShczqfcTZ+6wzhb
	LM43oQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u958-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so288358185a.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574199; x=1798178999; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=Fxcb4BRXQVrI6H6berZbA1BpV6wscyRtx8zbbi90A/ZnnZgS/SlLe6NN75oCtLeAMJ
         8anWM0MvpS3rPS9sltcWt7ZTuDp9Wm4nGEo2VuExw/Z6h0ujwB9FVGenYdHiKh6KaL+R
         wIc/5L3lPHy37vLmRHbz7gxcJzr91U29B8rK5A7rV5pSHFYwKK67FIUPBUfW3FOG+lq3
         gmKfcKRwLjlvXE1S1msdvD2A3uh8FznDpOCCs02crxXns05KjR9NjrhkGIbK9ImBJ40H
         oZJkQpGyOdnok7sDl/smaZtxD6jAJopsPZ0GLoG+XBhE2L1ltc0DGaPgMokr2ZzOE9GK
         XBzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574199; x=1798178999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=2Anc3R5qsUHZgeM6NCpwzQ3a5978aeqyarBYod3uohW2APkTgVl4o7EVLheILQdg1L
         TUh5zDBvDWf1Ul707hYn1i/tOd+L+ftu7TY+z5i0RVAD+wMVVuXLi/w2Qr+Q6uGq0kUl
         4KufInvkW1IrOIlH0ZqH2NPR9ZONjsE1+5WcaKCwk1E+9CgDrn4XLBotEx4vUri/+BEK
         VnS3HPiixCKrJr6ttqwKQ1irmC0CswDtOFg8JWSwWrV4YQ/iC6febnKwo4rANwYaLfhA
         Fgz+YXZKEHj2zelomUFZENNN+j25K7a0UspHTOnowrpIyOwg5k/Fz397xYiudHIjScZ/
         n6ow==
X-Forwarded-Encrypted: i=1; AL+hErGXp3pnGXNEgIkQB3dlWvyGsflVanxKx6hUBc5dhpxRPdDs3fh3nZs9fPidFcfG7y8nyZ7f2nSFbpU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwbIGziM2gUa10vnooG2aiBcPrCCoxSbyBZpz88xbyEIv/Tler
	2T3bTJEPfTMnpjGNM+TiKp/ffRxR3eHc9hHCV0m6jvClj2q4a6ULZNSSvv2JkAEm9zQidgwlZMT
	2zmsoIbsC2cpu5gjRYv6HOTDJMdWvg21u1tU6fuUCnHNYiH+6hCdhZXNZU4axTxXMJSB9
X-Gm-Gg: AZFdTZctCB85x1rGDKHVakWIhEwOPZcG29RoeIH8J9f6VOpU8mTaDVWz//tKzsDQlVr
	iSKPYcdE7LZ5q2sEaft844eODH0cFuS2v6Fy7Qi8sQ1XsbvNZWAP03f98vZV2k/wKywZ0PVg2DP
	tu6harOn7oiE9WXlRZooqoOQF8IQnN+ywRQbvipz+TgWDheBVQVcvpDkGeeblUKNrcJd8ZpjHOw
	eFzf/cDYNtO+z87Ta0moqi1g9z/FJbiiiXA6heatNDiCNdzVR4mx9E17dio23vVldSHlafLQ0tH
	8UY6KP3RTQGKKwwwCmaWPVuABogHwbEk3d8rJx2iE680gVBD5/HO7JXl42vSHc2ewKfxHPBHIWP
	G0sy3IAG9oCGY7TOaxVn3t9DqgIvUKasev4jG4XVpfLbpT0a3++X4pE6GXmSZum9FXf0aAlYX4x
	d66tKiWdO7hKbVNhDCEoTnr5xNWFXnCYV/7/Su/aPjTEIa11OT25Wkh/iSInyo1E6CQ290yOqz
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829662785a.8.1797574198929;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829659485a.8.1797574198462;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:29 +0200
Subject: [PATCH v4 08/17] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-8-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1695;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=08v2tecaND7bSHwE5vvfP4tZMbt4nlGErXyBoWoxeio=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4fut4iKMiJU524TtKowAfgjXAMl6mx6I0nK
 9l/eJR+B+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHwAKCRCLPIo+Aiko
 1aaNCACAgZ1ZL1jsYpXFv+KPYpXYmhcgkL24uqs07ucfws6oiaQjWKXE2qELBKPoFOPMc7DN3tt
 MgwqcILf40EuhMyQTJnpQzI/4B9PXPBpNPMGsmXb4nLWzT4DUOxXt+6BBf9ABIRwxs+In8YY3DW
 IwNJKf9cUyMBC+k9fqfXf70s7IVZg2hzk1I8/s/UxXohLEWbec1m9xc7M6qYbNWJDed/l6x5Cti
 85p08199EyQQo4gjUR7wluBLOPBLBEFsr9qki9U/2iFprmiv22RmM5z/nGO4DAXbfgusBPz6rhx
 xCWVFgycLB4y/0AhnoAzR2vpw/gCeKsQdu+cfk0zeXfzEYPV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: VGKajrKBDT9bDB4PUlTMG8LOkdigGisS
X-Proofpoint-GUID: VGKajrKBDT9bDB4PUlTMG8LOkdigGisS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX52ix8cqNNutr
 /SHrtb57irD/UOwK29ri2nDkffyv4jGhmtOZBuXuqtzwPSPqxVPDpX67D1JyvTJI/PIM7zCGJ35
 GldNtoP6/nkvVU5nfn4xEY8zsgwQg0iwMxgag10yW0bJc/9RyPfxlbjZ04vnmp+Qbgo0DbGtQIg
 YM/thisFAdGNjkg9IP+o0fI8NH/p7+6jj1Qi2sjLx8FKMNO8fAJ9zdv/6ORhFsOLePThj1qqtlS
 m/b+VE+glzCC7DqP1+fSWL6wa9HbW1g4q6LmsMWM59bFcX9N3QHywnWlSOu1xOKf96erF/J5xQy
 rw0ivLbdPWS8Sw9RmLjvDSGE8NiuZ/kcOBXIUmyTmcM+ZlxSi7MMy1OhGfzue+xB7e7UrF02oKL
 05U0A2hPQO9RRgbLzcq1r23DmoHWDb1b6Ux3fd1nAN+KRiLKsjynxbNRY9iW8U1aRDqqqFOdpnd
 pDRLRT7r3O6BrJz3f/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1Jvy9qbnTUpx
 p3HMrSyiN+OpROTjutWmDxv86KrYc043IQ+U2tMJaIn9jIiISxk0vFsQCvtTTswS+DKHQWnF4fG
 /48w0HexkzCmaYTXsr3djaEJqPDAnQk=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce38 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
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
X-CRM114-CacheID: sfid-20261217_221000_573538_F61192DE 
X-CRM114-Status: GOOD (  14.26  )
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

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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
