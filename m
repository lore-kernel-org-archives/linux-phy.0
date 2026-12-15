Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247F5606A322
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2QFi9Nb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WnxsxOJQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xn9NTUEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kKptEIeoDr/0HU0JrYNf0J7pnW7hQ+4l9qm4CXC2w/g=; b=T2QFi9NbriwWkJg0BJmjR4zdlc
	iClzwwQfTgvvxP/Vl+fbKESKTySi2yN5eOkeC/I1WfjbHA29HN+wClgbCrjFX4yamTBlU/KYvhHrv
	rBCUuBRxEOS7SSO0Ti8MltT5hi6d76nez33deBctJJKI2s7oOpCg8wKWGMXuxeuHNiDH397eCrYjR
	sfVZnJP+ZBDdNtjbEWAtSoxeoZjtE+uIP/jtjTPVjIzjo+aI8IEW2iO67giXaQqpJisgiJv8ZErK0
	L+sQl+mYUSHfR7vV36OmKfFrhMZl1QRRILMLr9KeoMGR26qSUTjgJBr9bF6B/5P65FDweqe3C6X9q
	k8xsBEwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQJ-0000000BAmH-2DQJ;
	Tue, 15 Dec 2026 16:30:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQI-0000000BAlA-0R81
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 16:30:43 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18Fr3191712
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=; b=WnxsxOJQCCyEshSo
	w8FyqXF9gtIYguL3BREy/SFt3B3L6OHC/IJ+BnXd6WL7x0+q72qmsNwGP6gmS6hi
	tPbiWd9o0+EVD/w6K80UeS8V0yd1wwmFLur9V+zWcyE/9qqtLTZBJ5CW6GdQCjHc
	2BMCljVoJ5vn1eHhJr/orCD4lsx1ZzTll3JH1r1aVBKGlWwHSM8oLx5LDXEXKs7V
	HpClmeMkMY0U1ibICrOC5YqDOxcN8Xs0ZJZtrAYyi9zSCaBF8g/czmQ66sVuvG20
	eMw/R9PuLVgj0UiCVcTZ7YDstB3C03yOYH7Entw573TYIAqOaT86fKuJwMo7Qpno
	zojYHg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2c42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:40 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db10ddf63fso174919137.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352240; x=1797957040; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=Xn9NTUEpiy6hZCGkms7wavv9gTj2rflkmrwb3hkOxnl1pm2NLhVFeYOBKfM26vbGg8
         zFSAI31xY5HDq+oVVQ1O2kNviYvQfg1hiMuGjz+ggwT7RHeg1CQmS35TzmvqtbnT9tE3
         wQbAruQmgbXwQ2YbK0FpGG73Z/WPLhRfXsJ3bRzeQJpcXVIjlJrcBv+rGtA0OVHGK1Xv
         LJzWuSFTB5l1KKzrWLnCUG5rg5FPHxyYcYr6YbXbLpQS6SpaprXfB56bIIcMdtnuVJUc
         YBaY5z42Ln13V2yty5LSGHhztNb66TZMDnVnYexypJsn8IPeNfulr9SRZ7xyYaMF87n/
         bZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352240; x=1797957040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=sX7AwmThLRVAI3PawLhF5LnkrUlJ7VyGgwsbzIUQhvUEJKdMMDrOd1LM3M6oRpTOw/
         MY4CCQYIitj8zqXcGydVb+zXubNNupZhGcnk5csxTwrT8wI0LBd70qY/WR2e01HvhsNK
         8TmnfOKGOi14eI7ls1rSRpwVww5sZ4CDeRq4rV5+Psc2kkdkLqhEnU3tDFyH83NWX1AG
         qLANN0BFovpseSO5jeHTuSx8KeKwNqSwEPso5VgwUMIbQPkczyv9MA9J2C/mSyvJyINZ
         f7rQANrGgvRX7ozube1moQegarArjRk6cUxRVNtIQk9BnmsFsSvzR9zxPUCG3XME6SVK
         yOZQ==
X-Forwarded-Encrypted: i=1; AL+hErGSboORg41ON9zJF1hR98qIVUbcCtCFUnZD91hiYb15qZ9ARsqYMOxp6Pxk6Z91mSe9X6pK2B0BQ1I=@lists.infradead.org
X-Gm-Message-State: AB4q+uHGxOw7ZH1u6D/XsCcGdQVzWjJqUvDznjKEE7m3zLvUtHxg8Wft
	tmNQ/C7vCC1NqNMUzl6m9+67s98fraYcvFt61De5SXtqjc/xClyCP+DtzHao6v9cVnRpkPFy+IU
	r6ikM88ThPFrZw61r68N+Ti6DWmviPHvf+FLy73uu4qwKOybE8LvXmzIv5S+Ju8InjJhy
X-Gm-Gg: AZFdTZcarbQ5nJj/pgUaTgbS+0Vy4BtyH0BwXCkPO/FDqSRU0tZwDyNP5UdBNW/odcb
	4Ju8A1oG+RTS9iThTYgFHp7UAqPDi8mtlx5UZ6+vcjGlV+YE7U96H8/aiuvF0Xed4JDOgW565G2
	wjmBPlVpVGMPZ/rFk8m9peeXT8oxv+T6UDlUsMYGmcX7tXbQf8SD68V2WJ7y/pAbSv6U9bAJCbr
	qJqyIOmNpxjZfWaa0UB8DT89HrnxhBxhZGICL7/SD19QOiEPC6qCPgg4Gk4GwrZxsBI+Yfzf/nT
	GaBTAJ3nVOloPsTmeKmtRavp1agb699ITcg0azY8FWyw6I5QZ/QRaIeoV7IZwaE0CjWToMXhuR0
	oR9IeT6JtMmF4fBLRJOP7V1ETXWcd5uVnK3CzYSoGua6syBq0x9PYP0/0+1y7pd64a5rnQFSUxx
	w0v/5pKuUl7+5pHF4Z7PuhOQw2xjQMG3T35bDmiy87bHETqfUga9jTb0mxGmXumDbOYHtXXoKI
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724092137.18.1797352239603;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724044137.18.1797352239141;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:17 +0200
Subject: [PATCH v4 1/3] phy: qcom-qusb2: enable autoresume on Talos
 platforms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-fix-qusb2-v4-1-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GN9IIt0iTJ21mbZbxWSFIyLjKvBMosdE3rnrMM4P16g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWspqytYKNaYKG9CVOxJpMxVdTY7Rk76OweVI
 oYSfwQc5ZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKQAKCRCLPIo+Aiko
 1V34B/4y5VCH9QuGBuKmBugFsI8gDg3anV00FMq19fBBPwDr48e3C0z2sOqWYvTmUsNyAsiATjo
 FunEvja7vGTq7LBOzLlBXj1GGmIPB394aXV/C0DOXHIKZP1/Zln8ml6PvDi19SF0g9a8NTzxZcB
 wUeBcMsau3V71Ndx1BKvsBk0ITUz2y/Hby6hPplG8PC8319TsWWFVpkUO+8pF9sawnOyRQGqyWP
 El/p1GZcAVbiDa4uWF+LxssALxXzN9lFyAf58no4yFo3T0IFb3OuVpIQE8qAeu4iVvjkWu+Cg0k
 F9v6WIZtmsTgiVSjvg7kl4xXCBDJSXtMv+WlOMVg//WH8Myv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX8dMQk8O5kc+u
 ESNhiT0FrTEiitb1Fz6N5h2SI2iHZZ21LHKdDifyxFgRSeS7GHSTE1pLsxbZDbZzLTGYHQ/Ul6x
 ppx2PC+dYag3Zbt5+hAKdNZEQoj3vhc=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b216b30 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=ylzyi23LCXELzvTucOgA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: bsi95_RhHIFIctVnp4iZMy2R2SwdbRkC
X-Proofpoint-GUID: bsi95_RhHIFIctVnp4iZMy2R2SwdbRkC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX4Bs8OX/q6cUU
 5KGgzHIV1tR3tD213wLa21L50EY/ltcnCzYOHFmvL5+WB+fEZh5LMK9wkDzDbEprx/QUloebb7r
 3QzrGETZptu+No3XyekYjoU/9n6hjNWAK5hIiRhWP2vamd0ou4DQNxkgFroyjSkGWLDFda/zTeJ
 tIJs7nKAr3Yoiuq9BRn4gHnazJdzbyJqArxsTRSyaLJbiEQuVjC3EMlWkmkgZjxQX0TAPmKnZB4
 TFPmifSmTjE9NXkbE57qt+ejASq8qz5YiiPsNGZ16S/oavJ0IbtijAvhgB+m1vOBcDWvIJGgwH+
 W+eqJqy23uepgwYgvjcf+Jzusnu5FP7ld6Wl7xYY+F9IHQ/+0UAvaPSainoFWWtbBYkxZLAShn8
 21+Xfl/sALw4wZND+r839gNZ0tieRNKdCzgTTGtOdi5U3S5cXfeRiypEEHj4hI4wnZxbhKi7y7R
 MdAdCQAxbWEZJAC2e+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083042_151627_59C4C518 
X-CRM114-Status: GOOD (  13.56  )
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

According to Krishna, having autoresume disabled on Talos is a c&p
error and it should be enabled.

Suggested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Fixes: 8adbf20e0502 ("phy: qcom-qusb2: Add support for QCS615")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 166ba67af355..25bf41d3428f 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -342,12 +342,11 @@ static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 static const struct qusb2_phy_cfg qcs615_phy_cfg = {
 	.tbl            = qcs615_init_tbl,
 	.tbl_num        = ARRAY_SIZE(qcs615_init_tbl),
-	.regs           = ipq6018_regs_layout,
+	.regs           = msm8996_regs_layout,
 
 	.disable_ctrl   = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	/* autoresume not used */
-	.autoresume_en   = BIT(0),
+	.autoresume_en   = BIT(3),
 };
 
 static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
