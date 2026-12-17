Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E898D606A337
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Itc8a5ak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mu0VDTTL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=apTKrJU4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IhXYE3sI3VPKiFmAHbHL/CA0QkPnowudWtl9iPrJjqY=; b=Itc8a5akPx4awfHRwb9TGOReIb
	Amkx3CQREKmXcXzPAcYJvEOAEmRxk/HLoxfx2KzI66NYoHz4yHv9swOrct4HilRqwATuREE0n+U8O
	C7sVCaYKCJGOrCkBPijrjNnWLLI3DFI7cOySqThcH7TKspJWuB1V8paAxsWWRUdIyTi1dsEEYiCko
	/XZ+OS9V7mo0vU7z7yvLn0icpvOjEQaq+J726ZUteKW8ediNLaU0L4MLFfrtaEeMtgK8dX8BpxwJw
	CXG1vhPJZpmeHVCG0D8h7S5AvKSOdVrPoegHbZGJ7pyhVDwkMgCGYrCmayz5vYIR6QGlUFtUAXWaC
	zKWW+wTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3g-0000000Gok0-2oKf;
	Thu, 17 Dec 2026 12:58:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3d-0000000GoiK-3A1j
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:58:07 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaJ34090554
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=; b=Mu0VDTTLiFrcYPah
	ikg1LrZQsYcfDygPczGpmYNE9p+tOakqDOkqSMbfJy626ap234rEjpg2EIKdktYF
	2+khb4NpX4lqllC57RZhhaflCiESLPt1UYiH8xYA6b/Sc6tT2HV3XlK2z3vHFAbn
	7px/SPnT5+v15Agn1pjqzBWztRMIFw/Ffc3QE1XSu4R/mA31PCGARdDpQKNiypRm
	wJ2NZxPj6df9EaJZM0U7RNSXLJWIDhrw+pYgT0sdBQyfEfaEqawQCvAnMhYzhLIq
	0+KmNdoCpv8LzXnCEevz0hbQF/xKqlkfF833Y6VFths5wmdIli/bCzGLZKiVee4/
	F37apw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8p41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso762597a12.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512284; x=1798117084; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=apTKrJU4OhnIOOHyvzW/JpGotSpS7CPS+h0MyU+PBraxlpGxvt8F0rL+m5R6hqOUn9
         +5o2ZAE1BGzyxB1tvmhQaWqEFCLEvFmCbmrytybkPGkVecRLVjxVcOSr2PbjO5kTicQ4
         TZ8GGT3cUkD/puURxgDVlXoZ27QqimTMXJp5MMkpnCwR5XnVdzNM5Qfly7xyU5YbsN/H
         QOQw2AuzpUKH+GbNySBlDzBT1vS0t6dR6EjdGvF137tXWTgZa9p+Sc7bKj+AXqF8YTQi
         1eXMTWC6O23ywTQFYBSy9zBej0K+q2k3dkGWFxJfPBuZa7WVmUUoY6h/+LtE9AYXLClV
         5QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512284; x=1798117084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h+wxcUdHgpIPtbiMzeEzXB9dHHtRNqzVgG1nLSC5CQ=;
        b=H7x1ts/h2osI7kRXLeLwrqBZetCZh5/k7lhvWCXRyvXUzEInk69eI+sCnpZIibn+Nt
         atDxJzeu4il4dQiO+36r8vjNgaYKFtBdsYo68UWqgJzSxkQ8pea+2aRKIq+jbtiZiJvH
         bs3QKcM+tWS57495JaV3UudCNTCnTNDEA3l5erx5/z0LlQ9wY7ephyd88MYqJgg2glfA
         LVdWN9XypHUWFPvg4AC6Q8cIlX6OJ9tT2d6kJWfSpgQ1a9uZ/KzXw4ieGF0Jj2jtOE5Z
         CcofGz1wmyF4uMxcOs8m5X6sNJQoNBZ5KasGbZQjOxCSnNCd5OG1pGkXfE8P6Ec6d+a6
         VQTQ==
X-Forwarded-Encrypted: i=1; AL+hErHHalBlCldj4dt+KMaj0ROdJHbeKCaW5IsRV6GsfmoLFTbQfmX1N055F5ckxftFgtFDtD/BQ7aBEuE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFJNmwbY+n5BTJDuSq09nhWCenIJCfV7zgKmGXdQCgiqAls6xPa
	siQRgGHY7BHOSe0dV7oDFtdZVYbrw8yqwt2FPxJdJ4zXFeaXm2d4Zzm9hsHvfzN/CcQfNvNoicD
	uTxyMQBRiyqWWImHIzRDDm7Oe+hJe/8bx2aWPoVYNI+DkEyklZ+pPZCJm94uR741SWs2g
X-Gm-Gg: AZFdTZfFtKf+Efqv2J43+SN0UksWGsCojIwkLfO1N6CP72CyjJ8kxdiGwMXFUrKooVi
	c0O45wUovkr8+78fW9xNnkPspgnb7fe4wIpsAj1UlbUSTYM8uV/+0YYmw4aRmoZrOT0WufsB6JZ
	O2BUVq4ddXBJvQk8oAvsHY/L5WfQNAoS5hhNgXCyRLkSen6+u98eYkdi1W7x5kFHHZMVVmGch6D
	wnxfcOG0TGszvhpm8tF+8kvj7Ea61YFdbUWhhog9YtlXuZv1A0jIoDD6jHwgY/M6hbGnGis2p7J
	2Jog/U7CDydTRji1ge0Pa2u1oHNQbpipq93WoPTVuPo4MNBuzWKp6aEXKgmfHOD9Pu//Gq/pgvf
	KwPdNA4s4ZVjoD6wn495LuAvkW8D164wNDpa/wfIH8I0zMZhorB/XkJV7kS5JqmG7ghGPidDVGk
	bxbSbHGL+tFGU=
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666584637.35.1797512283572;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
X-Received: by 2002:a05:6a20:7f9a:b0:42a:7eb9:a1f1 with SMTP id adf61e73a8af0-42a7eb9a327mr666558637.35.1797512283044;
        Thu, 17 Dec 2026 04:58:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:10 +0530
Subject: [PATCH v9 07/10] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-7-d3562462dfc1@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5180;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=46C4WvjSAI5T3Wx5veaRFqesHu9bx7rXqyUPUTqY+3E=;
 b=ci1hIPSYrPv1Jnr+wm/qilXJGIh3PzberI/VZiCyn2ikygfB4u58XBUjaPRI4c+Pyh9dyWiG8
 Gc6BfR2BWj7Cxhy91PzTTzGqd6ds0beFLTgkIacuF/d24EyNXxW4jML
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23dc5c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=WQ39YxX6NF7xrdOXP0YA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: 0nR9ND2RFdQB4_beXSXLSkOZY4S1nYn4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX//GKSlSZUc/2
 ZANEwEQbVTevvKGqYV5grsiC//OlhrrTxaicffeAdw/ao9vEg0ffg5zWvEwRyNRCHzRtXj5dFvU
 IzyuoY9jwS41JR0xd0SQtFFO/2rKbKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX9jrQ/wieHCTW
 I0eCdcgdPZg8BcQoDyieInB74a1KlaNiKy7KggRkjSMRo3Oo4qo8gScCkmDeMnuZNNtFHp4zo9l
 y2b29ubRRkFYv1F1YLq6NzacyLZeYh3hhPlP5AruORhINM6GDEMWUhqbbznh/j1snKl3Qq3j3Ov
 udzSWCa97YUakgpq1ePhgqeYxQmX9vA5PndHnk+SEQgAgLjkCsqwAIJibLBJLQO5hEe2WlJ2KqZ
 OhHaDnoM5xF05x/fmcAXex07DVPzpw5zED5njpHBe/LkUeIyYPjyCvnY3wC3QrSnm13QJGKpBUv
 b8fFWIxQ+O1PbAXaADh6+XRlSa1X3cj0g1vgPYv6McfyyYAe4AV8oyW9APDQPBLZKort/ZkYaCd
 T4Z7bCmAJiH37fCcD4N9dEBUSlLN4G16jT/KS8QrmFPTzHMoVorUvJfxM0pACuCowHZw0sAjLlD
 5WzYOcoxq0rqsr3ZGVw==
X-Proofpoint-GUID: 0nR9ND2RFdQB4_beXSXLSkOZY4S1nYn4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045805_958997_C83E1895 
X-CRM114-Status: GOOD (  14.63  )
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
index 954272a59808..5604aba71144 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3828,6 +3828,62 @@ static void qmp_v4_dp_aux_init(struct qmp_combo *qmp)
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
@@ -3928,48 +3984,10 @@ static int qmp_v456_configure_dp_phy(struct qmp_combo *qmp)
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
@@ -3998,7 +4016,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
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
