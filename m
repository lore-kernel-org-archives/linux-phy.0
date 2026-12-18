Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08E0606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RsA4UY4+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eq/D51gn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSxwKvir
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4EKbIQBeAMvvfnbflbYWN5a+9mD8xFrO6pE/NatmHac=; b=RsA4UY4+VPz7rf4llMeoe9jeoD
	I4cIwFSBA7CYQKZCjhHGgqRwIWlhy6EKACQs7ibhASFsqU+bS+G5H6JfwlhVkaVKGAxmss7Z1G4xp
	HDyL6QP9o4WuKvHETksAmhtecqzyWizeIb0EwZsvjFvSvRhhpudJ2kS7r5cfgqepV5/iLI17tyrNM
	9PS8C/kztgUYlm3I8S645AWZE1EXl5PZHlwZJfLsKkkrK3q6zMV3Ig6BTiCqn8lW2ZJ91QswOxckY
	heOi8sfPd9q02Ck1Wg6DQ2EmV3r2kcQ7pWhPu+U8HnRDbSKyJoXesoaPFhM8a3hE9S36rOYps3KEh
	IKpOVfvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAO-00000001HtU-1vMR;
	Fri, 18 Dec 2026 06:10:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAL-00000001HsG-01mw
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:06 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJ2I1305356
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=; b=eq/D51gnOimVfkGX
	CHdbdGaVtRqTlArIrKmRlTB030T2UFE/BXJPsHHjUGUNm017kJlnVkjWKwlCZKQ8
	O2whScSuJqBmO7YQFOQMTS6A5uQJW4W83sIpIUMbDOY3niJWWfJj+/j1a1n1uVfh
	rH7SqnIruHsuUh8RSrW1SRrabqFkzejSW7aDj2QxQDthBtbTf5w8j2wTnzTAt42p
	7DzhHK00kU7xjRtbaLerdeCcvjOOUq4aGbFtUw6egnkPURmKNMMLdEjj3ydNYKro
	/J05aPMRpXuUuVSdVE8e9WhG1rlg0Wlch4p42zpYskMm106gAwNhDdv4/u9F8K+l
	LYNuPA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a146h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so274710585a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574204; x=1798179004; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=gSxwKvirmqLMX7msubN5jZsxZvBWLWH6zkpzA2bOiw4bNp5VzZUKFbXwAD/er7nXKT
         NNAPcxxUgOVC1Nb/N8vmw5eCLZCRbeP+a3TxyJePb9sePqWffk4JAf22kb2VkSVlbZmC
         Tva/AoXk4fckxKkLDdvlKo/C4h3fSkr32E9jb8ppLbX1q5xFuYF6sLnEx8Pnu1fgxa/M
         MWrRLpSfFvJJhmzCTMtGvzUsf/wrLWv4vOUro+9BSdiiR46kTC4r9auGEqyVHo2GlFe8
         oPo4K6E9GiQ6AmLBi/2ngigT1Wpz2QnOkCUAiYpxSKt3+ZE0yUPTDKdIOyQXGEuwKphT
         diuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574204; x=1798179004;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=yyS3B5kolJaVJXR3RGrza5y3aqAXAgqLurow9lGfWMxXFf7cYe+BVA5+ZvjgVoU5p8
         XBoQ1J877LG5UypM0NVa6kb9Nu1tFUwtu34lxnZ7lZxhidinCI0UY6miYK9/jrCKOoTe
         0MWjGdIznChp0MibqaIcA4HtCYJiIllWLWmReWyJ350gm8vm8UHWLrxpxIt8M+mS+D9G
         TCx9JrbCU7mNCMEyjng3aqx2Eu0wP3CukRedx/3hIVk2PYeZUzTpCzbARHNCAg0G6yUh
         dAT0fu+SUFFlVHqHVFsMyHJ+6v5/FskCSzsbNz8P90WuOcOSE9s8Ix2Vl62qzSdf2gGe
         vnTQ==
X-Forwarded-Encrypted: i=1; AL+hErE5bc0OE7BwxmDtFHvD70vvqxx5XdaAlsS8IN5V+aeYrs3VuCTUJNtTp2YFFpk63pO8jrbofrbsqaY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEyvt5PXarhUmbwYWcgYMqtHdh44Ntu4TFntLuXxZF3X6aIxdOH
	6WyppxaQW+uIDqJRA69o2PYfM9XzcSin8XeerxAFn+dtbCCtJ/3b8nNSWbe1l5ZXpZU6O19Wki5
	zjfo3X7fndj4zLn5rrYj75ITlt44T4RF4WeL43phlOaH2F28jck/sAus/jUP+Qi6Wlqr5
X-Gm-Gg: AZFdTZcpqJfS1CJYRyDmCXmiJQqa3t939dkGDP8eDZ3QH1TEgY8FJYwf4ro0acSua5a
	0tav4wC2guU4ARhC2Uh1r2sPMh4InNYtScS4h9TItf7EXyoss6gqrkl3Ufg59IT+AJWLYR2GLTy
	N1E92mg2BCEzImmPJpCA/QGFQcM8AkexNAEBZaw9MM7h9r5jS5JuM6KGbZqramcGwfOrQikhGKO
	2VicryXdflF6xVxIZ4WlUAgCjiXMNRFnBDF++xgV8q9XXJY7C7E4coOM2EymVG2oVRPxTDkXBoj
	NYFdFKsiDsm0bkACxgKpufQBfzdUsHpAY9DOTkmF80RmPe3qDrCAAyBb5sQ+HCF/KHbyrjgwGXW
	QaabtcIIFMa1mD7Ln0xSKVuo3il8YXOHsavHh7Te8ijSo/tET7lhkqsZKkrkpS57mYkjNDX3eS4
	J6FEKC3mzYsEigykUq1xQTQrnFoeggJE/CNK98uv6wmOsn7J4sHr80YQ10PMIc53hnhaC/EdB3
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806146585a.57.1797574203592;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806143485a.57.1797574203021;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:31 +0200
Subject: [PATCH v4 10/17] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-10-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nYGa19elYJgeF0LCkM4despC1WUp3aJ6cR2Ow6yb3LA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4guCqu56fTiXysDnDxzxK1ApUpqsSdN6EHH
 Nbtptsy+vOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1a3FCACjbY4W2oE3LthlgkkxsMaHlmTvLPqWbjpdl7UCDmaa025NvIXnTPs8yj+lWvK4mQ+ILha
 MpYn5DvgTfuA7Pd+kz5+/T9I+K8nrEFsFc5N31MlZrZCZM8FcsPiUDM089CadJwHBgXpoo0ydce
 GhjmeisP1CBtaCuy054oNF5agI0/GLBSeupnarcOLcNga5eixZGNionWvp2vTpI3R0pmGWO5Tcx
 rGm04RmpYGICXJ1/v9VMBLcGrlOaMKvMlcZPvsDh2ZmeNF/iabDE996tODN2eiIqaReJ8p3LBLF
 A0wN1Ib9TPbKhFpeaN/vAR128EBiZ5j2QM7Q1LbD3RulsRW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce3c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7gyV0JKufgaRcpYRVwAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXyzgr7V0k5YX3
 wK3ZDfRAr6iAiGx7hLkpH9OwyTXqRqgkCV43X+GAPRGpcbNEBN7CU4/6K38T+ZWY5NHe7JLbwAL
 SLk96akh9GjpKe43n66Yf0SkOIFFfJM7InV721LFuSME/UvIF+nwx9E3WeIqZr1Vd2ZEW69TZcy
 d1HwvJXRtFQbZAOkPyZHTCVp5jYUpME0CrMH+7SH3jYrD3ZmCA3ypE2985LFOq1RK2ADirS04r7
 zn5QusQSId4vNhA0qi/ZPc4NA3rzRNUdVVtE3R/paV8FArcy+MkGI/vxntd2j34MBAiWtQFF+3q
 b9/S18Bmf9Qy0KCu0Yf2Zv61F3goluacdF0H9Lv17NRYVFHKi3wVlyjy9E0ZX2eMIDRiv4h72Vp
 xK7XwEvNH0Bqs3d4i+h+l6MEUOBatqvaejJrwsofyZ3+NQWRTQz5SfrDMT2Lt61xMoHApt3YZd1
 bS9IZf6kRufYGYFwloA==
X-Proofpoint-ORIG-GUID: 2YpGRHIRNIB50mErLhGM3BKE6eF_mZx1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+w30AtQYEKCh
 QxhoUx1inrDOgDY8yAP8OpLrJS/gqQiXP3MKIVm4jk7mH2El0ExSicQfeeyQ1uzcVqwKaUxNpdE
 jRbGuTBQBqlQZ/Tqo+AhHccD7SY9Wzw=
X-Proofpoint-GUID: 2YpGRHIRNIB50mErLhGM3BKE6eF_mZx1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221005_053594_D239D1B0 
X-CRM114-Status: GOOD (  12.82  )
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

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
