Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA569606A322
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ysIiXEjC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuksOlDP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TlbzlwQT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1/KbelIKUFODanGvctn1UKWAWeUZGVspCIXjrWorWeQ=; b=ysIiXEjCv1yhqCMb12z6QzHFGd
	+0T6ehFrsbxAiKAifMcWb7WfBk//qvkHOrdj/UJCut/mYwUtO8pTq4UGtv32BMc46YP/iQJLJIL7T
	oXamAjet8owX7TZzzedRoikU0H+2Dsbh/NHJ/aphV/AHS8QnBarlMRoOr/BLHuUpFi7GI6vzuAVK3
	EcIwLZKkbDH/vy1ns+RSQumaxo5ZW1SZDmKrP9+wVZIkBWSWjWcMMu95w07nkhPGAPiEjaCrR2AHA
	FPr129b37Oo2cCHB6D9sgUlbePXHz06MhPIL6vJtQ/2s9dLZI/4oJ/uoBAzXTAj70dODZyW7BJ/Da
	Dokf+NKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56W-0000000Frfc-1rNo;
	Thu, 17 Dec 2026 06:36:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56T-0000000FrfE-2xGx
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:36:39 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bIDd4158257
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3cT1+nzNep6C2NbQTaubGh
	Rklkyu+BpdzbknTDTIjmI=; b=LuksOlDPIW4x7XXH7/7YynfbX48Z/EKlQDxKyw
	LQsphCaGIYVtZk6QeRn07/Z0RTQi8PSPrJTusuu8P4jdVqbqpuVe898RfiBgWg6j
	6z2XwKA/rZtbUuB6/5xI+CNcV4LsCY31T9FlHaOqsh44MDyvF3ubps6tbihRawDT
	DaKow0ks2PAQD51TMYkWCQl9PcTpKYUD1/IbkqISuQW80QemsK4WOjLqCvY9fBxF
	PFssGKw+vkChyCp918gW6nGorn69e/q3wuf/HdCGI0sjXaAd8Wioj2k73IuSfHc7
	14H9ey9FUyxJAYuXSS1nS/ufqb+4hhu1aOxyMaf1NQ5Ju0Jw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn29kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so4025615ad.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489396; x=1798094196; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=TlbzlwQTlGkWcGsyBE8bTjIsRV46vUOZ3bcaQKOSMUCfOpGuSePkZClSu7WYxpOHJU
         LLoX46V9TSjYQ7vh2BmWTEP6IYoa6BATqpgqTq8RfB1mz4J8Q2PjTLvpz+0BI50o+lU4
         mT+pMczo9fA18TYBj6ZR4npKWxFrSwfjJrIyIwFgMqOSl3T7YFH3x8SM/5d8eBbWCHyn
         BT//U9W1jc8AOJ9yCWxLQOSd34njyPK/dFgkxhu0JGiqKcCb7NgAuA88tQkU0sKxi2DF
         QsXGbb9KHAjBcPkx4Wmc6zsAngJAE4fTfoUVu+aVZKYkMvYoO5dcf2oqec1kbZTS+bfo
         s1UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489396; x=1798094196;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=p8EGUUMvOW/+1njpuGwrv3pXjOnFUMdoorn+qYNtOTSosXEHqPKos/km58uKmOFDQS
         HGgthuuyd6yv9qE1Tj4Q+jiZSmSeAgfcFQWlJpxsip8efOJgHvF7kxWWBZH/stkmJX9M
         NSYpzKNhgZm38Peirj8ghS6EZHJdRqvLl70Q00hzuoR3A/Ue+3DP3aEnehUNYVa3wDWQ
         JB0wXB19gENqM18bRL9IDZ3GFqmlL313lLvXV0oqAtjMeid/Gq/ZxCDuH5+FSy9rgF/e
         Hl6n4yAWZJp75/tU1u5qNxS3uwkxi+lsLkAKCwEVMfPjyPvEUKlCzupek/3f6uZvkGv1
         3PRw==
X-Forwarded-Encrypted: i=1; AL+hErHXZWZYsqYNTWdoyT11F4R4QfNLzCsToe2WizfugmUXhMMcTsl38pG6OMZPYnaRvvVxXSp8zqXFnK0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGluEX4pNAQetEXJmzNvaAwp4twxy3lhuy/2J4W0alPuLtavKnl
	X/+tH/FZPso7R4OT6tZdRSSL1y50w66yf4QY5xR85vwYFU13P275AcLI5JiyQ/Yt+Re/0ptIJ+q
	+5xZ7w1JfLNRH/E/PrEy02EKuqUwiQ7edtFf4dvc4Qao9T+PwvExXXXpa6NHI8uZWeCmY
X-Gm-Gg: AZFdTZc+rOgM50Sad0a6FFvOjV7i4aBtpHQseN0wyXIEYwrjC0yedOFHyolXU1IUP2+
	U1NNpTC0VKFv3sqS/o2R4qRFLaGm2X7jlt42WVA0sLtFR/XBEFo/8bsR7FgwQ8e6F5pqH0PrTvA
	Zm1BQCrxljlxLIXALDnHMLItpOdL/0rklzRXZsjTtkrzGRcoqycwdbrIOAXJFJqG23voiemYqrT
	oDFMW8buHX+QUkc/nSagleuG5KCKJSDPsDNXkwSIhYFmVan5ovPoozTRTh3z+abQ7WtGf8CJCsN
	M6xa3574scePEUFDiVzS89wq+/PoXfI/5qfEAdLs2vFBmomGLTb0uqFHpwoM2x61jLlpANbpWQc
	n1p6xTU4FtF/SOi2N2AVlXC9ZXWUJ6tGPjvDeSJ3LChok+mXdCWWkU28hGlKIINWnInHkFiCAS2
	iEyi5PTFFjCyM=
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876755ad.54.1797489396069;
        Wed, 16 Dec 2026 22:36:36 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876635ad.54.1797489395530;
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v8 00/10] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
Date: Thu, 17 Dec 2026 12:06:16 +0530
Message-Id: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOGCI2sC/3XO3WrDIBTA8VcpXs/it2ZXe4+xi8QcG0cTO03CQ
 sm7Tzu2jGYFEQ4cf/6vKEH0kNDz4YoizD75MOTBPB2Q7erhBNi3eUaMMEUME/h0Xvop4ku34Jn
 jRmkrNGGtaxjKby4RnP+8ea9v33OamnewY0HKhouhx2MXod5czehf14bB4ZliirU1FamkZFbCS
 0jp+DHVZxv6/pivonU+jSEut/yZl19/Ss1daT4EG9DcQk5WXO29EjyLDanIDhEZcY4xkFQSyc0
 DRP0ilOxLVEaoo21WlKzVoxK9IYxU94guJcI1LRgtZU3+QdZ1/QISjnP04AEAAA==
X-Change-ID: 20260824-glymur-phy-v3-b67c4702dfb2
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6404;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ECc5tuIFs0LwWRDKGDqwDCiIVv/HALKF2T9z9+woea0=;
 b=qLtU+6VS7t8yB/THO/avPGbzNLCIsbPnnicBWZYM2ZRIjLb1J6Pyb/CFnzd9Muid1+Uz8kkSF
 B2G4XSeow3+DMkiDC3nIjUPwpdcS22/T9j9Lr8IJyGPaX8vNwpOrg1V
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: jVNOy571TxEbC9PGRltiVJ3Gk0V8pLKl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1DX/ac4v8wN2
 GKrZvD220PUCJhPFvvz18AG/ERGpwTKwyEMlFXz5OeisCBQLpkRDWz/1HjZ0qLb61lqYtvS5Hdp
 wLp/W/Ww2r0djDgLFwNXPK9f4LE0pZtiSuQPUJlvyAQsSM9gBMx4K+HvabibVZ0EjG41cFGqTPb
 Kvy6SlvPkPU2k125AD2ONOAnVH+OfwgU0rKy8BsNaKdMCrSXVZu1VR85HRhMuyYtZJvP34JMNv3
 bgnatHVdTRWRbdun5HBx4doZrJEy/U6GTQipz/wWJM/grZdsBVdLhg7FHXABCeTzFtVqJceT9Hz
 RPpj6QEwbJIuN4WKVVaN9EhuaQ9AklMwyn/RkMdQ99rTddtaZy0KMOw2Qbq0/9U8NUJy6ctZPEQ
 LGe/nRM0sRjClNu0K1OsZw01NIU5DV/bdbu+TMDhh0mKXo+4+PJcE0zVKRaH105Z1U1fy0k9ncu
 ESmMGMNPq7tLjfke3+w==
X-Proofpoint-GUID: jVNOy571TxEbC9PGRltiVJ3Gk0V8pLKl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX5pyA2qvCklSR
 /MXBZG/I5+BbstmRizXeUsokSeI9FaahjWBZrUhCBrbue40kkLQxlCNOLjbX/bVQcJ7BX9jiH0c
 3v4T+eUIxtMeBhAzLGQYSARrN0xkSX8=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b2382f5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-x5z6KlyJpaf0giz2FsA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223637_760386_57043603 
X-CRM114-Status: GOOD (  16.32  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing DP PHY PLL and AUX configuration for the Glymur platform
does not fully follow the Hardware Programming Guide requirements for
DP over Type-C, which results in DP link bring-up failures.

[   38.158644] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link
training #2 on phy 1 failed. ret=-110
[   38.160656] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link
training of LTTPR(s) failed. ret=-110
[   38.167330] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ
0x01000000 when not busy

Update the DP PHY programming sequence and PLL-related register
settings to align with the latest HPG recommendations. With this
change, DP link training completes successfully on Glymur-based
platforms.

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and
settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Changes in v8:
- Addressed and fixed the correct sashiko comments.
- Sort the changelog in reverse chronological order.
- Drop the commit "phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()".
This change requires further modifications and proper testing and will be submitted separately.
The remaining patches are independent of this change.
- Link to v7: https://patch.msgid.link/20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com

Changes in v7:
- Rebase on next-20261207. 
- Added dp_aux_cfg1 and dp_aux_cfg2 for nord_usb3dpphy_cfg
- Addressed the sashiko comments.
- Link to v6: https://patch.msgid.link/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com

Changes in v6:
- Drop inline unncessary comments (konrad)
- Fix QSERDES_V8_LALB_CLKBUF_ENABLE value for dp_tx lane from 0x87 to
  0x8f in qmp_v8_configure_dp_phy(). (Konrad)
- Simplify qmp_v8_configure_dp_phy() poll sequence: drop the redundant
  intermediate error check and the second readl_poll_timeout() on
  QPHY_COM_CMN_STATUS; return the single poll result directly. (konrad)
- Replace mutex_lock/unlock pair in qmp_combo_dp_power_on() with
  guard(mutex) and drop the goto out_unlock label; use early return on
  configure_dp_phy() failure instead. (Konrad)
- Link to v5: https://lore.kernel.org/all/20261001-glymur-phy-v3-v5-0-3848c2615d5a@oss.qualcomm.com/

Changes in v5:
- split two patches into more logical chunks.(Mani)
- Add proper Fixes and improve the commit message with rational for
  the change.(Mani)
- Fix the 2-lane DP that was broken in v4.(Oleg)
- Link to v4:
  https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/

Changes in v4:
- Split patch 4 ("Rework DP PHY runtime configuration") into 4 separate
  patches to address review feedback (Mani)
- Add named constants QSERDES_DP_PHY_CFG1_V456 (0x0f) and
  QSERDES_DP_PHY_CFG1_V8 (0x2f) for the DP_PHY_CFG_1 magic values;
  use them via a new dp_phy_cfg1 field in qmp_phy_cfg (Mani)
- Set QSERDES_DP_PHY_CFG_1 to 0x2f on Glymur instead of 0x0f (Konrad)
- Update qmp_combo_configure_dp_mode() to ignore TypeC reverse state
  on Glymur via a new dp_mode_ignore_reverse flag in qmp_phy_cfg (Konrad)
- Fix ignored return value of cfg->configure_dp_phy() in
  qmp_combo_dp_power_on() (Konrad)
- Make AUXLESS_SETUP_CYC, AUXLESS_SILENCE_CYC and LFPS_PERIOD writes
  in qmp_v8_configure_dp_clocks() rate-dependent (Konrad)
- Remove duplicated LFPS_PERIOD write in qmp_v8_configure_dp_clocks()
  (Konrad)
- Make LN0/LN1_DRV_LVL writes swing/pre-emphasis level dependent via
  new qmp_dp_v8_ln_drv_lvl_hbr_rbr and qmp_dp_v8_ln_drv_lvl_hbr3_hbr2
  tables
- Make 2-lane drvr0_en/drvr1_en values in qmp_v8_configure_dp_phy()
  depend on the reverse state (Konrad)
- Patches 1-3 are unchanged from v3
- Link to v3:
  https://patch.msgid.link/20260828-glymur-phy-v3-v3-0-8e73ce7c4636@oss.qualcomm.com

Changes in v3:
- Split the monolithic patch into a logical 4-patch series (Dmitry):
  - Patch 1: Add DP COM v8 header and fix register layout
  - Patch 2: Update DP PHY common init tables
  - Patch 3: Update link rate specific DP PHY tables
  - Patch 4: Rework DP PHY runtime configuration
- Improved commit messages with detailed explanations for each change
- Better separation of concerns: header additions, table updates, and
  runtime logic changes are now in separate patches for easier review
- Link to v2:
  https://lore.kernel.org/all/20260721-glymur-phy-conf-v1-1-7c8909552c5e@oss.qualcomm.com/

Changes in v2:
- Use the DP-specific v8 COM status register definitions
  (DP_QSERDES_V8_COM_C_READY_STATUS and DP_QSERDES_V8_COM_CMN_STATUS)
  instead of adding new N3 USB/DP variants.(Konrad)
- Drop the qmp_v8_combo_configure_dp_mode() implementation and
  reuse the common qmp_combo_configure_dp_mode() helper, restoring
  orientation-specific DP_PHY_MODE programming (0x4c/0x5c) and addressing
  review comments regarding DP_PHY_MODE handling.
- Include phy-qcom-qmp-dp-qserdes-com-v8.h for the DP COM register
  definitions.
- Update patch author to Ritesh Kumar.(Konrad)
- Link to v1:
  https://lore.kernel.org/all/20260419-glymur_dp-v1-1-ad1067a8e8ae@oss.qualcomm.com/

---
Ritesh Kumar (10):
      phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
      phy: qualcomm: qmp-combo: Update DP PHY common init tables
      phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
      phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
      phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
      phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
      phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
      phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
      phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
      phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 361 +++++++++++++++++++++---------
 1 file changed, 255 insertions(+), 106 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
