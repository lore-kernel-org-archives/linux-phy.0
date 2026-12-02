Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B5F606A325
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smwudv1y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxassO5R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RSlJ5AQqzrqf0w3/wNcwEgoWWG9lYyX4OczqmoABk7o=; b=smwudv1yJs30c67QBsbsJJV8MH
	yq2lN5MA5ti2Q0oHe0GjJiU4udpBaLPw80+TsxU5ap/IWPdB7oIdJvlB1aYqzL7VwLcOe/3YOZjbW
	tjjU2TU2+NvT9qGxv8Yi+Fcim4/FwYdXU07Hp27341kcQkZqt6NYnCdXei3wcD4fYQzSAUe+aMYEy
	7gqQzb5jURgGlj8yd7hj9vOBG30yAQtnL5H2a8dbACzdtQSD1bLUbjECtqPWd+3FNKhhw29rUI1Qe
	0Wdjo3fA0xkW0isFSltKwL+52GNnRoYDO24KYJO6OVC9SRmHbxEp0lTVcNWYTASWlJy47riLjXQK1
	nsg7C2rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAj-0000000Azrf-2zLx;
	Wed, 02 Dec 2026 10:02:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAh-0000000AzqY-1Ggw
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:44 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJVl672431
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=; b=hj43zCJgHB7kC8tJ
	KrGmQFSRy4tP6B78CKxVdQgbW0DYUF/wHQvG2QRXFfNYEtpS0V0EONGydzmKeVJe
	fSMUmJzGXU6RLoXZEqJTJ1MhDoj8OFIDaEZCPl8Qeb0pfaENfrZcKItVgaqMwFpe
	ity1zFP1xl4ir1FY787zBQOoyVV5fKB3kf1Q13vJoM4IfFjsznbzIjcFJPWsDbxs
	2h1MqntyDuWVEmhinV49BOJ+RjpuC/wzxXITUbKCwRlTHRwQzWTGkbYA4rzu//Ne
	WlqfP9aqVKdsk6240FrVEJYD9VhN5CWJSP7IIuGwrbZN/fzOuqIftkw3Iw8cDkYt
	d8cSQg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ykq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92179251e32so133620526d6.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205761; x=1796810561; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=WxassO5R5h3OTx3TcbotxN54K4+9syB3iOmdZjdpnDgwSseZQTfi4Yl4CSM+cZAc2S
         AuQStQ8HQne9kGNkNXlqXhwgGLqsrs9ZHYJ9xqVR7IjOqu72XNirwfSSVDKK/janDjbJ
         YV6RvZ19Kdh7nUM4Cq2fH5+p5G7SoCbSN21AaarvqPfU7sgqSN/8na2d6fVuxq3xbX/Y
         yBFM0rLhabH2ur8NKU4Py8m+WociiRs+edng+2yed7W3d2AcskQXToeySoHbaqimFu9Z
         1rzxYOGvptZJGNiYgOq/oQUvxP8tftV3ChMXN8PpJ2AQhYcnEbZt5tWMQsiTqbScLEIe
         747g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205761; x=1796810561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=AHZXCFtlL5kN50MAGS5kz854sDUT11YSELy+GTioYozRMeHuGtTvw3P0yUhuI8VQqS
         q5rkSYza6QjyA0vY5YVZ/fegaQPcnXDiOW0pouAmrFUUAR/MaP4E02GhSCEUpf5rYBKr
         x7wJteQsR3Go1Nn2Ov7Zme44zMz144YITfUWMW4QTqAZ9L8qZ9eXhaoAWJ+QTArRFSyA
         pT2nF/kagQzmRWK+5Ml4VdLbQauVoL59Q/lT/1MgauE9OzXpR3MWa7Zf77uc8naKuGIf
         SRYhoItO7UodBY4ZCDItJSAA9aooEVW+VMXWIZqowyuu5U2ZY9utLWoOdub8AXqXZBEe
         5wcw==
X-Gm-Message-State: APuU4Z9l69FR2RKN0O833CgEp2XdChMvS0n9rC5RkU2dZ89D6DinG+/x
	U5aDH2dYwNKtrVogMCW0vFmtd7l4/u9DHtxnyRAaXpOUfbYE8CH4ipziYJFZFc8Oj7ItgPRc8gc
	fSydAcZ/3zELYOa7NM9oU763kH4TyTeK4qU+MyiTzDKWZi7ao4pi8wA1a8ijOeLedpcLH
X-Gm-Gg: AZFdTZfit5SjVwOW9DNOiTiTbNzNv356oTxymE3sk4WO//gwX+Zm1ptkwpnsvHwb7bP
	sqd687O+rd+M/QHg2nFWpHRB+tCunVkqmZDyjoXnaiuKeVBwBPN5cwsJu52v07tSSIqv706JceU
	erN2ciYIuCP1BqkjkqjvO2AoIc7QnZdEnLw40a0lxxseQc/54ebEtwVXWdf1yjyBsmOaGZBI6IQ
	sWb2jSq4lspbAHdxvlyXxwFuWk1HRdHUXDtxNc8i7vRdFHo/IPUGuL+YK/04jvUgbqXHrdA3CEE
	lohvKJfB3OwhKnDVfxG0KWkgnOyW7Uu3kaoci70iEZHUswj4Uhy4Jcj//8ilBYw1mph4ueIGrJV
	Mku4M2+0UVDODn8fP/fTVrWE8odk3DrD2tAVZYllLsFj1GUKvgLHNI9wDkjF18aqAxvPw1YxHml
	eqmY9XzJA/KaI5N0A3YXFP2SncRMONp4ACVQuYl6tR3w==
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251451716d6.38.1796205760742;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251450976d6.38.1796205760165;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:39 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:52 +0800
Subject: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1625;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=3UIIdmKQBGhTdqlb32xA/DtXGU+muInw96xmbhDFEKE=;
 b=AjyDNuGkcKTQBniZBIW565JFOVG5Fn0o+mAaDrm9mWeey939uxDQGFHXrfRgvsgk84t89I46/
 x/mi9e3p9hvAFkV3pQwnqFMzSZLYJKjqxth0V85pUqdPj/5+tIXMYA3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+y6vofh8E8A8
 PrEf092z/8gNlv9aPGKZEvtYvLVWEMNK1tMdGMiGKTRtzg1U9hLUj5AaaLuX3KYyn6Z2tXoAXu/
 v5KDecPV3hike2ZQmROXdbVUAQTSk08=
X-Proofpoint-ORIG-GUID: Ua9bTtBHzz_ox4QqbAEgPD74-acgjXQc
X-Proofpoint-GUID: Ua9bTtBHzz_ox4QqbAEgPD74-acgjXQc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9l9y+oscrUJe
 54XRzO3Jq3UxBuCIBYaxh4FPkG+UqTpAIaJAXIHTgf0JVniJppuKE2Mz74F3Rmh1pFfANDSO7PM
 VuEgEDP2DXp1uYP1latJ6hvjuxHUk70Q1TKXQiRu9KKY8H97qloFVLwvryzv8WFBlX4FgeqR0X0
 MeM8d81bcPSI/dXl2bxFeV1wMtHoUxJU979kI89EDu1izuJCdSTufDTRNcTETVMTjcTfR5ylYY/
 +d/dcS7IC4I/4KeDakH3dCNWsdOYRASWvZHCDXhASwicRnu4j9eo4vJNi5ic0alxepEKwDtGz/2
 uxN+0PnLOzvOv8kuvPx03/0X7lJcmPyxU8lz4mMUNBmYwTDg0oZPj/OUynTw2FTAy2N2d6k/2N5
 a5RWL0jCxqlFQKVC3vrLRnBxiJJR9xgjzibXZzrMJXGcWtfPutLLN1ge70qkVBTb9m7EvoApfXQ
 ftYjlJCRNTWgAINh6eA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fecc2 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LM6Kg1mColL0LhShjW8A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020243_470562_923F5E05 
X-CRM114-Status: GOOD (  11.20  )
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

Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
Eliza so camera sensor nodes can select the MCLK pin functions when
enabled.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio65";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio66";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio67";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio68";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio69";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio70";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
