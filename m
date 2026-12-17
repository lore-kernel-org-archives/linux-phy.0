Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97CA606A336
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuQ2Dof1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjpkTqny;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXlg59T3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gUEiwExBsQLbEGukiBv1g//IRbkjJchdFVaqevIgsbI=; b=uuQ2Dof1BpGDX1krJ+Zizm+p5K
	sdJPBIdLz/t5pzYALsMaEXrQjrOkPKfIVsChkEmFMHQ844zLzTlai6/ILpg7Nn2UbL3BVNqujlAwc
	AaSqKKIb4d6mi77KYe8cxNCIJIbouj/GmJfgrxE2j+VECMEn4/EwHhRPb4RA/brmpomCMZCcmW870
	+lT0Mof0on5K/Ci1vMSu4MGAinueyh8OnbaKTVQGbZVkpKb3vD+Dd/x8KN0EdIFOAO9Swrm9q1EoO
	gCADtE1DMjXXcLTitTiqo1a7QsXfnihkwYzJXjAReSzQDOzJRTpyNMwbdOHibuPAc8YzT+PT1ZM6c
	3kfJKmpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56b-0000000Frgn-2308;
	Thu, 17 Dec 2026 06:36:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56Y-0000000Frg2-3oPn
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:36:44 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCsN1849587
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BjpkTqnyrnnAg1cO
	8WSrqrUyXycEPSVtAGLSxdZmpcX5Pee7eM7AY+xpIfAZn/BacloqhaDvYVsXB5dA
	sjtN/64D9vWC7pH+UCoXHB+KJzpYRS4PHF1eZhdTcC6d5KzwGMmUoqNwkChQJDv1
	CWBOiMBmUeVpVeaBq8mPR/+ZkmJvp1wKSd9x4fijNhLd3bWJMpYicX5EME6dKJZ1
	nYo3STGEy3xxv7AYsE0Urypg1L4HdsQFYyW0TAa+gv6to1/cmCtP2sWhb8Glqayh
	lzfrcbMAWv9DyMo1PeFyTLKCuRZWLPvfoAhwpd533stB9OjFDr8dbzaXI6MSMf6T
	Dz9GXA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjwvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so4026665ad.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489402; x=1798094202; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=eXlg59T3HLygnAO4oegT07jMEJ6jnjWcWifOIz9+mGkfL822wLp9FOyDzL9+u5TjAQ
         wucB3n7Df07ki7mwnfAv35Gq8erP2M5fOARyI+fSxpzh3nXfLpYrz8pQKIFbr6dh3P9c
         TT4GlRHM8V9T9Xe2Yu7e5WzKzW6mJlyMZEfND+jErdSyrVZIxZ7vjkwTK6+RK0JSxdYQ
         TI/m6sCAabQMRTqL2Bqf3tybEuQgWAob9iJcZCjqwIiLgvz7ZYV4VZ8jh28zXGoReMUA
         1lAreYjFpqnIoqvpHyPM1J4byrQfAz6VL3sU2f3PShtZf23Ps8xIIn74oy82uIQDNBWq
         0Leg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489402; x=1798094202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=2tqMsSj5UzOpMHW+MpgP6q6VK4nGFe+n9nVrPtqI9og3xmVkDKyKUHoZQaWUoS0DXz
         rEtA7XmpX8ltNbVFIL/rt3MeKxqyKeT8PQWZDD262Fyyg9YP2onBGDfeabm93xOt7yUo
         UDqjVfxn91F00qNUi5hGPYR+BUosYDAFffSzMUAftLX7pzmWpPQIKIRHvQgwlWWB5jt8
         QRZMgMDvlwtMfsKDgaSICjoGZxF7JKeLF4NuO95/sRiVfLxyVdToglLTPEpLqW8qJVP8
         r8i8J4R2YDxLzqxmrDmk0tt/sMx6pUM6iFPmmwiQxBkYS0ayMRZ14HmqE5ip3ruUtco3
         poEg==
X-Forwarded-Encrypted: i=1; AL+hErGAkInNiSP7LmCS8hm1xRyyeMTmHw+tp8lox8EMSLzeWKIVmd1TPvrYJ+6PRPVD7WFrvmd5FCoikTw=@lists.infradead.org
X-Gm-Message-State: AB4q+uF/rV8XkGRO7cuC1Hel1YX2Hfzw9JENwV8ICUHjZNOHDgJIYvfE
	FEXJDczik4rOVSMTPeLMdLdZX04UuG68gJ5EIb71vqjHuhSzS+kmMLLADCshRvB2z+iaW5V12Zi
	YzldB5nITdcHtePO8umOm/Z8lTRqvv+R/HLCYUMgCC2SrnP9gBd9tNirlwSM7LPOnUKBu
X-Gm-Gg: AZFdTZfWD1WLOZIvLwGMuJu1Hy0Bkge4tyt12T9UkU1jTOC/rCQ6hENr2pFwhsyanms
	WJ43PEt3EoMIpOdJRNBHb+9KwsCRh31lkvjR3ZDMeiP2UUtNTPLurkHbe+NnP6zfxz/Sj8JAJCZ
	AyEFKQW6X1YIHLorb8STbqhua98heMj1ZjlfC66//t+9j36UrR4hnIMawM0NczkVZK+OS9vkmAn
	YG66PZ8fDthCUqOzlmdunvYLQmCk4CIqUg5QHrrhE4Y0P+r7YL2Eb7JvQFKn1yi33OiJ7hoTQp4
	ckuwVAgm63h74V2uCFABMCWraKSh4+GzfTB4rnpVcNVAzXR2pSIeKLC59HEk4v+IBHVq8W0+Iy2
	ZOC8g4jSpQUSZWR1h+zOPn25iBGitclRXzITtVANL55qs4wo7qtgWUdkca97EbTJrZw9IuMmeqX
	I081435UwEEag=
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663495ad.25.1797489401852;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663305ad.25.1797489401372;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:17 +0530
Subject: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=4QDz13WJxpV4hYqNOvmrfV6vMDc1yrU7r32/bRlqBP4XvXZPmhLFnqD2EJstcFyJ3CDIl6pcr
 jgaJJ1FS+AlAmXze/k6noIC0EEjh34bK7ERhFXsSd8cQn+r5tUvTn2Y
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 2BIqlwicDa1ZwjaJ-mXd8WftjFAEPLpM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX7YefZguBu4DR
 zCBW9sbuQATiuZFko3rESzq3dmv1v4kqmStHAEk66J3pUip8Da8GxghjEFRGgpcu+qRkzXD7IiT
 oIlb2/QZOjivxpoAYIjvUyk0XOZSu6w=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2382fa cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX6LH9Yo8QJjPM
 bSZVOK9r5asjIjqXtJMmZZK/8J02MdxV8/4+r8P3kiy570knpv0U8Z4fuSws5xDxVwIs+DsrVa/
 ELz0JMMpQzhjy+dcWb4gaZI5Y71k+Kum9ZBRLQmFV+PEBVZrgEA5cBOVv80pyheQWCLcVuvn0TB
 QTUyjuEj0fg78UArU+Q+gt8F9g2V4ajbUOPFTIbeYtwBORl7GzeajXQztAktbXrZhUEV5IjebVA
 nIAgoJPCr71kvrz3dTEuHPsD4OjfksrA+fvOiE65QaBnLx03+5nf7RyVeVbV0MlGBabitRzIbLv
 EipqZFIKueGKWP28j2xXMORfyNOD0FDdU6K0WNjGBymDlESljvqwijJ2ncrOgOEpynNxxInBKqn
 ++9fTYMfCTM8B2sEJvyfV71srIWIemd0TnkZWEBWrxT5zA/NQ+KsdtD2jubWX3/PzSaw5Hse1ba
 gTvGAWOrweEfC8zEong==
X-Proofpoint-ORIG-GUID: 2BIqlwicDa1ZwjaJ-mXd8WftjFAEPLpM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223642_958951_4D08DD18 
X-CRM114-Status: GOOD (  13.71  )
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
