Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420C9606A336
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OrlI7Cci;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdKwiw6R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HzMdOJu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SO8v+V1VMWyOIOaFofKujWc+xCPMR07Diz3Lng1zte0=; b=OrlI7Cci+Mxo4nPKM5YFMrv//i
	TOGpNLtyUpmsDLNBtB6xOdBaFihvDLCux14TzG2IqwDlYvpLFMUtRrR7JT94w2vdDhNBFA6cBM2cO
	uQpVZ1AaGXFo5ZyYNxN7/AAWL8etITGuYJZnKMWqsBMnVhKwgBvqDSXKg3tEASQb6EfU20ZhF12QN
	QYlAmZQPsO5vq4LLRaaEzfnkWy3B948VoI3wFpoc4lE5g/l2KEmRbK+XLBbz2mdGFlyvHJ/fkLlwW
	lP5UQbdEchw4TL/r7SkzNPw3bhoX5LEDGmr0V03/DIV9A6fAFJy6viXsk9eRB8bUMRg+S4qEqib43
	GaPj9jUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzj-00000008FRZ-493z;
	Mon, 21 Dec 2026 14:04:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdze-00000008FOJ-3Qa1
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:04:04 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUwD63246849
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=; b=QdKwiw6RXr4A42Js
	xdaFzU94jj7qWzzvv1qr3Qhdmlr8eoJSO0BcDb/oKeSi5XFO4kQSE9IhMlzTttzZ
	vSqJrigiaUeC69s1xPsGbDNLUYQ2Y5Wx3VLPa9vGVq+xLds13Novz53/x2kDcNTm
	PHKYQN/jTpCWjvENNuz0g0l1MstcngTM2Aj9rQnCJu4+ZiqqHw8ZSCB9n4Bkf+KO
	MVamN0TXqYMCRNDA+rDCEpWSTeyZrm3e08oNDE8nphJB8ef7koPkHXTuLSbv2J/T
	37YHsMyNM6LHvabD+YEI0X6xpPTCne/hCV1i9WrHkp7cR7sl16b8x+EIi5beElMl
	d0wQ3Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:02 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd935e6ed4so1631282137.2
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861841; x=1798466641; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
        b=HzMdOJu/7B+Rbj3NocXy4jzbR8cUSQvAxC9b/vhbeVipZLzULWeu0jDPaM0RWPSzjL
         sNSC0aJQoeTr5kFgQfXFEYOd4hmyCmhrtTOPGZFuNly6FcK6srRL9B7wc8NRldlF3WaG
         1XeU2kx1A32oiuy2rnoyzl4ziSQV0D/sDTGdImokKiHfZgOkMy+glpMb1STPXhkVzWl/
         R1/SEC8COid/MaP75LOI1e0im2VHBs2dmMMxlm5/WTNPaXCb2c3Ozhv/6LAKLqE76bPZ
         x0nnXUKMMSP1DYPMrLt32lr/MwzPF6Z7hs5pAxdeixz/HAYZxfi25xZgXf27MtFNSKnM
         WDjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861841; x=1798466641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
        b=IxNz3gjS2BV8w14lAOLtXL2Umib9a+i9nAGI55Kxbn/YQngE/B65WO1rjMpDh8q/Od
         07xa9R6U1phzkVpz0A3qLQbmtiE7w9QsuyCL5udNotJ3l+DKtRNJZp8B8mVsQ4Rt+4Do
         N5FoqOjRnbTFl7oYMJhJQ378rZOBH+NBdamgfPyDLi6nO/KMCktYO7djirmwMfwLvqEC
         3MfQjV6NwtBse3LxUWtkEDwMPc6C+kXWh6nPt6cPUntsdFLpHz0prktm5Ju8pkdcG1Jv
         dRT4BsG4nFXMQzbbNEd5nAceut1dx4+M/3EfIBpQShk+F8Zp7JhadxNT96ffW0khhzzW
         vzPw==
X-Forwarded-Encrypted: i=1; AL+hErFJMdQGlMVxAnpFB9dG+0E0/BH9KuNQrmgxwc+vHJcArI0NwpbfjGtMZrliThWmAfiftL8W8hVUeTA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEjdeqZA2PW1tzpV/b70AmyW4LdGO/1d+jina4UmVgjySmLos0s
	XmMd6RuzCt6mp94v7PMuNZFHcgZyb58SuxjgsDq10vOvCWC6gHF6PVnFhWOBs7PbWRGHxyv7+dJ
	izvggnYssNAUh3kZpt41gZkZ8fskk2kyoHIzgPS5QtczOSdY0DIzL/2qGNk0ChP9V6lcE
X-Gm-Gg: AZFdTZe4GVRnHmx+GxnNiKzCgdkMfG18B1675xNn0XrAy9AxmsT9rD/bBxr7rUcsMJB
	WY7M0PuoL3JRxnc5VkH4iFcSMwFphnIi7PlzD4DAWEQBgMiP3Ti5mBpk2ABD4Q9BfYkbeQSaiHV
	LrOaJIGOaPDQGRmDp29yhl1xSZduGMBhDPZlG9ZTo5hymnFTwdjC+7T123nFr+J6LNYyXwCLT3j
	M780BmhtkFPsVcXq1TrwRp8lQvAiMZhrchNzC7Ib9rdzN3hbukhuW5mLMoC/NE0enFh83r02kpy
	o+YvRlgrFijZut5cry/VLqu80V6pO1jywFATFJ93auxSRtPxco7pKtpcj/zB5M+Gz5JliZCY22f
	1+G/1aIU+dkRQHrMJ830OnciVYtWE0mufAlx9ofx6zQnSpWJ8r44FvuUsCXx/GNy5bSrhA7Mn8d
	s6oqd8sA==
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id ada2fe7eead31-7dd9092f463mr2255704137.24.1797861840863;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id ada2fe7eead31-7dd9092f463mr2255671137.24.1797861840411;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm1966413a12.9.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:27 +0100
Subject: [PATCH v3 2/9] dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza
 HDMI PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2261;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHoFLrBPQ9YBrWu7Nl9tKBaI+Y10eohmJmpWhatEKk=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG+Md1BOElxWkJ7pw0Y0PRd5MF1FIoL7lbL3
 pG7FM3rw76JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvgAKCRDBN2bmhouD
 10s9D/0Y/XlH0z9xz+fMFDg6VTeuQ3gSfm7Zel5/WJAqGCZEd6tBBU28EaHbO+NYV8gKsUimbRl
 cCPBY7jgt+mZ9AyrVH21C4PHqIctXNBR+ZFtx5+7Z4Pk3+04/d42XrmOCoK9QYFIwINUJWiddmq
 wydHWun0d/QAGP0cq4LLl44Kv/1/ehCGu//73kn/waa5Oessx+dEsB27BfrBYGWMdoBguGZtfOg
 AZYsUXH+rO3X0p9uSnr9onfprfqIi1wSzyuGi288HrR6rC0Ga6HmrrrPLyti/WaX8uIaokNZlCK
 +7LJ68PBT794jRenVTjgInESBGV/mhZxTV3U9jpOT/1lA5sjnE3vRY2sy3+UyrmCsPehX25kfhp
 IMZUnBi8splRMmMs9zg2H9Xw8LyywNu6zRcdZdG1QYRyJ9WZZ4OA+7lMXICFXykZS3s15WW8x/2
 XrupyNCL2I/nbjs0ON2n5UFT4IYl2BNuE16gdNQf7xSgLMOx3z5FlA6YQwwsmdb2N6ERNx7YyWQ
 JhdhMo2INgcq6Sn6tBxdG8aA992qKqX9rdqzZ2jU+TKzHQSvOtmW+6o/j/kFhHTVLFW4vqcYHPx
 A2xv9CHJW2xmAO4p/NjozplhSzmP3Caztdujjy/feGNYenkkwYflWEG4+7HacwHyuD+9xarEElL
 /HqnvqblB12Yrag==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: Nzf6xep_g7A57UfEXyaFXKUakI7w3Kqk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3gjwcBNmlBGM
 nrqJq2mv0rZlaGf1XC0Ogi6eh9058/rMHV3UdGd0hXQ91TbRhrnFVQnX4fizy+31eBgehyZZ9+i
 oOFPz8z1QAZkHu5IAic9UFo4VcVQ/kk=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931d2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=m4uPUOG36isBoBWOdqQA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: Nzf6xep_g7A57UfEXyaFXKUakI7w3Kqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6fgb3WMxBlDO
 71UjuzdwbFRuhs73WnH/UoVTrJg7t/Qg/L9n0gtIik3J0w1ZLLA8DAFnRpRKk3qRKvO/79znzYo
 Atiui422wsz7N/scJ/XPjMBY+ba7hJy+0HDqbDxc0bTqJR5wIEuCr+X0Y4tog+3EsR4+pollsfq
 EuIyIh8nocgCgP/v4EB3TZHbu20I73pT3PHoYnJ0qx98hiv+xBUitqMWJzcEtZPCeDgIzhJnHk8
 ePgtcCbIYcNAmbEl0zU1DaL1//MPCXbwALo2yRw8CQuEy69IIjAjERoW3p4CYesKF0hyJt+A+Pn
 g0zLYRoD/6E9+R3RNRode2CmHvxCeghP/TqO0EFT0f5Jj/1MLO9RuHuGd6BTN6kChPM/CbnuqgR
 +W+Ryh2PVC2u6YX3o7OFfVRoNRZnAvlmlpGPhKdCYHxCb3K0mQGEqFEan/0CDNOVcglUkvwGX7Q
 ZM5J9n97yIRrtnPaCpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1011 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060402_899660_A5F2801A 
X-CRM114-Status: GOOD (  12.45  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..4153c5b13092
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,70 @@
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
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  '#clock-cells':
+    const: 0
+
+  '#phy-cells':
+    const: 0
+
+  power-domains:
+    maxItems: 1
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
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #clock-cells = <0>;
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
