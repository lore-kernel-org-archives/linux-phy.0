Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0395F606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ozRnfdmu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Am7GV1mX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1BDiEcq;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYhYVvDK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n3MKBtodMdCAedca0xpQ4DU+LGJ6zBIfFHaavN5o1gs=; b=ozRnfdmueX4rQWP56sGvMvSPNw
	fJR35qQv7wK8skwqpT6V24DtMIsZvaO3vVTGjnbLNZ4SCwTOkcOgYrvzC/g1eYtiTEcWKcp0P9HmO
	6FRUlTgrPsmQlSLKls1I+pC0WEtqoZQtI+QGql/SrKKBvSfbxVNOMcR1onlMHYvveq8LshFZe/1UM
	E92s1yXifGIpJFdzeiDar83H0TCrz2RsZMbRg3/4ZjLxHHncu43s/BCfiheQzOpzE7UReNJu6Znel
	J/LDDHv/N/ktJrZu5gjwHBeAfggojQSA0ykNCrH47HczB9vu69bDzo0fgpuADJzNDt341ahfaPnKo
	TtutMrAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXr-0000000BJV7-2vup;
	Wed, 09 Dec 2026 09:01:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXa-0000000BJOc-3GPX
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:00:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=; b=Am7GV1mXg4j3TR4KVmVKgD7o5q
	DMBc2HeaPqHpc+CrYIEHznBR35QWvy2fU7eJV5Wd8HT0g/kx7rI0+Vmr7kDUMPEwn5e5iCVubyKS5
	rl9oPw4EQVsUifv5P7NzegD31EPjezeFgoORZuFqCUhC9B0f+bys7bKjj6j1cU0CCajyea0cd8HCD
	Z1TO+GwMTubPzof6G2aK7Yvv2zoERBcxyIoNUAxcrVEh14pdQagFY6t+sekWsTM6m6GlTrph6usSO
	zMnznwvMso9kI6pCfX9qvffBMr5YwCZGemwavL3mtB1JCl0sKQue5GdOwSCYO5abtpCUe2BO1gzUs
	yV7HiETw==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXX-00000000Wvj-0oMQ
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:45 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aAFE031057
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=; b=O1BDiEcqwH1Nm45J
	fMpBd/ilN/hQlZCyXb1C2kry2l38GNW0r5g+YZ2KANy2mpfqIMzQaNBb2VdxO75D
	FEfJ1Z77ZFLV2nUbdHVMrav4Jm5hzBDmACiRhhcJyj06f6CyW77iBncZAn7DEXk/
	NObEMzv74DrE3wu6RI0p/Ez8FswMFkd+zhiAkGW8ptbl67N+vB4uSHxQBg7SkYRj
	AOtooSzEjoJa5KQjOWiS0i30GKU6K+9Ta2cz4a1JxF7BfqI8XDaViei1mnPtTkOa
	GXZe8v5bbKDTxoZgcOhvr/qM8OrigLNI/WY60P6YZ56tTu9rzbHqbcC+rjft3PI0
	g1IsCQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2t7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so7955595ad.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806838; x=1797411638; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=;
        b=GYhYVvDKQj2iOg9PW6DbWfmCbHf1dr3440TWvcB5CFu0fR0Oz2dSFu2oU1zUEq/l5W
         KaKFIjNH4NLC9tOIl/H7+np3M2l4PzyUWI/PTBW+fPGTAT/FQnKXeoUBcULL7Mwqz5Sn
         4y1/hDfxqRUluC4neWyZY26Ie1eM/D6z2ynKWVd6QjQhNHt9KPJq40oUmtHyL6+ZZzBf
         miZZwhnHdERbyx3YEq4FzERQpwsgOp8zyYGpNqE3k6C/LbpnaPJn6DMNgf/1waUcijCb
         Ziyur2iRGbW+r7aaN7rem5WKoTIvZKJa9ovGp7Ek5CejFE2sp0g0AWvoj7iM81YYlJAF
         qc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806838; x=1797411638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRFZoiyIqOJ1Zt+5XNOczqDPAcAB4gOLNugQyW46yT8=;
        b=CYI6FicMrC8qxVOXLGE2rTYJ7/BLyitrPzkh6e0Nbv+vlF+NVxsQDnP1TpTrzT+3RB
         rzjA3ORKFjynBBOFcRrbcP3MKNAoDe5CrS8Mo4GldXH/D10iz+MN7CxxvYk9PW8DVDkX
         rQ1/O+NrXewFED1f3Lb0CSyPOmLsIEB3WoQ97fiDVW33NmX8U43hq11HIGeyOByML5rm
         UmF3dq2wwJL3MhTeatw5NtsvA9BcM31g6ZXi40fxb1dlIZOF4lA7oioZH5u4wyaneWKM
         qCWXzCzwq7NYcmGhtSA1ot4NJWd1HZTZ2BO28OyQLm+nQQMFxlfh7H77UCFP5zvFoeYf
         lXmg==
X-Forwarded-Encrypted: i=1; AL+hErGUlzfXwpWbk+m0Uo9RD6SJ5i50sq+p4XGsxT3S0zfIX9LUAXg7TYA0EsHLklJ3dVUFhp38xyHyvqs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHx5dX9+mKm7eZu+XwnseeBxydP58eHJEhqM1tYcRd33LVci45E
	RkeUSA3wc0O7RCrJLcmw+3w3rNrDFZhP0zZJZeJ+gg3tC0FdSCTsH/t97+wm65RnD3ry/IMnbbu
	Ru3I4JdIN2jtC8eMrkla/57s5kF6P6S43enx0nMDKT6ZKrPshqTkRM27tAyLIxtFoQN26
X-Gm-Gg: AZFdTZeEBV8K7XOMP1vwR+y9QmKAV5QGREePeI4+BZO1FdEMJDhb8O2M2UZl9UJDcOs
	z/pW4qYqDacq4OUSXuPlbAC7pX8mNzJyHBOgL/CNymTDFk856JhzYBxdEPKXcMj+koWDyrnAFqX
	vBcNYJO6BFjVKOqhpXjFuN8WGoVfXO9bp9qAGEK92l25uNncLT20sDnedlFxAEK4P1rmqxw4Caf
	xOKCgd/5jnpgZ+L3e1yWuL37v8mAX7jhExYt/w10BEhhAI1rHmWoyfDI1dihQptN55pIvEBkidx
	r9aZDFf2+r1XtrxSqIQqpP3R2WAYi5TqLq9zJq0P2uztLK5YPcJLy8TYpqtyPRwNsM6GUP+ncdr
	FAKMHwJQh7ZXPdnJ0pxxcTKcbae3QohZAwMpTSt6xf3kXs+FjnLvaGOovTZwHYWIHeYw3dGCpMl
	aa
X-Received: by 2002:a17:903:3c2f:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f42c550aacmr20834985ad.62.1796806837801;
        Wed, 09 Dec 2026 01:00:37 -0800 (PST)
X-Received: by 2002:a17:903:3c2f:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f42c550aacmr20834195ad.62.1796806836918;
        Wed, 09 Dec 2026 01:00:36 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:36 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:30 +0530
Subject: [PATCH v7 07/11] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ITkj96tgPnewAX6big/b0CDeN8fjfKLqlPr9zhPNSKc=;
 b=VRPZWuy7TSjjIYQnYSjObTSicHAiUiVHhvq/Yyud+K/pF7GCFP0Fw/c923Ky9jGmg1DLnCd/z
 AlPRcNZ7vLeAMVdcD+SRlr4kU/bhoiTF23rmCDTHY+xMnqivpKnyW1S
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: GbAyAiPt7rvL2cBLJVXdUWyuN3vUeJ3i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+kZM80pjYKvg
 hwbelUUbYyViW6RMdfKl8gjm5lWIRzcSjNZA2tUCVZ0/VEwIxBPNKN6Vp9ne829Q2Fy+Vz5ZbNf
 h8HBFlZogcm/uDdUcETnjmO9f/uwiErccloCt3GW7+HzA+Nm50M4C/vTYfx9Cnki/ViZC42nf5r
 Li//sUS5iVLPHjyAR6HzPFiOJeggcx7H36VTzorWe4NHt8F2U6k98g/k6UMeeI4UoXIeXZtczjp
 xxzHMehx5kdvF1Y/7LH/Tz0XGxxeU5/r1nNHWJXvGJTtp9MKuF4EOTYF+78qZS1PbCqHyAztLaw
 PDn5ptiIjugSeDPowqF1zTmUO+69m8jZb0MBPrSq9VEK7fZ24upLy95fOWssOnfjP06Wc76sS0H
 1dM4AdJX5Q69d9vZ6q5JJMp8iv8BQsJ2juxZ4oaoaX9z0t4D9neNmHttezGX9e9MNL/2hd6boGK
 RblS7DliXsl/SRtiuhQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1918b6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: GbAyAiPt7rvL2cBLJVXdUWyuN3vUeJ3i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXwO0tdks8OqQK
 rqEFDuMSZ4EUk7pDTCcMV5D0mZURO4tO+KEzUlJdBxq28g2IussRfLQp2D6iXbDbeoIlUOrV313
 iZNEmtPLvjmIKmp6Fsc2yqG2f/vOQgs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090043_836468_88A64F5A 
X-CRM114-Status: GOOD (  15.43  )
X-Spam-Score: -0.9 (/)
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

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Extract the common DP PHY initialization sequence shared between
qmp_v456_configure_dp_phy() and qmp_v8_configure_dp_phy() into a new
qmp_combo_configure_dp_phy_common() function.

The common sequence covers:
- Validation that dp_aux_cfg2 is configured for the platform
- Writing dp_phy_cfg1 and dp_aux_cfg2 hardware-specific register values
- Calling configure_dp_mode() for TypeC lane orientation
- Programming AUX_CFG1, TX lane control registers
- Invoking configure_dp_clocks() callback
- PHY_CFG reset/enable sequence
- Polling COM_C_READY_STATUS and COM_CMN_STATUS for PLL lock

Refactor qmp_v456_configure_dp_phy() to call the common function,
removing the duplicated initialization code. Update
qmp_v8_configure_dp_phy() to call qmp_combo_configure_dp_phy_common()
directly instead of going through qmp_v456_configure_dp_phy().

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 98 ++++++++++++++++++-------------
 1 file changed, 58 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 2e109b59f009..8d6d1f6a1440 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3849,6 +3849,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
 	       qmp->dp_dp_phy + QSERDES_V4_DP_PHY_AUX_INTERRUPT_MASK);
 }
 
+static int qmp_combo_configure_dp_phy_common(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u32 status;
+	int ret;
+
+	if (!cfg->dp_aux_cfg2) {
+		dev_err(qmp->dev, "DP AUX CFG2 value not configured\n");
+		return -EINVAL;
+	}
+
+	writel(cfg->dp_phy_cfg1, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
+
+	qmp_combo_configure_dp_mode(qmp);
+
+	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
+	writel(cfg->dp_aux_cfg2, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
+
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
+
+	ret = qmp->cfg->configure_dp_clocks(qmp);
+	if (ret)
+		return ret;
+
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
+
+	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
+	if (ret)
+		return ret;
+
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(1)) > 0),
+			500,
+			10000);
+	return ret;
+}
+
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
@@ -3949,48 +4005,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	writel(0x0f, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG_1);
-
-	qmp_combo_configure_dp_mode(qmp);
-
-	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
-	writel(0xa4, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG2);
-
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_V4_DP_PHY_TX2_TX3_LANE_CTL);
-
-	ret = qmp->cfg->configure_dp_clocks(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret)
 		return ret;
 
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x05, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x01, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
-
-	writel(0x20, qmp->dp_serdes + cfg->regs[QPHY_COM_RESETSM_CNTRL]);
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_C_READY_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(0)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
-	if (readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
-			status,
-			((status & BIT(1)) > 0),
-			500,
-			10000))
-		return -ETIMEDOUT;
-
 	writel(0x19, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
 	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
@@ -4019,7 +4037,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
 	u32 status;
 	int ret;
 
-	ret = qmp_v456_configure_dp_phy(qmp);
+	ret = qmp_combo_configure_dp_phy_common(qmp);
 	if (ret < 0)
 		return ret;
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
