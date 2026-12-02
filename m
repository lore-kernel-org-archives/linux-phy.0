Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDAF606A330
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dr2UetAh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OKf32o1y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/497vg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=phVbF9K26fnNHgO9tSR2B6p9zgzrx7tqGYgTEy+vtdQ=; b=dr2UetAhMRWEavefRF4q1hkQs3
	OfLtk1QGgSveX2CNzxDFrje49b1nyORnU3SnUrWHstkDRgqsuv0AJ+r4iICQVXAkRVy8gXXc6Pvwi
	0Flge4TnVZWtGBfZFmm47Cn7DQqyKfA+7cZH1t6ayKkzznTLbgYGyVEr2Xxap3d+2OkU8IfrKTLA8
	LbwX3sHUrF/ru1eJ9YRoIZXxhFsva1gD6LMRQrU/19S9MdG+EKS1zUNNT4+/BCUVzG0AmEIdjqKIR
	hEZ9oX2B64DDH79DkgsstOGohRuqilZC1fG5C4FVkMLuVENTB0+oiPutnUVIoiPQfyWDZsJaYSAg2
	XNSuGPIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8L-0000000AyAA-1nnK;
	Wed, 02 Dec 2026 10:00:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8H-0000000Ay5T-0zr3
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:14 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Ib854623
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=; b=OKf32o1yT2aEBsLZ
	4v2dTMjoHyDAOKXIY+FQwNKnSD9ir2R3Css/QFmewpNtyFijxQ83hF8Z1Vlun4gE
	GoXGr+6h6EvT/AHWYd90z5RudYeBdVGcO2K+J6p8nofyevnwzlRqGSO9xEQZTyGY
	uSVJiquMQXXaLmYPwVwOC4zIQeOtR3SqYtYM28Pmz+Ggta9GFeot200q3X9O59qu
	Aw/2glQ9rtVuW7XMhLmaMn+YPWnB1JaunpMQHUgxIOsY3JuQgtUbeMokfpAOovEm
	UA0RqbaxAY7RXm15D7FDjmHhmPQZgyzSahboRmzJTRTjeOGZTb8kknqUl0FhHdy8
	Ny6mmQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb1re-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so1276950eec.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205612; x=1796810412; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=;
        b=M/497vg7ZDWdklfb6LBpNQq3Z0yNDKWLk6T6AINiJousORqM79I/wTZFWtkenMLpFD
         pQ8gHauehHfuDIlAkaRn60+xS3XU75qe9DZwKaMJVgLVfx0KuTiePtmEacg7tHEdzJB3
         IKiaYP+OoPDYPQQ6fktsDZlryR8GbsUQ8rcJ0vNICdVY0lj7WJnbgHoFatIxqqWYxqet
         q4qYhvF9wYtE7PV2iJ8wIpd5MXl99Hxm1qA0ZVhsvf1Fn3H4/mHunCxQQhlrRQuv3Vpz
         usVRv/ONPguqKUW9V64jM3wmeYd21dCJPpIIPEM0FMd0FFpO1rkPuuT2fP+Q51ctSINp
         3mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205612; x=1796810412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5j7y3rhEyrTlD4j5hONeQdfK2Ubj6g7j4H6po3wsFA=;
        b=IdK41q3bkt2faETZPpsGNSp1dDGxJYn9peLKWKo0gUhRw+uJM5JRSC1yemiHjDT1T9
         WoBeopbTTfbzdneNXKfAQ/BCDW0hSaFHDC/jYZS52kQ7pX0QUKJ4O2uUBe/5rItHMcQQ
         gime+WZ9Igm3+C/doa8mrMVEEMuos7mux66HkM2NlP99bPwImAud0Ks+aQakBX5ViekP
         JD6k1pIRk3AbQ4eX5f+Piqplnss4aPJEHDHSFWZ2bkJhGAYveYImcfDwYG5od7D6Xqiy
         sJ2ijBECbT8MyPkkYK1YU0eE02rr/Ob0wT9Pngtwkn/qv0mmFTExZWDRyzWW2hA/K1Zn
         A8IQ==
X-Forwarded-Encrypted: i=1; AL+hErHU8Z40i4R9I4vWTiZ8X2ierzJLLXcKoBkqXAW4NAegIKxb0BKBH/s0va9jMkl8MbaTV6vUtYTyPLY=@lists.infradead.org
X-Gm-Message-State: APuU4Z+el8k/cT1Qs048hPXXCr3BrOmOxBUQJ5kTmtOvpjdEOyrUI0Fu
	U4LwSrl1uoaZUD28jOv+eA6Ow/sFyqDhUWhaRXod5NXaczUJrUggwDhufr/bj2x4gzGJ6wbqufg
	6UbhJmoBJJM6LG1LMokTiajG7bHFLt9p/Bw1OXCGc/qxQmEYSTgoPnNt+KQAPHL0e2Z0Y
X-Gm-Gg: AZFdTZeQn3YA2KNV+5pougojkHafq9ATlJeHbGEcQ3crGXtJlJ6f8U6uEDZ8hAT+ZYL
	70o+5O+B2OQIYypDLsrRZZB12dcKW5k6q9E9byUBlrCgUzjILvtfRDWQwKJQeJJJ+XzdonIKr9A
	CMrKpPLR5J2+y56kQ1/mk+YThiNA9lkj/eMW+6ti6Zoqk8rz5MhP44zFUdJZyP9Nd192ABzBYzF
	UaxMe7e3kzkxbi400+DnxUMbqgO1aL0xtPsF/iICVGwNSR2yXFxUvF7tyfxUbTxTCuLZ7XqFKVO
	lzcoS8QjOuTBZddaOQnkUiy/MudLRF+7H9Ft159svPJIjxhPszoXTVE2qxaVxp6kltABp6t9gF0
	u2GMNTP/WXfsBFv2FPGyL5HvX+oYH7fps6PvNz51GI1nFsfrmbPlzPQyxyOo1GVOuVlkZJZzhYZ
	Gv8emeSaxyPdknzx/qMT8=
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr38299840eec.3.1796205611784;
        Wed, 02 Dec 2026 02:00:11 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr38299768eec.3.1796205610936;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:05 -0800
Subject: [PATCH v5 3/3] arm64: dts: qcom: Add refgen supplies for PCIe PHY
 on Glymur and Mahua boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-phyrefgen_1202-v5-3-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=2817;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=64T37lr53i2I4KuqEu1W7LoU1Kh6oVSS9GRJEbR3rWk=;
 b=1SMaiHopnyEa/Wm5oLBnDCTwKvEtBTOf2x6u7ICBt1SmzltbX/GOoAUqeZWmH/sDvzz6EBr04
 m8ZSPzqkCc3Br3M0tK12AUPukqwVYVkepssTfJ5u0Y8s91c3RMyYa3m
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fec2c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-PjsvDeUDyun_ePfLtwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzeuPuGm0T9CX
 sE8i89xP2he0qp8wZCZJN0C2iPUqZ+9tifCT811rzp1FpWMoiLl/W8MXw3l6sYgm6lpxsUfgl0b
 BdwATaPyscte4VFvEy6GXETMacq7ipQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1VETmSiPe9tH
 VX6caw6fe7Q9371civvsET6ZpVgRl3gTBe/SL4zZ2rKo8e4cRtWuVWDl+y3jpoJPnyNuX1JOQr/
 brD+7BGZFBEtipl6x1GY1XC4DZ1kSZt/30k/+kf196TSTJIxJTj/RBdw0d28XAzrrpt97/z7D4j
 LosOy7nV3zHvVyxUguYxo/8KJHf/feEe5bV304vx9g7YJYu/Yzmi5/NjpuymJgpyOhT4kiJ9HoS
 rO0UaNHpWF/TO/LYz/+dVHaJ2PVyySQpVJH3YfFXUg5la9cZuE5lU2YgABqdtoKeFULAKp1u+o7
 8j0diOTYkgcme+Kq/4VI03ygeN+G5YdqVGQ8QtCFJLG+ewlkKv6e+nUu28aj/6FPHJTu668HSPD
 YH1hO1XGA/LfiN5NVWvd0+w63h/PFuXKqcCYum7L4XAs0G1WMRsFTOcDPcDIobceu6PPYTRy1VN
 3W8QbdH9qyu2/9hqnNA==
X-Proofpoint-ORIG-GUID: nTRsSaeIF6dys6zqIvTh9fpTdVdmXNdv
X-Proofpoint-GUID: nTRsSaeIF6dys6zqIvTh9fpTdVdmXNdv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020013_299220_23FA8AA3 
X-CRM114-Status: GOOD (  11.40  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCIe PHYs on Glymur and Mahua require a reference voltage provided by
REFGEN, which in turn is powered by two LDOs.

Since there is no devicetree node for REFGEN, add the vdda-refgen0p9 and
vdda-refgen1p2 supplies for each PCIe PHY node.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/mahua-crd.dts   | 2 ++
 3 files changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-cob.dtsi b/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
index 5dd4ef0f5d72..0b9b186331b9 100644
--- a/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-cob.dtsi
@@ -204,6 +204,8 @@ &mdss_dp3_phy {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &pcie3_phy {
@@ -217,11 +219,15 @@ &pcie3_phy {
 &pcie5_phy {
 	vdda-phy-supply = <&vreg_l2f0>;
 	vdda-pll-supply = <&vreg_l4h0>;
+	vdda-refgen0p9-supply = <&vreg_l2f0>;
+	vdda-refgen1p2-supply = <&vreg_l4h0>;
 };
 
 &pcie6_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &smb2370_j_e2_eusb2_repeater {
diff --git a/arch/arm64/boot/dts/qcom/glymur-sip.dtsi b/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
index 4acc002a36ee..848faf8fc761 100644
--- a/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-sip.dtsi
@@ -193,6 +193,8 @@ &mdss_dp3_phy {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &pcie3_phy {
@@ -206,11 +208,15 @@ &pcie3_phy {
 &pcie5_phy {
 	vdda-phy-supply = <&vreg_l2f0>;
 	vdda-pll-supply = <&vreg_l4c0>;
+	vdda-refgen0p9-supply = <&vreg_l2f0>;
+	vdda-refgen1p2-supply = <&vreg_l4c0>;
 };
 
 &pcie6_phy {
 	vdda-phy-supply = <&vreg_l1c1>;
 	vdda-pll-supply = <&vreg_l4f1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };
 
 &smb2370_j_e2_eusb2_repeater {
diff --git a/arch/arm64/boot/dts/qcom/mahua-crd.dts b/arch/arm64/boot/dts/qcom/mahua-crd.dts
index c8a1669e57f3..d743da4441fd 100644
--- a/arch/arm64/boot/dts/qcom/mahua-crd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-crd.dts
@@ -16,4 +16,6 @@ / {
 &pcie3b_phy {
 	vdda-phy-supply = <&vreg_l3c1>;
 	vdda-pll-supply = <&vreg_l2c1>;
+	vdda-refgen0p9-supply = <&vreg_l1c1>;
+	vdda-refgen1p2-supply = <&vreg_l4f1>;
 };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
