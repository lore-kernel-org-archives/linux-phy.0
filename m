Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C48606A339
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hEzH+Ypp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibNep2SK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gcYc/zjqmi96pwl6pvDU5sIqLfvNMAnGw7v6ZBqPLLg=; b=hEzH+Ypp7UrYDs6E28ZiCvggt2
	Q8rhPNQNrD4n6UNxmmcoEXFdxJfMZ6JbHf9SGkUpfE4yq0o1NY3g1ACXJohVnCIuQ9kD9eYwWofK6
	Cb767EI3Snc11yBOCtiEBIf8ZcppBs8aWm/pwmqxjIXnPs9/jSjF9jAxCZeQSPJMoRI8eNzkPOrI8
	I67CNhaHE3ACty27KY7oG8yu6o5IOxznYfoPxUSljKNDsQWqAY1bxADbtT9w37IA5CK635WBXZAlS
	t71jGMA6sxduTojwMASRo4BZ+tFzt6EOsYTBMMLyzdAmaGGXoFQMvx2tf5l982WASagu7fRVDL+7C
	xxJiTuQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXiH-00000002XOJ-0OmB;
	Fri, 18 Dec 2026 13:09:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXiE-00000002XLn-1iRy
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:32 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFTu303318
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ZN+h1BxzZe1NjcCE
	1lvPKyJlym7MDBaoNlNRjfXgvL3HF/kJEvMe7iUDa72DAI1oacXHAExavzACXnsc
	U3e7QDNtAYazh2D8vh18JNl8ZpvsiXx1NuYjWJMHfZOJjsKR/B4aao6BgCqKkaBZ
	24tT2Bfc4xrDGvstJQGslGtEs7NdcRIneexAQnSRtkXMCbeHS7OaEonTW9mARESQ
	EZUa2R9u2LCI3OK367mdXGXvFpfgd5WgxE+UNo/3x9XXLu7Irgc0N4+Ggd9tuFEy
	WHNbqrLG1oSjLkSR6qZ56nCofSYrvs6H8bPP8uFvh/pYLgeKqvy61pwVK09u63C1
	z+xWNQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e04ag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:29 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e263eb939aso2735017b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599369; x=1798204169; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=ibNep2SKtqyjg8gN/r8DXarCPLoPijpFDkSONL1nGR9na75VjJ1ykpBoCoCCB2+Dai
         nBBgzo7c6DMkwEz1bNTqzYHT0ANNixL1AE3RDlTGhSzzAUZzebrxAHNBHFLbZnq9d5Re
         m3Crs3giZwtc06OSKooWMP9sck2Gde+1Gp+sR2BzkjWBi0j8JWgQVOdyBmDYirCup623
         DOFNZPsuAlHrrMMVZPr/vhPaW8bVHFJiQ7QXGYmzgfkex9+dI4ucOUXRn0tdZPMyvmU5
         0Vg55II5Kr6X050GNlfGk49JhL6S4RZ7NSSCJyUl/beRuC5OSKQuJbCjkcvIrZwDf/S+
         /J3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599369; x=1798204169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=xCA3UD8YbL4y3b4oSjO7zR6cPS+xg9GanfAzYoYH/15jbv2aEhm/HLBLyjn1yME3WN
         s6v2h/odOs2i+KUEysP6V8kugpO5JB/jLIrIkAh4PqCD36WbArF567KovjMFQ4l9E9xj
         XWPq7cOITt29EGj+JfkidztyW4BVjtvMAzUowOUwqtFLm8TI/OVpyIhqoUubvpGxjgKL
         MmXCGVwI0VfMe54HVuW+o73Uajr/TtpJL1yRERM/pQoJrcXbi89S/+mx6X8f5yyk4qvc
         +wx4GJrGOphA23+rmarlwzyRDdI4hKMl7zuBRErrbK9Gwq8iyH61vawByjQz6pbLLzP9
         BgZQ==
X-Forwarded-Encrypted: i=1; AL+hErG4UgrlNC4/GLPYy/mPYPLx6v/MQwV8x6QZ/BCSZTWNAOEX5Dxfe4C/2v5YA+sNEVjWIBO/49zZvno=@lists.infradead.org
X-Gm-Message-State: AB4q+uFITL0nxlcbKC4LYdjK5APF2AtDkzXka4gQq103xMSWXX/+jaLI
	vqBNGbW9j2AD05+Wxl66YFLAcalQJqPcufb6hYOsmGqZiYUiwtNvc4KQytxXC1A32RkbAF4QUDK
	ly8lhoQv9lFeS8V4A/ySMtt/f+XYPSGOJfBPSP7Mh32wYZXk7Lc2NeB0FCqWqhvNvWVBS
X-Gm-Gg: AZFdTZcWT+ppDqmIhSBF+1uxyzFjsku/D0jIlJ0BGs8AZ6hUHQEQ2CgJ2ak2X3n1F/c
	j/ezHPlBjEKtaLfDo2uW+0261wwQLrZad6dDhVEyT5HVF+TVzO7FeL9z6xF4upik0qmtEpHn0s9
	OoSp23222Q3ulZWvRXnTIvAhkbqS6aFtiedVrhPQYPHXtesDPVyE1VuLxN4cIg/pJlIK3DONVcQ
	b1WsYt+RE1V6CaDPT4zvh4YhDyEF3aJSeY6MuHwFxHWARyNUQ6oDroVg8ND2/mrc4Lohie9fDF4
	URpWT7z8el4QRDF6cK+UcrtbesSI8mAkuVXYCdtsY2S65Bx4rD4PcnsOkKXsmDlrNj4ALYXlkry
	I+Plaok4V3WyXKHRa2uH6D94FDQC+Dav4B9TbTljipj1/RPv9XRGeph/nSatkLImf75kU78kYbt
	QXkx+kbFUWRaM=
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723669b3a.46.1797599369105;
        Fri, 18 Dec 2026 05:09:29 -0800 (PST)
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723612b3a.46.1797599368554;
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:36 +0530
Subject: [PATCH v7 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-5-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=TMnHsnD8jj1c3PLJcy4dStUezM4Ffna2mpln5CP6EtpLa3IrdMxC7mkRJWHRode2tonYdGJbx
 m6fvBYBhpBQCI8Hl7SBUTGndB6BkBolHHVRO+pAHHmt/PUdNep0Qwcf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253089 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: J-dm9auh6TVXy7ecYOIlT2jIDpuYQYWr
X-Proofpoint-ORIG-GUID: J-dm9auh6TVXy7ecYOIlT2jIDpuYQYWr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX4CXVlX3yVdBd
 1Wl7q7EmTIIqKgDGvoIIJMm65hUI8VB3LMQQqDhGFqCjEd6GnldkWVdVfHO6PeVGZzCNgCuiFhz
 /k9v6bkXF1LCey8ntXozFdOJgI9xMQ9pNEe9kJl7IRjphs1bnlnfEs+jhc8De/bqDr7VLqGrP5b
 WwjWskMA9nWy5wXIuFFDAk9v+zQTrIfG9jB42xWF1QDJroqGesrJ8wXgtBlsy877n4AKW+yUQGI
 JBKhukDr7wgGlH0CI+aeu1kbzR+6IGMMmVNPoUvUI5nZKOGCU2IAWf9zKlgbgQ3Q1lDf9o96XOv
 DhJwf3h+Sg4A/iH3FXcnX+HQ9DSQHp8d9PLHRCEN5M9LVQKVR2iiT3CY7+VEtfLlkJzG8zBDfnP
 IMIvw76irSv6t+vVUlMz2OkZuBz8ML6cWQpnz7R/jq5adGv8Y+askXCVSy7dNaGsQOybfL7sTL1
 5zVcwYCEBv4gjj8/U8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/Gv4aurwOnSj
 TOfrLT0KRZODKMpc/R300ijpeR8SQUyOQVg//IN+waDxBjbDVlVi6uXqKxJmiJUlHcaBbSJQfPU
 U3naaHq0DKbfSLNlucRUbFWt8Bfczkc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050930_484235_E0003269 
X-CRM114-Status: GOOD (  11.60  )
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

Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
MDSS revisions used by Nord.

This adds:
- INTF_9 and INTF_10 to enum dpu_intf
- matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
- interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx

The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
which matches how MDP_INTFn_INTR(intf) derives the index.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
