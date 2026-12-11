Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DB4606A680
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 06:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1h/I3cT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNzPgvPu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NEBu020h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XRsil91HU5xCRuDZs17y1Ejn/bTT+RLL7U7XySZ/3d4=; b=k1h/I3cT0cRCYinagH2FDp9zH3
	rnvDWJt5+brBLtMj+7WmH/b3MlPTwGzOeSa5lKRTgW7yWkpDgwTCiJOTydhp8dRzYDaD1mSkn7tzU
	WJ8hK6pEjVx1x7CQEvOvidk2MQuH+AxCZm3Tu1zrQ1QrESiAv4R3kxJJ+itRt/7B7mSVOKHWC47CF
	JwHP4T4KVG4GNlWE+SoyuR9srviTtXTscj7ZmZNIqLfT3e/WeN02D9rO/AZ+gPqxQMmwFcBxpRrZE
	hRM5khjKZcTzlDp3I9U7cdG1jRNnbJ/1iD9DtogClgdIk0MDwN2/dWpmym9YiDuvmg2vhHiKQZ5si
	mTK8X/tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbto1-0000000HNMk-3PSd;
	Fri, 11 Dec 2026 06:08:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtnz-0000000HNMG-1s0C
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 06:08:32 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uDqW942984
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 06:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0
	YcEzbq1o=; b=lNzPgvPuoEB0OdO3nChFCnX7bTMWkG1WG2yAYMzJbkZfsZaC6PN
	3En4W/3DQseVyZuqaHGK4MXmKobCxnuHJAbG6HM4/2EbwO02NbYu/KREr2ZgiOKk
	dKrnuv/xKuP+ymius2NVuJwzpRN/ddZFNSJtVsbKdEiY1LpihT3ksCWokaDIenLW
	BUWkI5KHJqDWrtJI7vY7c79qVUWAL0QJrljhDSOG+iNEsT/q6mHJH1hKaLIv2Pn5
	gWp/qMpKiVEw36+gmKzc8gyKBSEikfDw21InsYhg8yz1jOUGsI9LYSuVGPwsrAZo
	F2rVGaDv/bx25ynF4YXO6cOXzTnU98KZWEg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4nwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 06:08:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso567216a91.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 22:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969310; x=1797574110; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=NEBu020hE9REid1pZt6wEoDp8QNr17itU859QBaN0CPJy9P+mqxmDXNCIqgP1wesea
         wJmrzAO0jMpaFbnyEBi9Os65UfNZc32hd8QC67gwGrTVCfpkgYfcx/Gnjpvk+QM1wEZV
         svOvowrS9fV38bkCITxa7YVSDYWUszkUPtQiHyISBWNN9XiHWshpl2S7OgDOzoLlkXat
         sxSWeEqwtjsDo5UE3Kpzn/NDXSd0E9+8qKHR63Fr+6KlwLEa6Lhu48reQKFkT46T3vul
         JOaZTFFeohjsozrqO57htCTylX9VrhsuFf43/U6H7XbpYUjoiSoebbwA0FSfb1780xjz
         xhlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969310; x=1797574110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejVM4wkSwSmCWVGbFrCGYBrrcNbpKsTNIM0YcEzbq1o=;
        b=p3uf0JwO/jGlrEmX3FkDBaQi9oAJ7dUH2vJFOgLm5vZF+ReLS1tqojbII1B4M4p1bV
         9DlLJ78QSfeGOEswx8cLEEUTKAoP5fpsU5FemIWhra2wAAnEB1V610iBEdapIqobo8Vl
         DKzbyy5aFdMrala6zPyN94U0QrCe3rFudRxLmTYWnDCtHjJnaYXL+MGeC+C5DD5pLNjH
         OVymn/hWX469nYy18IWNerDzTs1S49Gs7A8Gw4wRxKi27QIoWtzhqtLPS2vkWgjD+hDP
         H9qtAwggrIytbEgKrFBU5tk6J2krgzufKWEei5FsZfB+oCTJTafWnOzNicKJ5CXOHWAN
         eNTQ==
X-Forwarded-Encrypted: i=1; AL+hErE0IygMvXyoDsUtNpa8zs+LgloXNw7SQlypJaItPBGNet6kgPby/sxorYUOoKN1YorKLExLNI0S9R8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFAN9PTiXiAx7YamROTQa1VvDgup8pOpDYESK/0NqukC4Ie6Hxj
	0MugbtrFg0CIMFuBO/yI8HzPj3q/qWvS4hHZrRvm2Rw5kzQx1FjNOygwZWW0U2NJ5iyVJI3aejJ
	144TXqgXiY/2JQBH3bB3Yx3gnvOXvExKOE8pnD4+3owoiQec2f9avVWYvCAWM0XxFfuVT
X-Gm-Gg: AZFdTZcoHQmrD93xSm3uF3pDfS1fl0F6iu+huyxbtgW7Cu3UMwTm8RD8RLbKFVSwhLO
	G6V6wY29GVxwwv0ZU/qB+NQKpIHpIsC904Fj7uAYfcZM/1Y/u/Ej0vgh79VVicyWOg7y9Z0tHEF
	m+B259l7JJwfh7z6Fy37iKCUnUnrHBBDL1mg9loP7PoKa/m//sbHeBcP6KpNzgAm6U1s/c8H6R+
	eHfhux/X9vGbA0I3s0WuyYLPaWycWiE4L7xg/fGds5FnhMdtwRMii0TZ+0scVm6YRAqg0PnIZ3T
	gy8Pt4aOYtfSSeLyUSi8Jph8hI7ACCw1cQWWtNzIPXlb6C1Rwn9q7PkSXG8M3Cqmi8MLaXDz0V7
	KIVOkIk6cJREKj1mUm9M8IqK7fU3F8M0vaQPkcsuSxn2l5UJn9QZBDobfTQGZfTVQ2dKQ7Z6f/Q
	MD8AM=
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281604a91.0.1796969310191;
        Thu, 10 Dec 2026 22:08:30 -0800 (PST)
X-Received: by 2002:a17:90a:d003:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b8ba01cef2mr1281582a91.0.1796969309710;
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm1626117a91.3.2026.12.10.22.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:29 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS power state
Date: Fri, 11 Dec 2026 11:38:24 +0530
Message-ID: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX1EAZ8qRD5xc3
 H3S9IR47xSCRPB2c/A+eVRyopXSLx/DwhNYNLW97zX5yWmd4GacNky6IaJ17hIzufLzR8utgVAt
 cFmgtCQxeZOrK17ik0cSmJnkMZPrN9mldaJANgmstgnv0a0/pgC3iUX8VozGALZhj6VmJ5FGtc5
 IiXbuM+N2tHbCCKSqfSNJe3qvFMM4gJzNPh942bFDtFEfPFpFJLpQ+xN6X2v4s0a5d7gY+Q6ION
 TFr6ZhBeg2R1E8CzuRppMfXQOIBQ1nv5qF4LGfKroTM6b3PWvIlax3yQ7VxmnPV+xgbb+S79IKG
 /zDphgc6QBSmb84tzTvv7n/3CLgMq8EWy5dyjJMEcrEwtff42bd2Gv/VL2k9pXTmCaCMdoYsQWA
 0C2R80PTAh/d11ZUz0RQBh8MZO8AWm6Vlph36WpgJp/4dsig6SyGd6lpCiFj/IM/LhS/mIV+rkz
 BfilbHi7An9+8HYswIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX5fKBpyVz61z1
 4rS0ay0Z/mQCvLqWiK5mJr7lHQtDXnBGiuBGbV0owcn6nErO/vJ+3rPu1ON8SkXTp61AU7W5cMH
 Q7av6mTuawUCD7CdjUPjEhx5uwtNILc=
X-Proofpoint-ORIG-GUID: m1STHPBwFDBQeZSfy5PSFwnx__UxFVRo
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b935e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Y6yTTiLKD-yg5Fc4XskA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: m1STHPBwFDBQeZSfy5PSFwnx__UxFVRo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220831_506321_0776777E 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two registers in the glymur USB3/DP combo PHY init tables are left at
their power-on-reset (POR) values, which differ from the characterized
targets. Program both so the PHY runs at its validated operating point.

QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
trim. POR is 0x20; the characterized trim is 0x0a. At POR the
charge-pump/VCO bias runs well above target, shifting Kvco and
charge-pump balance off the characterized point and degrading PLL lock
margin and jitter across PVT corners.

QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
instead of the always-on analog supplies. Without them the PHY forgoes
the lane-LDO power optimization and loses the margin downstream blocks
expect in those sub-states.

Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 813a0955c591..cc30036e33e5 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -386,6 +386,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO_MODE1, 0x0f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_IETRIM, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x04),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_CFG, 0x04),
@@ -430,6 +431,7 @@ static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_tbl[] = {
 static const struct qmp_phy_init_tbl glymur_usb43dp_pcs_usb_tbl[] = {
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_LFPS_DET_HIGH_COUNT_VAL, 0xf8),
 	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_RXEQTRAINING_DFE_TIME_S2, 0x07),
+	QMP_PHY_INIT_CFG(QPHY_V8_PCS_USB_POWER_STATE_CONFIG2, 0x3d),
 };
 
 static const struct qmp_phy_init_tbl glymur_usb43dp_lalb_tbl[] = {
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
