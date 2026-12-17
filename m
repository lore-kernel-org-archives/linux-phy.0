Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CF2606A32D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpbhOniY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioU+0V/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi/Mq58I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gUEiwExBsQLbEGukiBv1g//IRbkjJchdFVaqevIgsbI=; b=zpbhOniYlJrmyW+kLMEaWpSPoP
	bdtqlqsU4I+R17lngJZPByZaNsCkF46ZceSFggYTfUyea509dFF/Ue4S71bCwgfLQUPMV8NNhjDno
	o3Wwr9A+2UCOvFktLOeopEZnFnUmX0pm2sc/qpiayZBCFJUMkiK7IFFlGh2TD3mKLSEQge5ePfpL1
	1iKMC6f7En3FhyFggywiF1oNFGGbNYbBMJhi9iJmFuh4GI/zUFKAL0+zVfJx+frLswmkcZpoU1uex
	35DX3SSsougSAeaE7ZRsgb4zBZJM7RIcArW51HT6HmJsfG++AlJUDSp4G4Or2ubUbA/IOym3G9Fzd
	wZ0xkodg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3A-0000000GobS-2Ba9;
	Thu, 17 Dec 2026 12:57:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB37-0000000GoZy-15ai
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:57:34 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaRD110281
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=ioU+0V/l3bAQ75fL
	gGkjRTssMqT3xGowOGUwZ4dkgrGmhEJBznvUbh/gX+4v/TZbOQ+HYFZ95zZNmvpT
	d+ExdmDvf9wAvqTfuc2iktsoZDosHOJHBk6PLAB4y+60dFzBN03JlHlKhwROq2iC
	DnatULgIZh8kYwcRwy0p6Y65Cz1RkPSqPa/8I7r7OTD+inBQCnjCezzJNFFbmRUr
	OhLNH4RFnxZPL58zCwgBX1HSaplLQCOLmgEyL1Ki9s8xTHYT/oKmVapVwLbhHl5F
	FiSewIvOZtdo4uEwfdVr4Hvjbc4IaO6p52AMyk/tKU56twLhFYwp1Nejq424haye
	4rs8Fg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0e2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:32 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so585639a12.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512251; x=1798117051; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=gi/Mq58IrCoEG9t4jan00eKBD7uCXG2xImjq/5P+M4ILVtXGwWg8Rgoa7nrUa6m7g3
         g8Z0XNFrxKBZv6CTV1ukfgDZ24QBeeLhxlWOzzi44rQw51mS8bJbEPWglL8NBQKe/1jH
         toKUD1tB+pX8eW0tHY7Gts7uCTTH28lAE0HlyhX4dAitArlkprf8ZgTFJuPSinVt1dtC
         rx+72Fi9mNihWmcKzPpQACJ96KnKOh7UGUKOa4K9lN2pYZ3Ix7FDkVM4fynUtSBoi85Y
         84R6s/Z/3AQGc/cKnZo2iNWlis3MjD17ZTvB/GuXAVkYSy+5mJU9yy5NZrSfHUY5/If0
         F6uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512251; x=1798117051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=BpZRMUNvi0QvP88ulrFBgh6ldBLqL0YrvYjruHORkPX4vu40aDxeQDsQyVfKFDwceN
         prfA/GUpDMdgR2kjo0WLBIJmBC8A3oOmJFrSLgAg02LMQXzzEXdGthDWxLgncDXlHbTM
         wKWQw6fMCSVQbL5WpRp2h0iI30aK1eZ3V8GgylMtZ9cUcmg+A7GaE661lMyoqBnB3BfV
         Jib2TskTWCjgZWirLRGag3WV2Swm6+BjxqXGpwVs374MktLMcIL79yuYlNA4ac2+fosM
         OM9OEoeEASJu5SYSPjKiXxWgzHebQb/RaQyshQJ29l4jDGFyAgclnNyZa+6wcMEvWuoV
         j0Hw==
X-Forwarded-Encrypted: i=1; AL+hErEbsio9zNP3Q+bn/fNt/NBdZtHfQwmzi8kQjX2tbGremUKJUlK2Igj9Sbk/WlLQl3Tq3TtvVx490C0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGyelbdYuQvKCoLIcTApEiiaTVd7Ntfl9kxmGeX6Waoo205hlWn
	IRoh2Rmk1/h8hW3LN/5CwZ3neBKw4Ny7Ij2yqCmDEHaoNIxPCMCiT9t+wy+o4Aemouzey5l2eXW
	e9DacyLkO1rgRExv9IrJLJOORS10+5ZazVmPtmdaiknyXzbIm1tSL+psbBL2+SmpSpzZr
X-Gm-Gg: AZFdTZdKw+z5Ciucmtt8nNiRgoZtPgTni8WSu3fJJf0NoP7qoVrPUgm6czMehGO7nP1
	4JqdOFGr0bYpOywQxzDR0j8oxB1DqxFtqJC+T3MH5B5V+O6S5gCpp0ND/2mtAEGBi0BL54dsV7T
	tUHBTBIVZuFYNXE0FX1AtQ7t64qD4w7b7n7AbEGDIz6o4Y+ANVNPeAeTM6lhTQqQgQKp2vxX5/l
	+TUPb5g21iPZnAGBr237XiO2dUO6uke72sElUCd+pJGOzQbydphWZj9v3kWX6P2+dE8JFwzaK5u
	9Skg3W21ISU0/+7GlLOJzkhNlNGZdLqRyTCV3HuBweOL1usb0h2gUt1o+LBP1mrlcb8IQoQmJKt
	rXl3VqsxVSdlxfPJ5BZrALsHt4wSbT6NyiTwHlMamNudfYtBoVZt9B6W+Eqd5QU32qyRbSaRhj1
	yMU1L7i139C0g=
X-Received: by 2002:a05:6a21:8a8a:b0:3e2:490d:5143 with SMTP id adf61e73a8af0-429e5fd5d70mr2031242637.10.1797512251037;
        Thu, 17 Dec 2026 04:57:31 -0800 (PST)
X-Received: by 2002:a05:6a21:8a8a:b0:3e2:490d:5143 with SMTP id adf61e73a8af0-429e5fd5d70mr2031205637.10.1797512250574;
        Thu, 17 Dec 2026 04:57:30 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:30 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:04 +0530
Subject: [PATCH v9 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=tEXz4AzvV3Y3fh4aw5LTn0QyszNSTbw811fYjDXcCrbPMUdKaqcHtrBN+zISk0eSqOWdkcG/Y
 GmOAP4pMy3RB44mZQ2bDVObFXZBnIk6thkYLk/6ax55LnTWSW2Lhqts
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: KqJbwCdhK6Y8xt4x6gT9lETE0hRISbrI
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23dc3c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: KqJbwCdhK6Y8xt4x6gT9lETE0hRISbrI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX8F081+hwHFCm
 Kp7LoMZleZ9P5lG9ksZU7IF5pCdeZdYuY+5Cq+UJ68WUd7y9E4g78D8nb4eocZJavf3/ANWMrpT
 CRlXQfrnZ7jAgC9MKDyJTBYKz+dY2fWl1R92PnXhSHpNz4hU36IlTylAg/c5pcCA3mZ2UivXM0p
 L2hE+6IvU6UU5Jg2jCExsG9cpRpyT+Q3FchKGAx1GnxWWcQ7V6/KoFbdTyiwHsih8QwiqyTIg4a
 d7tbQna1sV1I7Domm2cKASxXHZvp5V1y6Ptsi/NE0IoEGgn8tIYsFiQdjhviXF2k+C/aazva8AV
 e692X86yb4RlIRssH4JjmABODN8B1nAYm0Tz4SIkgID7cyB8h1W2jLyH1jiCJPsz79Tk0Fk/pYS
 aXCOByqVI2NiLp9npsVscS07UeWoH/bJGGj1l8i6B10PcEwWFaqbElmN/nZg70cm9wbEMIQqqcq
 +2tCXYOjxv4Or1l9+8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX6QhhjrPfQoIH
 h2Q67cA+IFGN6TDKgCnbehkLAKfztwWjMi6tPhm6dYBvOfDf+IcPc2uBZr34byERin4M1A5RZtX
 pzCh2CfOv81G0KOPEg0+oCej7HgZtEU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045733_410738_9F8D8949 
X-CRM114-Status: GOOD (  13.48  )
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

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add the new DP-specific QSERDES COM v8 header file and update the
register layout to use DP-specific status register offsets for
C_READY_STATUS and CMN_STATUS registers.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..80a909fcef8e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -52,6 +52,7 @@
 #include "phy-qcom-qmp-dp-phy-v5.h"
 #include "phy-qcom-qmp-dp-phy-v6.h"
 #include "phy-qcom-qmp-dp-phy-v8.h"
+#include "phy-qcom-qmp-qserdes-dp-com-v8.h"
 #include "phy-qcom-qmp-dp-phy-v10.h"
 
 #include "phy-qcom-qmp-usb43-pcs-v8.h"
@@ -328,8 +329,8 @@ static const unsigned int qmp_v8_n3_usb43dpphy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	[QPHY_DP_AON_TOGGLE_ENABLE]		= QPHY_V8_PCS_AON_DP_AON_TOGGLE_ENABLE,
 
 	[QPHY_COM_RESETSM_CNTRL]		= QSERDES_V8_COM_RESETSM_CNTRL,
-	[QPHY_COM_C_READY_STATUS]		= QSERDES_V8_COM_C_READY_STATUS,
-	[QPHY_COM_CMN_STATUS]			= QSERDES_V8_COM_CMN_STATUS,
+	[QPHY_COM_C_READY_STATUS]		= DP_QSERDES_V8_COM_C_READY_STATUS,
+	[QPHY_COM_CMN_STATUS]			= DP_QSERDES_V8_COM_CMN_STATUS,
 	[QPHY_COM_BIAS_EN_CLKBUFLR_EN]	= QSERDES_V8_COM_BIAS_EN_CLKBUFLR_EN,
 
 	[QPHY_DP_PHY_STATUS]			= QSERDES_V8_DP_PHY_STATUS,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
