Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED358606A338
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3SOT8mGj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSHcs1A8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aj9w+c3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hn/hhBgJbS36Fqq8dWpIpuAH6FZBDhncazJ6L0xn++0=; b=3SOT8mGjH06ZUa4V8O2JqxYawa
	OvFl9sFwN9WpCubvTMl+TNEwczMOeeEejtvOohwW7b5HLotesE2Db4jzgPxiZbZBBIk0o9+3sqqrm
	FKTgF18J0P3LcbNw+Fnk1rjIIzCH3zGSD1N9qFsk5v2hs5kQblBCE2B2iSsWV0fdzXfYde0kLzD42
	dj40VYf2CV3/fxKSW7YzH4yVmp1XnTLSn3SB5x9yMmdFqGAE4vvbs4HXzR+ejAsHsoNTdG6j3bmJf
	TAaDfM0nKKoKPiYdaGGmElnklQ3QGQnNmyCFOzYz61blQ3fKgHBOOQaVsdL9o2uWW/3tjs1DWIfK0
	YzAVAclQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7D-0000000BFSy-04aV;
	Tue, 15 Dec 2026 17:15:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW77-0000000BFQ5-2SsN
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:00 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwOgP4031859
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=NSHcs1A8MdaYJN1n
	PsoI7XHhgNHbYXbSkmRIwnc/jlohvU3Vb5sQyZ5QwoLMPQ25BlFO1ElRm+q7ig62
	h/ZUtJ++nF0Tw17HHe6QPWU58pf66blgYCGGgitH1PqrfvrMv+0MxvodtTXlXLR3
	yxK14Qg72yXwDY+h8P+im3EF7aZx0D6M4TUdTL+3g2B/3rp7hqEKkbPItU87TOfI
	2rCrz+GYH7eUKx2EDHw1sjtCWyQkHtZ5k2Ioslm2M541VuNpjBJ95LZQesgfWTu+
	QQDObu4Pj6D0ElRW012qvxe2ibNAXnW4LhKcVrzfIymUps5yzTnrBZ8j6keqlF95
	byEg7A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabm96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:57 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db3623d63cso151389137.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354896; x=1797959696; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=Aj9w+c3n9iYSXGmH5zt6HwliKuyLtWaasu4FPAuxkZdq78dTYKrzj34oanjLWrm66T
         T88pnvqpaFlfSk1GWirWy0jG4H7cxbIhBc+E4d3JCwEvFdcy8FNzQdTRylOwQiPr60u2
         rIAxNy4wFjb7oefVzCYU5Y0+sXjgGHGW5Qx8Gk8zVsOy4DzoSdIYSY+FvgoYvYRG/lzm
         n3YRHTMPdJAVHSuf2t5lbyqKP1MNgt7ABl530SToVqcYuGXzuGVDIlwODVRaGEuVTWv8
         sCuPZ3c0mC87bImGv4Zi+YcLq/xleH4Pm67FnFMMAYmzlHj/Q4GNtRLhswC/IVEex+C/
         zChw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354896; x=1797959696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=mfKQIAIR9gGnNSzzdiPZGN+m3ff74PgQe7qFsFrYzbKMUgHRpi4dmlZNGhJbkxlmj9
         ThlWBv5KFawbZ9cP2dD65BF2qfpmOvR5FIPUYimuUBMbnljkjju0jdldy3jlNo3FWujX
         G33swC3RxlSmgofXnFOwNEifHhJokjEo4YooicfGxnK6c7cakbQgNeJOk469VZ66JG52
         fiPa/DN4GuOO5paJBgV+oliX5zkB833snH/7/HCkm650qzEgo6ro9pjseO02pKMobcia
         ofjkjl256dRV0mq7U+fTwBQNtUOwowJgUJfnIfM5fbQhVCA7H3rk3hcBJGt1KNQNu5UO
         5n4w==
X-Forwarded-Encrypted: i=1; AL+hErGjk3bXSGT6/eJ1dO/xNGJ9nUtO2rjCEm7UMCV38RmMDA9kzLIqrbvGoVI/wV7aFCWAiDDJ+Wx+VmQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFE46jak6GMcB/dT5CTwx6GaHuFgwcyq7gbCX9/ReEG6FxOc7Fd
	Eb+iTERUYdLLkvcqbxne+8ENBzqhb7vV26jRqoE3Gt9cZiG8uor23/mppzghFj6gp62pTBGWAcX
	aw477NcySRA5ybLeqsYHo33Ry9aSgrLe1LQbjkL2hdotMAf8MTjEX3L61aX/MjcKj0+4K
X-Gm-Gg: AZFdTZeg38K1bMWTkdS5jihVwb5G11O4BDVwpEJxBk+fYoXMnGAiPhT49tc0gYVbW30
	Xmp9PoUNkW1g0qd0WIQidpknlZDyi3sP6O9whu45gxI79UJsi/i5wGmnrJPoaIxae1ip7ulrBwi
	IUMb4M4B5PYOsuN8MSPFH5GE054cgQLhRL1eQ3HZCznMPlwwY8iofaJCpcdRBy2/XsrW5QQ/Byq
	zLm0x09fRHBuLNpJ2QY1mGbH/8mcg0nuLxwuvb+glZBF+G24Z0TSezr/6WP7w/EBFvcRqtVFsa6
	/7sR/RkT+K1KRXo/ka5loi5PHaS3dI9tXeVcTG/NECVp4bjBPFPWZKfPtwjuX4H6BBciSCs9dn2
	kpUtqp/EyTFWdkeOLhmy4/VRbMO4Gnu8Kz2AgHjwzosuylh3UP4T3PM8n3UlrbfFsujmbs1lkvV
	0HjVE8LDVMD95tB5rE/9IpnphzG2uesitYNop1MfNUfeCTlM2ZZQ9jvX13/xjM6m1Csdbv/ZGP
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11792137.34.1797354896109;
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7db:8181:f6c8 with SMTP id ada2fe7eead31-7dbd04e364bmr11776137.34.1797354895556;
        Tue, 15 Dec 2026 09:14:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:40 +0200
Subject: [PATCH v2 02/14] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-2-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWD3qOS5/NJZRzNkU2fGqQJqhRvVNBVt0kcb
 IcrY0HokYeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1RigCACXwDLrMPur7qC4q6CDCwF1vnQP3uFvIJ9P/SdJEeCBu/GKqX+2yEbmNWZM1qbTAvyJ/4y
 Tdzum9agKpDcz+qlDeIJ7OPjmz+uyciGmBXsk6zgN6kNj7qlO8zbPeVcvY44jQ1mDM6wVw6Nc91
 1XXcZRTIiksb3DJXvY5Sfxzw5kK6NxL6r70k9W7/KdcZOrIdCXQ24AjLOxOiTVInN7L4cArz/Gq
 Zn5vpAvMYxEzYqaxAk30GptU8Rb0rM9H3oCDNQw7f5u1JUK2sP84lGxP/qICl7g42bO5N3Y6/PI
 LZ6n3nUlWjrgrLIv70KcfP32+bBTXYufY6Ljayp4tGeXgV8N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+LTNvJpHohlH
 BJLExjgktFQddmCYwwx1ljQrbh7v9DqpPaGt+T/hK8NnlX+N30qq8KSvDfYgHH8kxLKnJk0EgiH
 HRlD6THr3f3/eKny8Ymb9+Co09rmDN4=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b217591 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 363ducXbnMH0feyCOpiCr9wiLH0a-RDa
X-Proofpoint-GUID: 363ducXbnMH0feyCOpiCr9wiLH0a-RDa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7+5P7kXa3qui
 sSotbJAx39+ltBg3xq17rbM8bBw7ZT/0R3rEgJsC/9diiW3MbBaBLJfZsJryd21dsbdPx2TAOfe
 IivZwaH8MAmi59ay4qsZ4LWEcxTvjeqjmHcMz7t1FMI7ztlGol2BETQhFQP5px0aKLsR8F9OiyD
 t640VIotEjXVzfrCrNp76M24jLMKWzYiCGDTh3PFWOPFAUZzszqcf51r/0a7JxekCg/sdaVCS/C
 ZPX0xwmon62VSlN9FnTcQ4b4xaKYREwpLmriCE94jXIHtdNgMOKrZ/nvqQf5+l4siOhqWtD4y5b
 UmneymiCVAFCe0oxYZSm13u0O5ewKIjlTE5FjtjVJxEcTuQzHjSo+hSuAO4Th0OWliATgHaQep7
 r0Mdi8Nhg8MHCTiAqt4ijrbJzHdsq/X22GxxpaQXMb8LAU8tRjiuOGlj/+l+AIWczvz+Ff9x2C0
 Ucv0nsoVRlQPp5yGXpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091458_441677_E0448592 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
