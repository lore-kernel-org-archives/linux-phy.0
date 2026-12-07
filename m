Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CDC606A33A
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gB8w5ksM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR6iHcKg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WXYqyFKL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5y6QJk06jIXelm0ycl1NGCo6GE2u/tralJieBFV5e58=; b=gB8w5ksM5W8fWcbqMezF9ov58j
	iJ15Yk0Z3jzDgnIBWbsDoahPbECpmZ4bPAGZ1cnnn3Dis0d5hM2J7fjnMDQxWUw3vYzM1ojhVKOIG
	9o5igwIA24arOnDQFLZa2I4pxBHy0T4YuKLkzUnAh9BgFMcCrltJ6/Yf4JQE5CbnL4W1JIRy9jSUP
	/0rGo3VjoWjQi+M1OCIBhel+QS1aXmg8M06V2rvmut5aWC34Rl4PBVfrsgLRqxRmTOsDFTuiYm9c+
	dZ3B0PdaTzuAH3yHd5aQz7g34qX/1/aBVzzcY2dkt+0tsoBXlE+GksQ6GAqSUTuVdW0n+zPmJWwvk
	GVp/T16w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqO-00000004dQS-1ing;
	Mon, 07 Dec 2026 05:00:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQq6-00000004dMb-2YX6
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:49 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746UbK671581
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=lR6iHcKgun9U/pQm
	NX0/a2eDppQ3bT+t0VFXrud6dQy5rqvSyO+1BDO8DSzJgHaUPRXEkw+zi+qsv5Ag
	OT1dzjMrj4cUosLyrumsvQSyhaKPLprDskvQtEfQ3R0aAv5K5c5UHYQ/PavZngeC
	lG4Mca6EBYuo215FAA1FKsZgUaMdtrfxkWkpwcbuAc55MNpTGx05VpZLhQI3b0PO
	7glVN77FNd4NkRWKv8nJf9JQyrUEB1JnFK970cyQTr5sz2JvyDLTMBTVKG+SsUvx
	F8Z/4i37c0xF4/G+wjifvMs78OcubLsSuBhlxtKJAILahfaH+rxDshqmeW4Hfpfw
	G0I9vQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso2750213a91.2
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=WXYqyFKLhsYdpud9fd9DeC9bY7WB46/or8uZwt8i8F6JUmQoFFHbKbORGpC3MSNQPn
         /fXNnEs+HN4AA4/syDkcqnOgvSheJTMp4CZcsAH74OEiFJgVNIvXuMVsO9bbjsdDWwbA
         TG37xDbimu2DOfeGwMemlH+q491PccDmyKJbWEywfUj7wxcaMpM7cgkMNH4Tqo0IwJoO
         vT1s2h3LHjIRcqCVUVhLYfyaWJp+zSolOTTw8tcTcUWYxWw14SfCgR4uPfvw3qRzsiKU
         P8nyIeE/boJh7rqSackIfNxBl5nAemPo5ZUihqbzluZZYv2alpNW39LMKabhCnkHyNr5
         pOfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=mqgmrYtjSze5Aa6FYRkjbQ2ou28SOjq2PRBaw+KBJkVzv8nhWLOQqGbbFHZPr6/jbn
         TZYjKo0PkGQcypMJNXyn+3kHtdAmGdDpAODS+dRb8CzZi9rpJSVgkxIjlpGb5zL2e84x
         HlIcovDWGSq64PkxcnNPoDOPgZwHan2eSGOyty9S1m3ip1ej1p441KsyHEDzhdEt+qqr
         lOADSRgaLhL/PnkQDppJ1CLkadkpLDiGifiGm0QHewaTU7lIrDngCcnXp2yji42TKYym
         iTV9hS1J+Sh9YMzaw86+kQ+rY9Z4Dkb/S2+PRbt9BajxYwAGa4n6yGFKhW0yOksBDPpf
         B2GA==
X-Forwarded-Encrypted: i=1; AL+hErH2Fj7xUvABCEhf20E8J1T2FjFzNw8L2SHlEDjp/ni3ujHFFfTgxQUyunh93Rcf8q9jNR39FCuFBXk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFOi/o6NYcSc69KfVGIenSL45hDhfzgq4PV/URz673oAASqlDSX
	N0yhKAsizMAWAS8kTE7kmDUAJGjIecm/wwAlNKdpAar/mGPhEV7zHUubSVsPwZRWghamQEFpJ2w
	Ld1f8ch1PjMjXgr0cDiKdmxXzw3NEX03spue4K774RqKnhf537rOXlicSoyO1fuhM+XLx
X-Gm-Gg: AZFdTZensfiFWmzb3bZr+pHo36o2ZZwSGSY57qy+sa9iTIxwQ1TWvaKbuAzfJaYcRhV
	1a/42Yp6Uh+P3CX0D31oeSLlfqGhI8zfiKYA0Xm3rxr4YIfeoF9UH+TDaVSs48O0BSU3Ah/SvO1
	8t/busmTYdRwWAuxGKv6VKlwT5rNz55hnVO2MFqWQDsXXYwqiSDnk+QV1PrFclj4AKDXLB1PYTB
	yrEM/e8XAoiWy36RIejzyruVkcmTYV80Gz0P0KiYyQV/2AQKi0OQmZxx5GSDv6gOFMxYIYVxxHC
	7uF1j/ZEm89SU2fhC56m6nLQlhZSyYKf6+QbnCgMCgcFpowIiH3RTbgsqXtgK+/w+lA4jCD9wvS
	kHkvyznYTmV/JCXTkysxGuEvOaFVduHvrk2iLecXmFUOQA9rmeJmidM0RqV28XMLjD7YkyGvQPC
	oiYY2dGLNh3knLEpTpkjjqZD72ZLdx
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753326a91.32.1796619636225;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr8753281a91.32.1796619635696;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5099509b3a.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:25 +0100
Subject: [PATCH v2 8/8] arm64: dts: qcom: eliza-evk: Add native HDMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-8-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1vrnTTtfgUMV6zz2BaXUHQcFIyctVF5cUDK
 H/6g9MRQDmJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bwAKCRDBN2bmhouD
 167gEACJc5JMmWGOlf9619aPlIaBZWGF9RMFvZMLP9A3w/zFod4PHbPBXrvls0bEadpGNrTAeMW
 /ogVv0S/Ch0du36wFl9TY/nZGxVoLo/J2r2ciOhINgWbt8p4y3I1XrNi5a8+vtywYrTxIzYTQhQ
 9FDT7x+hcpmbzozH8f97BYJ0dSorcgTD4SXOehbTwdo4vzWoZ/836z7cCIv5DIhY4F9CdBcO3RC
 3udZOE/6j2Uim3auSXre1co9ED74MDJlA4+VU27J6P0K1mgzjyLadYM43H//tr8CScaG7dEhu57
 ae8SNAbIRo4YMDeG50cBTihUwEa2cjRz6n9+t4TXMhISrOIX+LHOlepyUYLNaLapiSN1Bno0Alr
 g5zfUAmIUPYmnY0w/3x53OQ2nnGWTXmHdvxsiHZoZud0ae/KNUN5dPl42j9k9dxGv1svrzrHExa
 AYsd6+Ij2FerYr6xDDSH/cwYKrEnAorNrBpWrbMEHXTHe/OgqiRcaiBqxAPE4VtQU1OcB4c8Jo7
 lL1UIqwYw57Z7GiJOm6TsixoD538MV0cWwtejyJyr81wAoekcJ8tl/so50L0AOGqd19UqmBf4Ep
 3Th5Ol8BrtHn42vqTTCyCoOUPdxIV5JCBDvSvO/jWt2urlebhFuSbViQ3NZiYFJFYp4W68vYi+9
 vBEkMjF3ev1kNew==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4FZkD3ajc7UM
 ZVcsqOu7fA0MxY3aC45muzlE/DSQ2E52nINYpRhFc9uQ1ZjbMUS/m1oqYYhgqlj1WMF/563yrVP
 sW95R+Ph2ZNY6/sRkgyneIQ5NAHA6A8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX6FXgQPdqvxHi
 8C30DZ+lp6DE75FZFeH2KVOSzA8pIVmF3xVxe7QFpHR6z7rYuFSkHU7oXyDUAj9LLYswz/ANagh
 U6CuJLFXpNBL2VuKvsytzdHmZUhdW5CmYkTG66lSUJ99xNChH8KVK7f4+hA1LIkkjQ8kv/mK66Q
 5gWZCZ0HCN6XTUIYc+KanxwTxPfquwgq4E5ipmYr9jFi7JUOmpNK+/mF8R2EHVauKly2klFZ6D6
 cKwODezktYVcimbGCKpHbkPu3qNO9WfUIwY2naYfrPR6N8rPKsCD9xMFKSwq+BUGzJLW8MQLINW
 jyvAxywfIef+nUQBWA08NN230oU36PevLzeArfeRoyr3644xbz7vr/GUnQA4HXeKbSAkYTL2NK/
 WuOn6fMthcLGeFKxk8KaoQfrlHes79sgSw1NrFlb6t+X9vaX21kXKXSbtZjJQGHoXAfbSnHTQG3
 NoJy35HnfNI9KImjYlg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d74 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 7aOrB5gsJ2STC4kECcASzA-JKbTbepP3
X-Proofpoint-GUID: 7aOrB5gsJ2STC4kECcASzA-JKbTbepP3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210040_267399_B807E07B 
X-CRM114-Status: GOOD (  12.08  )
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

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
