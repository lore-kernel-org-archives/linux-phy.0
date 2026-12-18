Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11311606A337
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XufOocDK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSDjFU2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCC5BOWjpHDaoBQ4AUkuqCHrC/esO1lghDZY8hQ1YKM=; b=XufOocDKMCMl9HRm7MfvP5P3Ao
	T+prIj8YsxEBPbAVkLAqXzxsJpm4m7hbtt2bIe0HkmoqgWi8qNLMQu6dxkoJzDoj/njKyUl/Pjvxl
	PF8tjX7//bPAPV8VzAHzTJo14wFDQYU9dJIBwysYUAzxmIJ7SueUTZcFABd1/4d0HUQqQGEvX2xVH
	H4Awm4Lid0Pk8x+tO7kfQPtX/wB2EmTM7e3smGHsKTcmLR69mgzHE8QNX/dPHG/pO6mMCfnlkGAUL
	/gB7SgyyDfGfGKjOUEj+AzCJmHlcJaHHNfMIHTBQ4MyI+WSatkCsGjoWq2vZiGhyOOu4alahH2hfU
	1hGQJ12A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXBx-00000002QaQ-3MY9;
	Fri, 18 Dec 2026 12:36:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXBp-00000002QZI-0WZC
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:36:08 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftbb2075176
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=TWuEoF13/MoqouCu
	+wr+GUWsUVf4yBGkmjvlEJu3A2EsZUNURWgfzqOniv5mOncsaQPm0vdVK74MIAbG
	HeSsADDD0V+oTCcsigrn/3ELEPj60oAT5aSLm5TBFMes1YbV3jP8G/3OYVIyzvzp
	Aedf8xD/b9ndZAfBHSxeLkNyuA20jlBFq566X5jIGZ6q4OKgbG9/36lly9f4bz/4
	xjaZnPKf3K9kkrt7GnIOhqtM1w5ARrhjG+WSJXTah41+D0Cq0Co6BzvZLlaejJ8C
	87dm91Jc5MbuFrtR3fY8W5SkEdSQLvZYh7xhob0XN9aVkBzXCIIYsLxmLJCrthsk
	a402ow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abs6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1841461a91.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597360; x=1798202160; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=cSDjFU2zXD+492cxf/p2ts85aCIf5riUgNrX68yW9EcWQ++VF3qRkBHZks+nGFJktC
         Eq4QPBgAVcMJ8ZRxyT/57ydvxvPoKtK7Dd6eMNTAvIqAQddGofAqLNzEao2ZfcX1UH9G
         yxi6A865pZDR2CpIwfSoQLkh4tGWa0LTft26/j5bzBXRzgxOVj5l5l91r03WAus80fQ3
         wPHUUdU14eyGZcfa2qc9I1KV+08SqtkeUK54kGcjNdCqpts6SYy41xfU8kdLXRRvmqS1
         FRwPMwVBBbVxXyyeoFmU7P6vocVNdeviOqBEUCJ4c5ygV2588dm45nfXrTxcF5fnLgLn
         eDsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597360; x=1798202160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=ZHXVon8NwwgpeSgUcoSyYMMkqM2KYE91RknVhuXyOlmsdtLHqw53d9elCITqAf6P4I
         wdZo9vGuPaXmNz8XQa0mZ7fEzWJ4ZJbtC5qvrBUBs5yjLqMa1svVEPGFWcJJXyF/Y5KE
         JvDm4RftRs40fwwytl+gYdm6NDoLChdmtC+vnTV7+jqmgqSx4bhiOszWhGO+jUVd45Yg
         Oz7A1FMzZDRG8fgcQTGxzBO8TkMgo1ggHJY7KmKEXH1Y5CIP+lJkI5qQKZnmNxen4IlS
         PdhH3k8ZUl9HSWPzkVZp6tqczDPo6ybW0usBuB0NqfR9ZO3JgL8WgNizNCYqoQY5wHY+
         yvwQ==
X-Forwarded-Encrypted: i=1; AL+hErGuBFc9m1UozFrbEqZPyqBsu7ZGAg8F/klmVwUTRgDCqFpqWvsjS6yE4b/LoVEDnJAQL7EUGCKfse8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNCMI2ZwO63Yg417wPSnx8h+3fNnyU4U6Vsdjv4Os/yBWzyzvD
	E485B9+iErmSAnzWOoOV5Ap8LL9E1MHBHkZwwPI5Zf2+RVnhEH3FVvYIZB3liVIXpUArzAC7fy0
	jP1djoAPE1libYV31r/Vj6tVk0UjTbr7rfcDZmFlh/2wEoGhYNKcmQ+pYQgbv9MF5UBCK
X-Gm-Gg: AZFdTZdKzOpr9e3FWQwQWJGqDEuXz/EvUniJyFozS4WuuHvjtwlKwLdZQFd8HDoUX7G
	mrL+pFOQzxC5jhxDaaBNKXa/bzxnKXd0cSl3hrACeKQgcHXLHVcqILEz+ohVtJIn8xsip0PtAJI
	khT2+GjaGY9GOvfY2jT9MR7q1dI3f3dP1pqDAjZH/TfJIodb6Vfj9ZqsKtRyeq/O3Q6CzkZaTFk
	c6L8o7dh8oaw4LBO9N9wLHgz1Rb+RbTxh+vDBlKaUPR3zLggNN4dpZmBY+711o2Xk5LWF1edDGW
	eJFgE4NryLpSY1dZOMOPyBJ6IqsZy3LXckHk2qhuPSVMIZgzx3IbSh6CVil+3DOK9VsNYqUjDH9
	s7sv+mNfX1wjL80VqcM06/0c6Thpg60MPnVkT6yVTSZfqWo6/2ZzjNsOWA1NFEInewDz1rFSkW4
	ou4TkiS9k53ng=
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627886a91.56.1797597359886;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627857a91.56.1797597359394;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:35:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:36 +0530
Subject: [PATCH v6 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v6-1-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=FipNF8DV278DQC4VC3rg/RWiuRHoSFTNzMjMXwS/K2Y1I6Wil5o0tWlNGePSd3EZA7iXJ12WW
 1MhhBKrzrQ+C/DofO0d4MFqy+NJ1Mn+3jrds2Gd2ldhLGI5g4YrZUIX
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8GIZ5bwFu85G
 lkJZbDGRCsjOcEr/cLdXRPLKM7Tzu58DIQEAO8fWs/f4FzS0LwqLdVg/0cLelCLmbq4EBST3cCz
 ks+L0Z9rNKAcsoBQ2I1N90AOm/TqhYWI/4ubzCXAsIPsrh3lAE+avUfqAMMN2SOCb/LUAuF9moX
 oaNPhh1/RAnjJY7r45+7qAbWQQC7RokWHi6rAcdvwi3oHo5cmXvVPpcgqw+YHHV7OSK/PjGD0II
 7Hc9mU40h9gDIau6WOrVJuWDdwhU7MaoLdoBxhVvpf4TFt8ke3Hw1A91eBrzJbCkfukySsZu4v6
 oD5xZld5GlDg93Zz364ScbAcwEfBOSND4VUQn7eGumlJ5xwQHsQCIcMs4PWgJmgQaSQvBxnRh0s
 Wjd7ImBXXFibvtrcRggIB7CqCDoHwsjGLjwJfSQAgMYnh015rmpmCm7cIGYW0GCkTdXmcqFlxsN
 rLW/IqnWKlRAsscJIrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXyElq6Aso4wEj
 GURI/vosVsOqyVtX68uQQRlZR65MZIBgtEveShU2Z/0iNWEOHjwL0VVZbgSpjOfNhAwWQcwPDBO
 FpvdMwUrdc6nW4VgZWgAk/GC/4eR7TE=
X-Proofpoint-ORIG-GUID: kKoyV8zfgC-IwfJWd25kKAsBGGTWo59s
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528b0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: kKoyV8zfgC-IwfJWd25kKAsBGGTWo59s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043607_748925_F9978699 
X-CRM114-Status: GOOD (  10.56  )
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
