Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68EE606A33E
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2pUTkyPC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Rq/jU5GD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2/bymdp;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSceBuRz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vKJ72B78uCfWAhFIc5NWlBuwVyWpbalvM7XwA4RsdEA=; b=2pUTkyPCpFrvdNVbydLhbiTlsc
	Vf3iROBm//yxUYYqXZzopcP39X/NPQhZamcArzoRogruYzSwFk0SBBQq9c0JyAe0+Fjbw/mDDj1f+
	pbmrA/myZwyKvfPdNniXTu0eFGG7ga1WUkRNNRNsOkC527rzVRG3QvLB8AvDNWHiM4sr3g2eB6py9
	CdzokE3+IlBGWIe7FsM/zPtYh10OIQM+Cwl5cYyqEOEEXN98nFjIwlSVghM5ilv8U+m2MoRdWRPLg
	MdmjjraVsBDE0x8kM7NFmp+IMC/q1vGaRgx6DgZruNh+f2yefPbLXUy8h6fF+VO1b5l/hp6i/H3gz
	wQimI6oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhA5-0000000Azb2-2HXp;
	Wed, 02 Dec 2026 10:02:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhA4-0000000AzZq-1oSk
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:02:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=; b=Rq/jU5GDSuwolzR4lykmoSlr+r
	MIsnbyoDh1XqVCaokT9ytHtem/ErwvTTgJa/oT1+FAcwggXZsxQd4OWNxdJXIYw5LJj82KxnRmvUi
	xmWj1mVlORkl0FR0cYodGKVxYe5Cq7OLRxJyg4B7d831LenFjJZwFrgq//CuBRMrtufQlTTOTb4Do
	paC5VFmMy29nY9JpfLyFyXxsk6202ANw3hdYfOfvSwAHQzn+BtlEkW3dtsPGjzxRiTf915K4SFuSo
	AAdQycVV9dYWlScg1SVezrUDG8oZsBazM+Vt8CmHTEcpe5XXR17NMcWXx/ZI5Owxogd7W5iMBq7h9
	OjqmwWMQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh9x-0000000C7he-3w0a
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:02 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4kN3576197
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=; b=m2/bymdpo+l7mf1Q
	Z8FZs5ERpWKtysvKXer2lY3wTq4/1l1oaTMJtIbsL0pdAiloFgAZVd6A0ZjQKDj8
	hmwcP5sHrXF82Mh+jcEjQo4JRITlhEn9WosJOh/BEin3ANj7XpHSKCDfQNkbF5PW
	3v2w/qGiNSrkfNXI5uI9n3UbiEfi7yXQVIy2JbzDmxmSmA5TNVlmVc5CXxDiKqYg
	bqvljbQcXLZM6org5rJf+1gi4Qvfj6xhKW5wDZwphn19FVEaGYSDkfHSyY4/prLe
	tBZXcVcbLhFz6mrHAfkU2PCjrYeYSS9mGecuKkhdjG2u4oq6GzENf7shXvAD8G/6
	ASzy8Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3b80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:01:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ece5510b79so8370539e0c.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205714; x=1796810514; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=SSceBuRzJ33MlDK7DJMpXusKq1uVzXJUq+CGYYjXGhcv213um8NqKTeMXc0ogzbHYz
         KhC42N1m5RT08XqjGK/qTjR/APwqoS7LzBQXkIwnjFnqRanc/5L8MJe278wiLdtTMEeQ
         VZYZxHjL++d6milJta0AmIIgbJLOaNEfeK5KNdNPa6zmOK0mqtzGvX8TTg33CL+9sLFo
         nUKiOGVlIQtzUcfRUR+XFl8PAtfikRE/D8KQb3fZOf1orNZAs9HQykzeac5gWS3EIHBc
         x1YMmZy+105bWfX0aJDRui3Zo9UyJwsJldQIpaHYRWzNcMLvQ3jQhr1Gf9Tjvgoq2wiR
         k8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205714; x=1796810514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG/g5D3WKd1t1OsZdnOKJH4Iko1nvoR7i3wnrpHSCNg=;
        b=R97PRuHBneKeiZQWHVt94OdlaUpoaLNLZFquPoUpPjve3weeLxsxh4P8lIdfq5No58
         hYLPbbLBj6xs3knpsBdKjBRtHdHid9yPw79v82IcynjYC8AgqdYcDorwccIkx4D8j0Ds
         Dp6arImSvQsQ/50W4Ke2IJkEhqE/uzTC4cZAp28OPx6mqHWdwdN4rwey/sHXT94dUxc1
         WnUW+YbRW1bTnk8Zp6J/UqfA5x5VF9pK1Va/z6hkqfahPlvBIlJQlkjzja4X2gjC0C2a
         bQXh0m1BygeUJiaQDw1EA88evCZcSYeJSk9J3h0xFRJXH1q0SgzOep9kFCsdkn90BKPh
         5+5g==
X-Gm-Message-State: APuU4Z8yrf1Zzimk5M0H0MK1aPcTtaqWkC8XSWxHLPs6rEinZXzEr/lz
	RZbqy52HE6p4JC1ttOQ4+PkuJU/C193mq89v2US9PF8IRyoHE5JidsJq4spa6uVo0ospYHulFBe
	DMItTHK1WkzvRz1aRCf6roAfKt9zHcHyiiL6aI98luWYi038oEKK6t8niunE2+mFbRqQc
X-Gm-Gg: AZFdTZdf6J1F9rIgjLjpOhGWyV5vV5z3EnhSZNd0RWeij2pjxK4F5wpB/QmHJC0VHVs
	fcBHwBIuoDARB3e8aRwCIpfXXhV1URHauwlz4j3BVZaKSsWUxWIcPgDnJGyoj0cEOSo/gZShHeW
	3aWnbAqNQH3v0ZH371Hg5M3gG87eHxbrqfyJcuprZjg6c2/h/jCr5xrzf+5CW5v4l3+avBG+Lnx
	DuXXr3TTfvSSnf9E4GECVVkMcSjGWQqeqhl+uokzHry4I5Mm3JIOfh5exeUojAaSmx+dLUiUlXW
	Ayris6OGvgS8ZsA36wfmwoKn0JRTZnqgxwtP71yAPYotnUS/YZB86SfO9uWJFpAri8+iOYL5h/T
	vK/JSp/Qh2nTS//UWr3wJbVvKxYLs/fMK01ChacUhghlWuMbiQKlWXZe6F4/y9Cf+IqTBNLLG/y
	NqqLDUKi8tP6lFmJosvZvnY5He5g08etDrlXcAN4+cVA==
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936629e0c.13.1796205714066;
        Wed, 02 Dec 2026 02:01:54 -0800 (PST)
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id 71dfb90a1353d-5ee8af4fbdfmr24936574e0c.13.1796205713333;
        Wed, 02 Dec 2026 02:01:53 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:46 +0800
Subject: [PATCH v8 14/23] arm64: dts: qcom: sm8750: Add CCI definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-14-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=7737;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=u2qOSW/HlokMmjimTqLkLdjUGEQyiJIrEHfuzMCubsc=;
 b=1GOhVfP0bY5Y6K92Nt8w2Tb4OMD91EQ6Hy8jG/dkDwKOJZMSJDEttmCQO1sQCDDAjC7kWK+UM
 FwdUcSn3J47CTyMJ8eZZJaW6MueBfufxQFdmkuQRj9d02NwTiMADQgK
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fec93 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mNor4viNe7XhxCYyJL4A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: ba5dn9tdj7b9Cv3dL6cW0uDAa5GGZPvW
X-Proofpoint-ORIG-GUID: ba5dn9tdj7b9Cv3dL6cW0uDAa5GGZPvW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX959ZDyn6Zv/b
 zSf3IwSmwgvMeT9nQYWO790Mx9I5WtrOSHFzsIgyKOP0IWxlm1eU84+Tzad/2TARxwChbHP+pcW
 +O2ZXSZTe0t7YqZtvgWrOW9mySzG/I0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6cANRpsgtO57
 dYblL+pAn8e7EMrthHuJDp7eq0ZnJyolxfkcTPPmLVs8o9lRGifLtiatiN335WWCTGiB2cziSSb
 yhwmCs/V1IJ7rht2wemmDIH5lhsSWpSg6NgFET6gYt/oT6n01CoFrw79k462wuk9vYTPSDRTHxm
 GChlIUGKEhBaAq1QMsmkaeHSCJ4E1HlWIfxnozcRGvQzz0TJEkrLRAOw9j+nTrb+j9XkAFv2KlL
 SEOPJCP4vzwcU1EU6L9NSUebIWVUuxXxgON4Zw8FzmYtzhvJiW4HHpmqA1Eho42Ux8aFwQ4hpoS
 9UoYRQhRfGT2jLssdltaOIFd47r/Gn2a97jeWFmL4zLf5ABJIaM+JkiyHoCGyp6gI0eWtHTE0e1
 fC3GypPMdo0xIeYdMII314MIrRKM2DcVXwBLZf+UFd4oafSoYYVfTsAgiX/40WMNsbkaRa6GW9Y
 Djjj9jaiI6glkIz54wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100201_256380_5D3A7055 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 has three Camera Control Interface (CCI) controllers, each with two
I2C hosts. Add the CCI nodes and their pinctrl states.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 303 +++++++++++++++++++++++++++++++++++
 1 file changed, 303 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index c89407efa814afb4516ce352a34752ee46249c0b..91358e5d1406144b762176e584d14ab56bddc8a4 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3517,6 +3517,117 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@ac7b000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7b000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 426 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac7c000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7c000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 427 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@ac7d000 {
+			compatible = "qcom,sm8750-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac7d000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 428 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default &cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep &cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@ada9000 {
 			compatible = "qcom,sm8750-csi2-phy", "qcom,kaanapali-csi2-phy";
 			reg = <0x0 0x0ada9000 0x0 0x2000>;
@@ -4317,6 +4428,198 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio113";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio114";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio115";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio116";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio117";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio118";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio111";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio164";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				sda-pins {
+					pins = "gpio112";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio153";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				sda-pins {
+					pins = "gpio119";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio120";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
