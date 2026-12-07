Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0FC606A321
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W/pPTrTL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHk/GtUd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9r/QCKgIftoKAtzyjPeX9fLHPlEPw6zdjy70Esj7PR8=; b=W/pPTrTLqwEyvh5QvttL9UsgS9
	unE9TlMgQ4zDg60zjSvLICifb6sl9Qi4Q1OAVV51XD7LjmLHZCmaB6uuj6CDEKr1ycmQ/WjQPEWF7
	Ryw6CA7tPEUavXEfsPbaPviFNZbGtwku1JjWPJJJm3q2mdGvoITMh7xzjvfTLpTCbQyUoKNOEzdXJ
	qianna5lzoQYh2uTQ8VHxhRDqPkS1uc/UZFbWQembenOTec+xJjhqussrU77gAokHhRx5JmtxEFw/
	GR4vkXNzbFpqBv2kat3ykcRfJpaJNVvY+X2FqdNg/YIG1SJWxtzBvUfB4dfqnCtgrF1a2WScVqBmf
	gszTJjzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqg-00000004dUm-2weA;
	Mon, 07 Dec 2026 05:01:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqK-00000004dOu-2xQG
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:57 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746U5g3297356
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=; b=AF3rC3HkUt5oNnkK
	WsQvOR0nTZKnaAB3ahVey/vnrBdoK1co9IMBD0Hp0k3fbJ0eRKc6fHuvUF9b0Pzx
	0Dh+yTVwCutZGnLotCn0RD5z0d47uvkioMog5e63a6cN7au0bdObwIrB6moyvHEW
	MMPQ6fSKBBlAwrDu0oeMhUIWe71WOp73F/YcTGuqAZrkzKE+VsoGphqGS2viMwVq
	bknpuwyPX/LipSY6tahOoV8zWTdw/r2THUBLnV0TSIz1H9p3RhBwrIJcyjbu9Pw4
	V/DzYZ4i9u2a++XgaairPUVQOBdopuuVE+gQdCFRzvxHccxBepXRGdhUszpqaF2E
	GCI/+A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwmy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:51 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso28056745ad.3
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619650; x=1797224450; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=aHk/GtUdUPq1vRXgBn7t+g6EbV7ftgzleWjwE8U1pxpqavQdVw8AIqDU6LS6dZCcC+
         Jrsq0InxupteOIHfDT9Oc9/1Biok5Rl86J1+58RJvjdQwIEV/tFtMblC5ALKrkKXPcX8
         Qn/diRg3QXMolp+eLNoKWhlzfy9zXCnmBxkzjLkeGgznAu9cg2JsYta2KeGD/LWFelBE
         XM3vuJraNFhqsufkfxwPsyOxlGhdRcw78deVA8ea6U6cBFvwfmLsAR/dDxaG8+G3vMrw
         GlGZWIcTjPVcxFSeuVJmbAHbA2msoJj5Un1CoTBIEl2D52EgqPQVSTPEZqCrZxt1cfrY
         zqlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619650; x=1797224450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=BMVw6LfiZfECoA8WgX2sKgnzpXi5vQ5Szxz1zbwiemYVufKhcy9SM1fkBXqztI0dlw
         tdwd1o2bk8Uj6pv9+LZD+ecMzftWSlgYkksKVsRUoGd5jMFoMP7ed6+ONJ68JyKGfGJU
         1hC4k8sWjJD47dinwIvGWhEq1RJTHcLJIipGQ6nKdysvyFbXYzRmVjPivKS1j/O0IOQL
         iT8Qx4kvbVOort/+gOu6aNLiCscf+rIf9sZPm6vLFdA6sXUmvhSCeqiVt6E8HtdeXOVh
         W5hJJ1LxrwjjU6G4+wYOVzLf9/WKBxp54NVtfWshs9BPGFYsy2oEVW6zQIeELllz1IEy
         ikYw==
X-Forwarded-Encrypted: i=1; AL+hErHKDvYbc4ldjRYWBuTptRYz36YfTFa9nqS641SKJMktFXWJct9Xt6nQmXgLFyq+9wAkwXygxYA/1GQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGYRSmgBiy4pSOlvaOmOjbhLEpqWz63WbT1qtvCZP85w7x/JYiC
	dcrtVyucEcfm1guNvfGMj1DjQVTnEL83Akxqp3SzGLTZ3DrRrF6zq9hzVV8fFOpusOcn6Z0/T7s
	VbVUfiySMKEvNv7KErQKHupLLOhgb9fbSOFko+cRCEpk0G7LTGhXK/g5SNU0Hj+4G1NyDFIHG0G
	j/
X-Gm-Gg: AZFdTZfoDtSS9SxeL0Fy5a0D1hkhiXl7xtNl9XIEMLYcEAmvZN59FoVZoIYS9konqpU
	3rD0oHrug7VgXIklpFhEVDw+twR+jNjG9gZqx4JglLUeg3SNv+I0OcrGYfqhdmH9peV/UOeVVG5
	O8A8oNJRVQMQoKmkAEuyMfCgmwyvPAk2yAg751KFAMHADZ5sar7zZKJyGaFd5/4zXw5eBs8KLkK
	aBIhDqQLRMTZHa6SmoqJRzDgFvV7wRWQci5HZdNrYbgiJJuorSBRy8CiBLorSWr1tYEUqAkifgJ
	4POGAcm6fv5XWsFqwNAa2JMOTK0OahN5sMv+menQ2+Y9m5T5vLWlVTTUpMcE3AGATpalrScJxjw
	JzUhQIRgGL5EjI/E0HCacPWyV2spXbQ7HkkZMua7EX+x3NvyNn1rnl0EtwJ/+yfpf5JXJpuFjdd
	ZDwJjaoKyPhM3svmZj0sQHU4wRzJOM
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423915ad.39.1796619650048;
        Sun, 06 Dec 2026 21:00:50 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423505ad.39.1796619649576;
        Sun, 06 Dec 2026 21:00:49 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c6bsm42338595ad.70.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:19 +0100
Subject: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza
 HDMI PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=y79C4ypTBWYTAsotqihzWCPNqp3qFGuIsghQpGzfbiY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1qDXs747TW/OWY99dMQAMuSg9hbYMEa0fIa
 u25PyHjdiSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9agAKCRDBN2bmhouD
 12vMD/9Tbcp5JSGoZlUvyANR8vmjqXVY8T8toob2A/boHL6+GYBj5XCtZ0BX8izNS2CG9QCczBJ
 lfI41trqNo8Yg/RUhBp3UpXAnuo0iDt2CZvg7W26LWWDYEdzuGUqBYmnEcDXYKYjCEnvlrFQnmW
 UK3fZ5eIXXirZcPJeJUmB41EeT2g3VsCgQ6S3h/gPRAAXHhewDJ2BqTbPiGJgSyJ3sWS8PwuhKQ
 1Txx24yRf5dKxjG/wl6mhPzmDJfWVu76Gw/+A5E2/5IY2gdmajsrUWRnTZYcTonrUUzC8MEPH6V
 AWCXfr79mVBCTbs6uKcb4vGJKagYUccZ4GsOO2sDoN+y9lGw0jrpV2hiytmBsNL1SLTY5ZU1BQ9
 PH1ER3QAwfBP8n1qsEaRjVvJG8/DWvxcnb6aW1XN3C5MOeLp+SYy7sntOkp/vfLYi+ytYlOyh4M
 KjzPJwHTWQwgeHNN/iA5iYx6Nl547+WD5sNYztvZmUMEpZVujNE1NyY9CLDN8TQ/a9YHmSHID5D
 Yrhu4i+WYhKUSGvxOcVHvhFerqwnJB2ebSombCQivxjqixtCe+UdETTEnNz0Pm2zZRKT7poHaTG
 F0ZTa8uv8o4rIYTxPd37jieDIwJeHMeFfoY7ZYmxN36JiirAe68A7ybCWESMHJILfIponSwq9iI
 qdie7abQi50Ymmw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 76POkxvMzrX5nKfgKUizPVn4BzBzNRUN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX/P8jB7iSV7XL
 6Q8z3v+TEQT78b+RFe2ICuWgemiPdfC1au6uvJrKeEbua5dME5wXnzfrBinbaF8sCW/NZHmnELI
 5MHhmCF4CKp4JCQyEqUn2JFhiAvpilA=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b163d83 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=m4uPUOG36isBoBWOdqQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4FhstUuA9xlr
 9vCjGx7ouF1/Z+mbdztSltvSM/N6XixkEulzBmuNn/ojH1h2colrgq3W7DiT9hEqlm6q+dW+s8m
 I3UsQJSf/ay1GEmawKYYtA9M4xDczemuyMr1lwUp+KSgokdsmHfoCg5PQ/sf0ThlPTymN3skGU1
 PSwIt2WJTGZHopwkcctzxT27hgsBgiI0c2Pgm5PpN0qAhUwCMCdnBpQFLMm9DVo39RQxuJxQXjH
 dJp1/GQ98sBkP7z20WrOq6FbbeqlJ/f2Mjfsp7mORgdo0MXXFiEhCFI+BKX2LrqaaS+i3bN1XJG
 rJNvB/rQDJOxLY0tMjMpFS6y6+YxY6ZmQlTQS11jSuR9vYi7oVUss8LV81hSnPoTwRZouIOtLF1
 J/IM7cPHtj7I7+m6j6Or5MTN1FXQ6nlZhXiTUgpZ/Ag4uy7cJJ1OfzWXjmWWkKNeKKQb3xQMnv9
 rpqv8i/NVeuPg1PrVkg==
X-Proofpoint-ORIG-GUID: 76POkxvMzrX5nKfgKUizPVn4BzBzNRUN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210055_487457_5D60FA32 
X-CRM114-Status: GOOD (  12.48  )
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

Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
variants with HDMI support, thus no compatibility is expressed.  There
is no documentation, except register list and register programming
sequence, and downstream sources do not point to any supplies.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..1d6dc5b2609d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+
+$id: http://devicetree.org/schemas/phy/qcom,eliza-hdmi-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza SoC HDMI phy (Synopsys)
+
+maintainers:
+  - Rob Clark <robdclark@gmail.com>
+  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
+
+properties:
+  compatible:
+    enum:
+      - qcom,eliza-hdmi-phy
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 0
+
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  power-domains:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+  - '#phy-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-dispcc.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    phy@aea1000 {
+        compatible = "qcom,eliza-hdmi-phy";
+        reg = <0x0aea1000 0x1000>;
+
+        #clock-cells = <0>;
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
