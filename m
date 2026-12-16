Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195F1606A321
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VGf9fHb/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7PNPHoc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBEcJk7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z3GIxD/2gvlTjt9xXbK7MArVTSIExqF37PPHmNI4I4Y=; b=VGf9fHb/EgHeLdSpueU5eBzkTC
	80iIyNXq7osuRDI8Ed9h5euKHCl/ZWbglC1vmE8Sl/Z6YMuvzZj51QAVg0+owicImXvqJvZYp28z0
	/P8lE4PHWES1dn6pRHAGXLT1bNZc8JoMbIYR3zv/4AmYjUmPHa8DXgSh7l6+HFWwkzGFO8k5rpWUx
	TeQ2k2RcP+h3jkhUYgIhr7w5rbhQ8anRA3CFbetctx3ZomT/wRzwu8zfTMAaStoUzdoxfvRH/wwKZ
	7bUSDNxTOH81+75ts8IAyRIyx/6mIB7iNS7rlpFVwIRHFwQj5m93gKfmdrUINGMbzGsR4sAsATGYc
	s1kU1tJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqn-0000000BwLm-2dD8;
	Wed, 16 Dec 2026 00:26:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqj-0000000BwJf-2b5V
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:31 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGrmU2376142
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=; b=I7PNPHocD7ex8VFV
	W5PFQLfpQwoFsgNx81vlrTaMlp3X8ZBIDjETvtbemR2g1gNYlYm4RU1ICVDAmh9h
	vvNZW6rHddOl/x4HrfEalcvecaQJcmF15lhg2tHUKP2SGY1E8+JQWGqfULiuOG4l
	pot+2KwAqr+ju3ZwwkLyVE/RsZe29exSpnvwz8ziUMmtwoprWcvMRfSdmtKRJlms
	bdp+dSyGNZ3izT+Hg81f85p5TZfhz+QXT9NBpQO0vdAZaR1sjNNlEJTVNlLhbent
	oWWQo9n7llclTgNOiZ3WiyjzlLZ/xQ39g6daMbaF1e8qu81QZ3KE6lM9eTbv22XS
	+IG8yg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso17424401cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380788; x=1797985588; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=VBEcJk7f/a7GfHa1Gd7F6uPk6H8afr+qv51KYV1twjk1jA8AQNO6KihaEuTYkLvuHW
         F6RHyNGdVFVq5l94Q6p0JOg29ghlBBwBGmjZEWXgV++KwQZVrh0wTtVaCFgC6EVHQT6g
         TBtlw1lH3OQo3004lsqVwDoofvuutBu79Wn1IXDEHLgPBxoUURMgBquAQTTIlAcF46xE
         NN8iQJesQ83wJ9JzMwGs4b+ONw9wdeUsM9RlD2q1rfc07BB1KKMsxvAuQlHqLzNj/lJt
         Skjo6OQb1T1nOBvZVi23Zx6bo9ozeyD6CqqmTPeBSkbQOe7S+PCBxSHgtLrjdqtW8G8R
         5HKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380788; x=1797985588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWTcdVtQPM8DeZ3KVIkrqgwaWvBQDENUhP01xnNDCLg=;
        b=ebwD9UQbQda95zCwtagQkKabGa/o6JobRj4FUtoIBCAMy6rlnu3mEMG6458HmMHBJS
         DUh6R2tl+RrcvwMmFN3HURzuow2w5+wxrKWnUKrrlMMX+E9v1x8Q65VBQz5Vz2lt7coP
         GRIE5TjR5A7BSqFJprSiwcOFS9ej/Drw9Q8Y7CpPop4olD/ryLXpEQ0vEAnNbPg9dN74
         /E6VKsWtLMKH/poiG4VG5wM40StdJ2kfNohN9bsq13kAoZxIeq2s1WbnxfLjpa3tJwf1
         7r0KrmeNNG7wtDr1J9o+sxddhOkeBYq/DBuGlfH848IukL5sOft7Xf0yOWWg09XN2miK
         SCxQ==
X-Forwarded-Encrypted: i=1; AL+hErExYbeq1tKhu1lycG8EBBynRnNiY3PcqD3a8OXq7gemGax/nPLnVw1uloTQC43/GUJ0g1iRmUcFdq8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGwQWX10FnyXOPKBVqifaay2GEH5/nv+zve32GDfuKWCC4YUMyD
	anWJDZuqUL/22lPVD1akPALcVYDPfAfsOD6XMmA3BH9KGfPpXUv74z/OaXJLrCdzGEz4l/PvP1K
	AQFcJIeMMGZTTqdxWlNLGJBec0I+7xnZ02HjvhJ5XRitFURFpBl/X4sDuuOm2nVsRroA4
X-Gm-Gg: AZFdTZcrG+b5Zxx8uEwPyAdQIWEYaO857NtmDwaZokdUtP7SRW3sr2STHuWNNpZq4MM
	2Z6zSSR0GKpgHRP/32/zZ9+lZFjnLE8dDXvylDhmes47KgVVU+LnEvDu/Sm33U+DiMdtqCMoDQH
	0uqPKeqIJ5bS/00kheesfAb8VIh1KaleHnfoE63dTYNkOdBh+BjszWS2cG9Ueov3DA0QPtELy49
	OLCwmqinLRNdqwsMkXiLmNDuEGnSX2bjloyAekso1iPZ/vi3x8R8k/1M6DNh9Mt07zayHJDORgR
	ytMEbXXhsZvSbcWS6MAtLZx4bNCNXbWRHBlK8767xZOEdDhAdKG+8le1P/0/zNCzbYiM+wuIFkK
	OJRv07rb8bGYZd6uV95EgNYpnNIvp8tbkZgP11haNngqu7csNy3CNIbV9KpgPVfe0CLw7wc+2BJ
	h20+PC50EkUPHlEO8T9GbqgG+b6sJZObGrUJ2jGTUEahu/P4aL4mRR3+9LnYdDbDzyaIt2pFqf
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255311cf.64.1797380787977;
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
X-Received: by 2002:a05:622a:7892:b0:536:6383:577f with SMTP id d75a77b69052e-5603ff99043mr6255071cf.64.1797380787511;
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:09 +0200
Subject: [PATCH v3 02/18] dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add
 the MSM8974 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-2-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1527;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yojOW2tqB+aFTQMKtapqnxJozv/57DuZZAcGm2eFRbU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqlLrWPyFR7v8R80NAotU5WNwe1B34LRjG3y
 ROGkxb7sVCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1X+lB/wLWU63qgLsbQTBu5fqaITnZIMXGEaI7Mbh3FNrrEF2RzDT8vtV86bKihpQybs4Z/Of3En
 g5jVHWdyjPEHXvOQiVtZznoQDKdoVDMS2JHnKTztL0iYH5wcj/3EVuWXNBY57sj9qudkWlB1yde
 G+u5o8A38SeQfdRQV60wPV7W5MymXGgFgeRsThD/7xbZSj+oa1g5wjaoEJHtzk+m35SBsr2Qrfg
 nB07ZZbzSPGlOe0h/XvKtpupB+Kh+RTQfC7UJ9uJ2WiiUcVJSii6mN298oU9v26fphPX1/r7v1m
 lJaWqdky0G/+8ucYynL+d4cMRvKYZtzN+IuNb3nl2K9/UZjw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 1_MKHfPrUOw9veIQxm3BgCJCOTLddw4q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5AoLUherwlG3
 mOQyaJaNNyE6AbYMcjM8MpO6Fgdxkp/csm5D7WDl1SNFFXCe6f5J9oFbfTwgxuPTmgedf7YmCET
 sI7TPE/RVOIXl6GRwgZ8b5izyouJQESLn+pH7H3hjxcvc9Q19/Jc+fPie0LLRyJNbBA4Jm93IIg
 6fcxeUxTFhpk1Eie3Yni4QviVssO1qmc8Re6cHZfGdOHURqsxUtwdM1zfd3erfgnkbrnRDXwSex
 3qFUCw/MMzcjFN4BzNNt5FSBBQ6oUVkLIK015cvtIC+kb6f0FFmIBf+fHjTR4ZIESURxoeGTekk
 I/f23PnBdIMPw6LUXIg99t6Tappwt4+KbHywNqUdOWM20JxgbTXRqwVGOiIZ0tVBId83nXh3BmW
 xgeo9TkjoImvKq4WRaeNtdtk8pHh7/e+OCqws4J0k3612hhNs+0b6ecHT2ltA7HU275sib+mFK4
 ksIJSPNPv0MvPoV9vXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXzb4h131caDrU
 Jax5XDf2I0SkZG0zxnUqyIZb2IDTA7IhdEsQch0PbxeZXCnByQd2p9pfH1o7vuDsDZJ//bQ4R9M
 qhYJKB+1jmkpQBhIT1fWwWxmk3XbLe4=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dab5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=AUoWcYD8bdyrgLh9QFAA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 1_MKHfPrUOw9veIQxm3BgCJCOTLddw4q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162630_341613_0D3D5D99 
X-CRM114-Status: GOOD (  10.98  )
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

The MSM8974 HS PHY is powered from the 1.8 V and 3.3 V analog rails
supplied by the PMIC regulators, but the binding has no way to describe
them, leaving the PHY to rely on other users keeping these rails on.

Add the supplies, required for MSM8974. The IPQ806x PHY rails are not
software-controlled, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index de6f94997d5e..6e6ed9734d96 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
+  vdda3p3-supply:
+    description: 3.3 V analog supply
+
 required:
   - compatible
   - "#phy-cells"
@@ -43,6 +49,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-hs
+    then:
+      required:
+        - vdda1p8-supply
+        - vdda3p3-supply
+    else:
+      properties:
+        vdda1p8-supply: false
+        vdda3p3-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
