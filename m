Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7485606C868
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 07:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fLgBwKvc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=D7i4TnCk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NsYBQUtU;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fOzkuO1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yWhmKC9NXKhYnP4XABM5Q1CIiL/Aud0v8h4pLxtwKsg=; b=fLgBwKvc2aoYmnhKuOIZfwoK6Q
	W3MC/syKxMfgR+c+gcE+k1kcKwJLrcQ5vAslBzPAyzWplLQZ9oc3pIdrz2xw2+dfbDRrts+S3j9Oc
	rrIFcWo9tLflpds4HIbG42wum8GcMYHZSI6N3MuCgfpsb01vp7Qk415ZB6soDOfxh4WVCOn4dXg1J
	0ZOnFKP7wPjSKfDJa5wncsq8OYRDkmYMXLSNDUmW185sxSoh+gN9kHC1dcyw+2U6+oBhR+aEIPttP
	mtcNDYHbC9uutjtYy6lWt2+q+FVpller4XA19WEwsSYKMK8sHt40mWQNsjONnIQsn2ca2/4FcNPX0
	U07K/zZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDX-00000007OYl-2DtC;
	Mon, 21 Dec 2026 07:53:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDS-00000007OYE-3bk0
	for linux-phy@bombadil.infradead.org;
	Mon, 21 Dec 2026 07:53:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=D7i4TnCkk97elR4dri90lIkqVl
	4F6MdW7AQe6/TPcyfiE8KA2dgwt7PhCBpqPWvaTn/ex3ixQluTzGoHb0WVy1pkVEBUYlBDniZOiG3
	OyiULpT90QvBRxzahfT+SzmKkWnLG16PFqhYwO8allRak01/l7s+8kZJ3Nsu3+CnzbIgUnvAEu06G
	cFyZg0ka4ywIGrRfl+RNcnDtxo9HYgyGoVCHtppyAQ9lKdA2eLA0vR6FjoHHLXaoxpk08pS7Dggym
	9Aol3PleoBBRZOTJZ63I4tfYxdqtaLRvtguF/UKlp0MFOz1zthSOqulLKKAdomsvHkGF/hQyAlrHX
	HtmXStKA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDP-0000000AG5h-2x8D
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 07:53:53 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pD7x2742579
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=NsYBQUtU2K7lvDrx
	MDJi2Z93AdaQKF8kaWK+vFj2sZ6f2mZjOIgciaL88IbgS93wu1xg/e0TUOwh/TOc
	cdxjF10C8dAZ3MP8TlP+m6WpNOa5M7CXOeIQYG9ynNf1BwIPw89PTrFuAGg9TXK2
	m/mPzyrJKlKrTntARHNeZXbo/AR3eA9DsZ764/a6BQOEtFEpsxIsKGWAIexaJ3bR
	0vc0rzZeTssik8j2T4xNdEoXXnyFjtoYOhwOZ/OlQdqF+iRN3nAQ+rhj/7YHfVT/
	l7/pKeW53HP3kv4ffbVX6t02TtFPTxXcTp+Po/GvXj7hMXbMjXozPDF9kA56qO0F
	L+7hwA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188829-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so3510658a91.3
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 23:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839626; x=1798444426; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=fOzkuO1t0GT6HybnA0YZxtPaPvYgVaH+MAEplDp0egvWLi+bsipZZ1SrxyAitQMClD
         WNHgbBY2gx37oZ3+7tNQK06b5W97Xye2C3tgZcsKwfFFUFcnRgWps38NtKY2Pbwqicbf
         MVOWbISyHKkayH9txvNr1j0015rWG6+6akSnTq8ElC/vCdt1BUDWphqIDk9fJwEbl1+8
         WpgOrWUnluXpjYp64NikKfLx6NnE8Hw8E1Ddd2RPcJ5/yNz7hbcWp8Stq++J6DwDykS0
         7jer89Ex3B6w1/7SCZPxceLI1vITyNUQROZSp+QSb1EkZXBZuOaKAxt2yIi7+wBe3zr4
         j0MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839626; x=1798444426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=ocPGoG6DUn2eQ1pDFf+TOv+g1fAeB9eZcA+iFJvHsSGj+7Gdhfn6dNuoBJEOZsnWC6
         y1mmeVLF/iM2KytnwH5LgG6fzPQuctAmJh/U5RobOeRtW7Td4Gc3flMiUHKpqM4lu3pF
         eDW17AF2XWkq7LRM+9/5WbVz/0t0Um1P+xKsj9BIV6RfZj4LjPHLTX6KRr9sZ5AwGqv0
         f223kx12nhOrh2RtptifLNFqtpJE9t9bh3hPWLpsLfwY0OaQxYVOKdylZ9wBZTreyQql
         fGEpQgaFbTL/sZXUyES/naTzPNvMsSJ31sxBbcWw/RkJzZzuUKtHH281jl5OWaF3lIES
         OvHg==
X-Forwarded-Encrypted: i=1; AL+hErHpZqvMTX/HMUVg8P7ShrZWFasFsHYe4w47dPl2wb8TrRNy8roc95DTD5nqIdcuLRV/4+vvTRPFEy4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGwnQ4Gp9uoHmeV9enUTsv0XydqoaG9H7iCwl5ilRYmO0v+VIjE
	1dbBJ7tLSvzvnmOt6s9Vli70l5dQYDjNMm9/vtUJH+4bJrMrxmmVu7Cgyj7ujQgETyPvIO3DOhv
	AcSf9DWq8mFnYRj0evJEqFGhRnJZmqxQQLn4sPmBPlYuGlpx/BRGEVXLwycJNW5minBor
X-Gm-Gg: AZFdTZf8Qyox1vtrTMKTZ4gQlQWyyUEBjrS+fKJsEUpIyFUlRNkKC60E35zf5M2hyxh
	a7jWFqpqj0bd4XTbdDt77GBzDJ86KWImMH9v5oZDGVcIHdoNtgK+lhu8r1W7dzqiBxaBFY+7f9/
	9fSH+lLlE0hU6bPEkG/5TxvcO2jLDWZAymoCgFEIngVSBEyTackpKGujR7+UKcscrbtm6wRq1L0
	TKroGRay2iUzQWU5USeJYt6H2CwztjI+cjmUo5vL6wuONZ32cxi3Ff+KKVQeZyjXtYDfjE7Qcym
	yhh7lx3ky10rlj8pH7wuAxrTIJv6byanEQ4tdsGsFZuJRB/OAii7pfoDWaV3RHLDMbDu0CVAckA
	N6TtzmxzN1ghqS3MIF7ZAYYV13H6CutpGZ4vX/odM7Ummwz9t8WNnbUmu7jId3yFMjeJdCVITpg
	xQmF8I1FuGH27M0rux
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153391a91.66.1797839626202;
        Sun, 20 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a17:90a:c110:b0:3b9:bcc3:aa6a with SMTP id 98e67ed59e1d1-3b9bcc3ab48mr4153369a91.66.1797839625629;
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:14 +0800
Subject: [PATCH v2 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-1-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=6J4z2XdvGpWZuWB5MCgBbv2YLKHc4SuVDPHIwwHXJVWpeUIAjZESIUj4WS4M/HzjGQG/VG754
 udvL2gIrRwWCk3fO+Ksop6W3GToluuaxzFASZFkPHQyZpG5r32Czgmx
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: vpA38TR5lB8p1somFNIeeZqeB-09nr-H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX06PLczYUTb1A
 wR6sCsHZAJk1xLKbGCkyCxpEHGsy+YW1VbcA3LrWD/1fOtCB0zi9exBX/GuDwsNL95f4kFKFfKM
 kVwvA3z9mvq1pXPKA/u4tvp0gXlgcg0=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28db0a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: vpA38TR5lB8p1somFNIeeZqeB-09nr-H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX/a30zL43zToz
 LLqe3eZvDwy9XcnZBGz7Zsp7JeARm+/z4X5eBJsTADvyOUqhcsIGTV0LqMlT6BeTTUiuRBQfSRN
 67Kir7fb2FzDVkCBomJOZeYjVa9PHgN541xyY7QG1r/Hd7dBd4RXJCRBrcllirsR1dOjcuEYFZe
 sNtLxjDWbjpDj9Etw6kyRxWHrUld1oH/OD9wEypT4iO127rGBqvwRk5VgzCF1d+VwbieU2dnorm
 IZVEclDX0OSoGH1AQYsf0K01F8GxtB+lUbwLGEhGDQzkp04DOVlk2QrTtg6g9lMWKcsHPgKtBAZ
 +AAFhym6CyIfUiOkwdewc0bdzMk5PxSPbXsTEOlprbinNPVSgK+PsemAOTs68yCNiIQMl1ZjjST
 T4FkTaOHFKdCSgNmoMtLTKX6sObsI0FSwHvnUsU4tivVAEqBiHnTTbkrk6REdcqb1qIgYbvdMVt
 5MH+P2z1Lof3yaxEwiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_075352_222143_DB8C0925 
X-CRM114-Status: GOOD (  14.09  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
