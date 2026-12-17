Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BCA606A323
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amMfxjb6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WXrKk2PO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIjcEkNL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JGMGq9uj8CzL/gv92IXDJLecNNra5FwhP0hOTQxjDCs=; b=amMfxjb6QWDWcI2p18UkGcWjPb
	VI2UeMoVr4z7ZWC+1n+YDALBVhiNLJDFyKvfqU5xbYbHQ8SNpO1//J3LtxdXIr3MaiUGzSJntKboa
	YnBwIJ1HV7az3Ao2l0RQCrZec2T04T7iO4NhA0cTCu2GMDHoxqCPrbYoCGLmJY/PzuCaGKcBguNQI
	5GO2hRdpoUDGbTjpZRAkcfhTC0AEVZKj5WT8WT8DSzYl4BFrhISvrVspvf4cumwdqP0tyXNTBFbwo
	VKJeU2FNIRXiQiA8JXEYUk03yRg1alRJ9z0F2vv+xh16mZz9H8Q9PiRSXpGsS6wuUOC30rilg8CQ6
	xTbL4Yaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3W-0000000Goge-3t90;
	Thu, 17 Dec 2026 12:57:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3T-0000000Gofz-2jSi
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:57:57 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQUmL109766
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=; b=WXrKk2POVdxXeoda
	byX20CG2V+zbJYQHwRUj08IdD/fGMy4w4VnWm8oh9DTpiqFUr68hl/jfuG7TxPOH
	FoHLwlgtTVB4WVXTXdmKN3X/jDVYeqz+Sg4KR02mBXMU8q2FLnsAOwO7c4e4yJ6p
	vtYLv6fNQrJcJk7Qq3DmOAB9vH6H3xySCg+b/NTqieVezDTwrZdMXo3Sc1eHDKJA
	VC4cotXbBGfYpaZZFJGvA5E+j1pSdf0ZH2A+nCedSJaG21U5ldLzGHK3hDE1Y8bE
	MRfGatC53L91hMIyXQoj4ByTr49OVjUknhl/m2lRkOTyUyafGJb9qknfZC67yCvZ
	AuAiJA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0e5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso727923a91.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512273; x=1798117073; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=bIjcEkNL6cDAw7moQp/3EsL9tcVn6xNyt8WGg5x/kRqPC1oLeovvJjrsLjQ+YC/YFL
         /u2qM9KdAtlZ6+iAZ7tgD4+JQBNCdJ+w5DnnQ7LZAIGEeSpmcQYI2RFRa4U0xcYZnOnB
         pFShJ4F9fLzghXvdl/ek0qFcYOYWifCvDExlcKITPM8QouXBRlVj+A5YLBGxLPRMriFp
         pl/sJyar5YjuIm/qGG5Di3EW4ooOL4xU3bLI+iq+fTXX6TaWLmv0nKsSQqEdQK8WT8L1
         I4Ivi2bix9YaCD+dbhU5dEFUVwfu86El3xSDxtfZ3n0mxfcoOsGAb5RM4oav82MF+qjy
         JZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512273; x=1798117073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FkyWTKtlIhKyaH/XJv2ivNCPlUkM3sQkaP1OjS3oX8=;
        b=F7i9NHQyar0E6DNA4VNGQavCB5IlyAeY3eOUBXWXjBcvuy4F3Y1136kMhn46M4dtMp
         VHGoYDLtICBsVfEa8atZ/w9t57I6n2me63X8I6BsxDD5XANanoW/YtdEa8H0pRjjA9Cy
         FCmBf78P4OnnCugASMGTWaZfP9DLH0IGB9KUv4aq3GOdCxSH1CeflYgeWvVCF6VEpmtM
         5RLcRUtrAtHWvTBUKmdL76tqYtEjlxKTtsL1efS8jfvYEdK4yvPyYB8tvWhYOPFlr3Ph
         FE4oMX1yLCtQjDQgWFzj0Zs9bV55yBH1hlNhhpYfHo2rWbhWhR6jCvXW7eSLKrrDDBsw
         ksfA==
X-Forwarded-Encrypted: i=1; AL+hErGH8YHbyKjwRI3W4fnoncvtIaMSwziAc8icXFHWsA/4V2gpTzf74mG0tmYJlO8DWyyBr3hu4LA4bw4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEm8CZlbVY6KC2ngAnfqV4Mpb/oxqXR8BCkUvUF1a+tRkggCeHG
	Az7fG5rh4fcb0nlXhdtD2bYbKLm1NAZsznVXSP1+eXC0Ve0476ct0vFTaluhN7Q4qP4nt9PxFRa
	mTRJ0XqHcy41IUIi6Mj3mvStXoRtzyHgnOeCgC0RoRaPoDYEKG+mTsSxFI1cy2NcXlbuM
X-Gm-Gg: AZFdTZf/C3Ird9pgk46/VspNp6n8kwToE0GNUdKwT2LvgkR1C1uEJgWnAdROvogR4b5
	rVGhral+IyoxBlw2LzFt3yMLJ4bZTMaBtYohGwniYRjgZ1Gt/yr8sgaua5dPABfYHK0OTyny/sE
	1CFFyM5+gmwxDtRZQo3JWCvE/w+J/Xy26OoXLrSQ6zTLjRgb59LDana5AYzU9/8U0cvTrcJQOgo
	O0itQa4UUpWaCBw/xCiA+T0UQoG0hWgI7BG01UIkPR0TWXQ6wKsMH/ghufVLCeH7XZEYWOQ5ike
	AvHZfjMUKvrU1WNAZ1vb5Eaxwe7KgiyzuZxuDJ3xhDv9ZKf3ENB+qHup4mcDHSOz/Np2HXKxCG+
	JvZUg+ae2P2bHV/sXuDyVXe54C6/lxKw7bI00w/zDqMfRHQIOcZ+M27WcFN2XuHG/xOwNQk5S/n
	ueXJjKAAoPklQ=
X-Received: by 2002:a17:90b:4410:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b97029e51amr1377891a91.46.1797512273185;
        Thu, 17 Dec 2026 04:57:53 -0800 (PST)
X-Received: by 2002:a17:90b:4410:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b97029e51amr1377869a91.46.1797512272665;
        Thu, 17 Dec 2026 04:57:52 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:52 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:08 +0530
Subject: [PATCH v9 05/10] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-5-d3562462dfc1@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=7144;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=VpXk7JlDFIjcy0LE2kLwcNYJtTpv9MJW4k3T4S/KQg4=;
 b=A4l19G0dpypXf2ZzWMc9qv6DXInflZ1dRW8fDxLcNN/mZcTK4R9yTetmhDKs0OUzOsT4aAE62
 pYHkPizmVoQCDSsFsxS0sG0w6kwnh69cR5wZVd4owMZV76f+u7PwkaP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: aGvYjDrGIcBAJE-J7ghuH_4eATIxAMfT
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23dc52 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: aGvYjDrGIcBAJE-J7ghuH_4eATIxAMfT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX07hfCZNFkGxL
 yUAAue7lNk4HJiERlSEj0mVR8MS+VI1YlpegnjC1REDxSXpdcxvj1EDwyKjV8HKgM7so9Y1mDec
 kd47fzg/woqIhwbuz0On22zsMYuKtPdayYIFGC1kt21s6qaG+lzxESyEXkoSiZVyfwMcTwD8QP5
 JVmcdvAequLVM1UojkZvuV2MT9xF8zGUIdfpTUK36G8eEuZ3N1dTXoxqcTHyx8BvHJVqA2axVQo
 zcDmngDNxUDvZmvQ1hjP+2p8HUeM4ANDpbxQ5/JHdCPYkHFgu8qh1VJOB02S/SRYjwfDC3f4fW+
 wS9tnnvxGXVL1q5wC/+eMJDSm6NPx22pxBoc+F8unWbxti9PwrFvLokWRKRaGPDC9oZWopEwKn0
 iAxyFrA+u9bOAt+00qGAWjBKSNibpM2XYkXjT8BX/X/l0WVb3EDSN92IBacxCGzH/tTnaItUKsS
 ei+oC6yJLIQOyeZRmYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX0y4kzdkFNQOg
 /peOqZFFPpBMfb4PT5ggdBbiyy7UBcXkicgw6HGUq0SCLmR0ZswTiB29WGhdhoxFgNEPgPPBHb8
 oVoF3kDU6uIJOnBHjWQGXXsLl/GOXFQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045755_822378_3A63AF3B 
X-CRM114-Status: GOOD (  13.77  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add dp_aux_cfg2 and dp_phy_cfg1 fields to qmp_phy_cfg to allow
hardware-specific DP PHY register values to be specified per-platform
rather than hardcoded in the configure functions.

Define named constants QSERDES_DP_PHY_AUX_CFG2_V456/V8 and
QSERDES_DP_PHY_CFG1_V456/V8 for better readability and maintainability.

Populate the new fields in all existing DP PHY cfg structures:
- V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
  sm8350, sm8475, sm8550, sm8650, sm8750, nord) use V456 constants
- Glymur (V8) uses V8 constants

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 916bf07e9aa8..56c5a7022bc0 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2503,6 +2503,14 @@ static const struct qmp_combo_lane_mapping dp_data_lanes[] = {
 
 struct qmp_combo;
 
+/* DP PHY AUX_CFG2 register values for different hardware versions */
+#define QSERDES_DP_PHY_AUX_CFG2_V456		0xa4
+#define QSERDES_DP_PHY_AUX_CFG2_V8		0x06
+
+/* DP PHY CFG_1 register values for different hardware versions */
+#define QSERDES_DP_PHY_CFG1_V456		0x0f
+#define QSERDES_DP_PHY_CFG1_V8			0x2f
+
 struct qmp_combo_offsets {
 	u16 com;
 	u16 txa;
@@ -2568,6 +2576,12 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* DP PHY AUX_CFG2 register value (hardware-specific) */
+	unsigned int dp_aux_cfg2;
+
+	/* DP PHY CFG_1 register value (hardware-specific) */
+	unsigned int dp_phy_cfg1;
+
 	/* Set if DP mode configuration should ignore TypeC orientation */
 	bool dp_mode_ignore_reverse;
 
@@ -2823,6 +2837,8 @@ static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -2959,6 +2975,8 @@ static const struct qmp_phy_cfg sc8180x_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3005,6 +3023,8 @@ static const struct qmp_phy_cfg sc8280xp_usb43dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3050,6 +3070,8 @@ static const struct qmp_phy_cfg x1e80100_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3159,6 +3181,8 @@ static const struct qmp_phy_cfg sm8250_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3207,6 +3231,8 @@ static const struct qmp_phy_cfg sm8350_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3254,6 +3280,8 @@ static const struct qmp_phy_cfg sm8475_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3299,6 +3327,8 @@ static const struct qmp_phy_cfg sm8550_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3344,6 +3374,8 @@ static const struct qmp_phy_cfg sm8650_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3389,6 +3421,8 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v8_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3434,7 +3468,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
-
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V8,
 	.dp_mode_ignore_reverse	= true,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
@@ -3481,6 +3516,8 @@ static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
