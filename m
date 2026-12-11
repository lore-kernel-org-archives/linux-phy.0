Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC32606A325
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TTwak6eF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ofm81LcR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QuQszvcM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gcYc/zjqmi96pwl6pvDU5sIqLfvNMAnGw7v6ZBqPLLg=; b=TTwak6eFrZAAYC8xDNqvdtm9tP
	0AeYkNpzMGMrWqrTNP1emKwj4ergvvlR+YVdwozQNQahDORHnwu4bMgMz4DsP8dRk8iQtr2m6HgoF
	5RwIxdN3n+fGLlPzqczVexyN8genwnoTm5qkuYnlyYgPVAnFT4KiB/XGI7Jxm15IILDTUCWtmGAIh
	w9NTzgKEqZlPGDYThqnMZOIPefx+9j5tVvCcho2IHE7G1isPEm9gjrNuXYGwlgjRZpnLUFYeFluVG
	/P+xT9xSwyxoXIoRFVwrb1GYTkC6BiOUg01wzHNz8cFmPXoGZd1qBib7TcoNKSnC8FBaeZuk88YcP
	bDSl7kCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyH6-00000000Uys-1wwN;
	Fri, 11 Dec 2026 10:54:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyH5-00000000UyY-1gUG
	for linux-phy@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:54:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ofm81LcR/zBURzRiIdVzmq4Kox
	lACPVTrtNREGx7Yc+WSucJJUm7XeFaOxXpBvAj8OEEDPC9zF5T+zPvtHX25thAz+S0S3CjqvIl/Pr
	Nn7gWazxnEgd7RRd/Sas/CvJIaAezfz1XQ3WgzcCK3pmrRDcWF6MwPVyDLO0Bn2X2oJfinnkfUEsN
	N6f0fsvRzqNxoS7mZf7qZVO4shRAiUjpIw9lk4xhoBNZPxPBOcPWr7PmtN/L7hV/LIPsTlOLXdg97
	nHudvat4X0Tym7wD4HZbL7LGoqWCSsyHug4ORYzXRFaHTYd+qC/Y/T2g/WPBho5nE0XCaKW7pRYut
	bdosOh4A==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyH1-00000002YVK-2e3m
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:54:49 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pq8j904772
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ljV7gIyFh7go2JqT
	fOYsXWt2bsoLKO+n4cYYbA1Y/s4Nr86MbILAWXO3l3njaPrQnKHmfbiAB71VQ8eM
	dP2ul9Zn6KGVNKZN6NGLu4Bo1TRh+lko3EcOfZh1dNgs6Qmhwq5Dy0KM2jpm9Tpc
	4DoTwKwXnU1sKmKakQ+kYpE2LX8cKWAuOnbZkwP2aPJX9hpQSESDRJN23uBeJLRz
	hHC1vOU8iabDV9L2baddHtF5dI0G49g79oIKUvy6L+KGC+STu3k0UAofjMLH6DIa
	Lya/qOxnzDEjvIi8xJbqY/S2JD5qQ+pjm9nzZyz7NdsNeZrdopRqt0SE+1aRhdPi
	jXTHFA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa3kr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so803604a91.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986484; x=1797591284; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=QuQszvcMfVBfzpx2YCzoX0KYcDqndP4OjEsHcIcUOrdqJ0YgPIamXCehOwo4WXAPz5
         QeJVe0Rjnbajx9Ovrnptzt6U84nudywX5dH0bjeaB9XK/5P8/qD2eKvyimhy9NnXnFCr
         7VMXsN3tmGBbr29YP1JM5RwbI3JykU6RQ/YKvbbiQhsX8palh7rtGErPWX/E2k8fTWju
         PfoLSg2bcc3nHB3OVmlbDD6gAzLIrhieU1fY8yIBUel5aOINu7NhInn02iAG/2pa1hM6
         YAMLHKIwmfSnkUl0L5fz/JD45lB3m5x8y2QMMvuDU4a/WQMA5EiwfTOrD+0lbkz6y0Tt
         cgrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986484; x=1797591284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=sWl+A40ydnhpFPHJompx7Oht6NdJhHT5uNfrpyjTDJChTaBvqNPp6jrn/Zlqp+/nzo
         YMFmavZQDeux0dn0Me16kihxdt9wn+/CSSR7CRvksKS2qtX8ALU+tSjC7KQPNoU+wTrS
         viiKvS6nHXyGcNOaHUwON0Y0ZRjf2HcltERo/q1fBcQVHOJePXOoxWesPLnNumbx+A/g
         GMR1M+XCzz8EDelc+k9TjvK82HJMWW7AW5U3PH6M8HRigRmlDrWDvCPmP3AkTtaLBz3E
         vaYOLa5xI65QLak3yf5qJDDksHX/NFM8NZZqXjTpl1xtaux/hG9T/Lm3UFEl6HOCAjfs
         Hidw==
X-Forwarded-Encrypted: i=1; AL+hErHrmvxDw3OfbWHUZbFunjqaRySnoOTvjSMY2UDZKKLBJGcsRdWupRIGDWIr01FTSBXZ/6E4j6KezPo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEe/Y6c5TTmOHVhBodl4HpZSW3eBqpNX0vp20xGQHq19dcEHGeb
	3+KGQ37THAB/7fXIC44nr2aLOcG91ZreZM1EQYzkR2WrJlIs3Ve/a83JhKyxsEHYnLAy+SdTPrE
	+l6RXj6gHsj0+T6Nykk6kPUNQK9LC9LGCpN4l7TGJtan/meiicqt3bB0qRyclQ4V/zGWN
X-Gm-Gg: AZFdTZde5Tl8MyWvpq3GcYSuzutSCd0U04d2owE+v4Hxhio8RvXaS6CYDMKtvTNocWv
	NU3jwZyo8zUk313hUURq/SmHaR/DIrAXqSYmSg+TR/s3bW784hu+Rr0sAJCYK43+Igl1C8xNiOH
	yT1hb48jehFtW3Bu6VwgawYd15jkPvBdhAhM8YaT16KPs7z1MzS0GbZH4X6rkYRYw6lAyv7ajRm
	sB3V2oIaCHLMZPvYPrSjnwQkZAK8QjF8QsBAtYXf46wWVc3sZV+ks+isaHxN6mVxgyn04NAObx8
	8HNIM68lQaM1QESYne88+DU9Frm+5EGDfgDxEuUh+uQe3CrNqVQXzzIsHkdC0GmW3XFvUaTX/mO
	nN75ll9/kjhRIqcQEuJpczclt7+KBDUjBMrLni4vVolez5i/Bo+jwYHwIoMWI7J1PY4aRTGHjdE
	k=
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849064a91.18.1796986483955;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849028a91.18.1796986483493;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:49 +0530
Subject: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=j3qpfY8NvCPMnu+C9c5hUrzZ7lcEKbWprRYaImHlsPePTdwp9veSsBlndFPq1EyT4sp/XfPon
 sv92h5SFb7iBNDMixWAcxY+F0BHMOeAluIGMrUlmZ7WcrfgQmBuuhlC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8ARz8465M5VD
 H+EqgcUlSgRIuxyrfk9Yp/6AL6vv9LTjesk5lEJOBF2YuArFt1LKlHHTe/idxVjdbZsx8BWmtnU
 /8ZYzoYCTI59Um3doa3QciTEwmqJz8U=
X-Proofpoint-GUID: DbyF00Fz3piB95-X2fVeUfd4xdbYcscg
X-Proofpoint-ORIG-GUID: DbyF00Fz3piB95-X2fVeUfd4xdbYcscg
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd675 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX3pUj5A1vmCnQ
 uOYTs0ER5GezMb1zv8FTfk0Pcq4aiMTCY3UgVoqMCViSu3H5gK8WtDdCVEct7+vlK6Zdk/fmW+b
 v5yVydMUrd8N9tdARQcopXK9tY1+z9VQkN1dO/tSNB0TFA8qDAXkqz7ZzC2iLwkw4ey02eTAV/Z
 JBIdEFlNhGdGmpjE5Q/S2IVaStx7Klz/YdwGA2HhO/ZxZTLuAPTOWqZ85vj4mKMErg7trbOedOA
 w3zB6IEPi8zYxoHX+gtKhucT3IS0MWUjCLkjI9TlUL/0b6EjpQOGjcGFlPN2VpU7BPBbuAc+bIR
 Jj/pWNe3yLAC24D2dJ/vV9K8VRf6p7ouUrzmdb3FWq+DIHA2S4PAUSTvXkc53ZfcW0GQIihtHaC
 JqbbKwmsUDUdXEAqI0ipNBN1AsnTHcZmHBZPEjqljVR9X0TDytQlfX0KLWlhYrE8yhpCuM4izTp
 ZK5oR0Zg0wY497VcAGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_105448_343661_42C60BD4 
X-CRM114-Status: GOOD (  13.40  )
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
