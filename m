Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2806606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CggNkXtP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R22X3gwA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejj4e5PC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7R/bCMsb7Pm3Y4kdyb+qKHs/hso5pMpzQqXngC+dvn4=; b=CggNkXtPPouXuLyA7rOOCgA0Mk
	LwlvygMrbmgWNrRGVD9gtePPKMF2IGC0EZvAcCAiU4KXdJ0X9BCPq+hji0zDTsXCFcuqExl3Ckkiy
	ZEn2QwZQGJgUK6sf4f3WzY5Q6Sij3ewpOerpDbcWUq5A08Nc1LTR/GHEr59v8TkeaQ/X5m8SoGu6/
	Xa9LaQbE63MZbwsx0e8tLyTS1fy+tGgP4LS2AeWsmBtAhrZ0SF3RUPu3PwRFdg/UDMG2ww9XJSSs2
	630XuxHGZ+QtYxi4ZkZdWBgv4KqLjRxOn0IBNEk5th71g6vrSLIRXIteknD4jPZlOymRZV2/HdeVm
	UIVnGj5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvay-0000000A9Sv-2Xbd;
	Tue, 22 Dec 2026 08:51:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvav-0000000A9Rj-2pd5
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:42 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V6Xm2818398
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=; b=R22X3gwAUySE0Jsk
	WLKp3zbvK9x05A6Ol+BzIs684jGa78ey+ic3Q985W/TlQIcCgY949YbhYy+sIQKm
	ggyHyXG/kokVsOORAiKQ9/ib+DXxdif83ullCMcZqT7BI0FiCwJ/JikDQYIMeLU6
	RNUF5aCcJQQkC5bKBorvWY/RbiwKpK8JgVSfxksfhCrOMb+26aFZc9ctwgtJCpIL
	B56JEePwR/DR5C7WvU1gB0RySz6cLOZeVyvKedMFY7wqWw40SDGDjmY/Mu/YxXoy
	ug/q9zyB8aPVjoAjoyYK+yYVreHCwlTatL099HqAf3meI3C+lUh7RjJTv22CUanV
	mI/VbQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec4d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso860486b3a.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 00:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929499; x=1798534299; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=ejj4e5PCCZZifaTndxntfso0pOec/9gziTexmW/1SY/a+ftnwweQgEPK0StCmv/bfk
         yWT/wqWyfa2FZhOLYvsSoTHrvZtJPpLpfvgK3Macwpi+EXUryfidxgPjm7WN13b3K7cZ
         Wlu3exJyzOhTipoj0RNcZRb6D/F3quafb0DQpMoumfckPIBCS/LYxxuif2QFtWp2ULyi
         BhW9DivvBVsqZLvNUA1gAbhh9dn0BUbkiom+yiLs27Ao6MaI1SsM8t4XtWwXrBcvQFdz
         osFf8Qj5zVvpIEqQRYxBToXYL2+e1jGI8HlAaQD9xGEmYzmvDEmVCtVlVDMj1fdra/Yb
         wTDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929499; x=1798534299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWhsNwQBX0dGY9CBEVN+9o0FxfS4qf0dSoepadYw0kY=;
        b=HFWtiVcWf1i6XTAk2ET2qMxFBiS87RqcrRmAMO07qv4OWu7DSkSL4CTbLm/39Sx0oA
         QK3mirsFv6OMHw/X+8N8AHGjE1yiKTIqy9EA1M6HzM3Zb2n8cJtYoiljGXchyrTbdNJ2
         bV9C/duI9/WQSD0gpua6ImgqR3GY+QvmDnpBCYx8zLPdsRuXnVUqEfpscKktLXis7/DD
         5VXnko802Wk0lVoRlafwkJufkPjZfZhlvGs90aL6YDcR75r/qxVmSlDMow/PRkyWCf5D
         v+pOzLuHf3zkc693/ypX93KjH6cF7mdOtw8U7sg4KvD1mRg9zdhXcNv3AOKUc6ZAgher
         toMg==
X-Forwarded-Encrypted: i=1; AL+hErGlKGjR/O61IxsAk646NUwRNQLqfiZdevqvrQNCti6BSmaT6RTki16/0eUi8XCeCvOeQuOzLymQm1I=@lists.infradead.org
X-Gm-Message-State: AB4q+uGg6SM2DaNxwjvgGog2B+v8SJaNym9b1xOAf8005ib41TPIBgmj
	uhhqb8FHztrfAE8YPLTzOik2f2IbAzhEBa6gOlEWnWQSn3kBWU3gYyysJq+yesaKzseO4ObgCC9
	SAiL2vqORVHTCpU8E+zvDCSUudnDuIwC1BnTsUkdqscngY7g+qCL6Ff9stw3BxEQKB+CV
X-Gm-Gg: AZFdTZeBhin3GGeIr+8Ef3bGF+wYAiTIWdvw4P6fWIeReoV8oU81rzZdWWKtyfevZFp
	gtpRbtsN+9Dyt9HjLdlwCBjl93dGY8ZyBHLeCtJWl5EDYt3hErfqA3huhJiwwMg7T5FbH99bPg5
	lgNvf6gKNx/sZqh5tTIDJMKsxXShrwA7a3vHaRNCFXF0sck8g42W6D2tBbwqdyR/SA6U3KSr2Fj
	DkXHtdRxRAuiIedpAd/n7caoUdaTyVYovV+wejJSyLyz5ZgEE5sa72Y7V0Q+TmD/ezhoePjkABB
	0KFP6jJ7ohgopzuM225YPT+N5LmcbUK5pA6oQWB61hP9Z9rAX5H7HYC7XH6d8E/N/uR7kszr/BI
	2wQ6c1PJzVZH4ZLu/CMF2ezyO1RKCQyx+AQYcQbRJfJtTnTTKrQJ0WJR/YHby/fu2ei58El7+Ef
	mkNfgWCPu+2j2V+IhBDjCkqzF0
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875946b3a.25.1797929499441;
        Tue, 22 Dec 2026 00:51:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr875927b3a.25.1797929498909;
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:38 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:19 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: nord: Add vdda-qref supply to PCIe
 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1448;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=TeLNfr2MbdXbtWTnBDy6u/8F82Xc2rryZZjFJmbqKNU=;
 b=YmfjsosD45gI1qOXX11t1AKef20PG6NnqiuaXeHECWRq6LzjoqWZ4wj+BfWXuf+aURw2ULM8w
 g/OMe6D+CUMBAqw5lpdFW75Z2S44JWJXSByaPatcj/sooFoTax8IvC8
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-ORIG-GUID: NcMxWGfRKwzbnhHpogTOOgk7GgJjiME8
X-Proofpoint-GUID: NcMxWGfRKwzbnhHpogTOOgk7GgJjiME8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX1gDEVS5EJmKN
 FO593dVpTeBJ4Bfo0ZKaYpjnGjIFsPNtR2d2DWBSAGCEtDLHhjgm2+PUl+4qO6n7GFMYIvMW6As
 +73ihIy2GwwqsQEfHxmHLVgT0tDfwrKh8u7Bq6ndwrvgOgwJzovEAbw/YX3dZ1GG6DWr0itvF5c
 C+iWkVc/6nJLjVlrKci08Y9Eigtv51azGIJ/zAUoF1yLHhJj2zoJiIFmXej1YolctmO7zCahEb2
 KWITl4sl8IB8IEBnW9mdq94FKj75OCcOErrdxOTVIF2Zu9NhAQbGW8+SIp6dz3NMRWlvyht+r97
 wsYZTXDHUf6ctm8cCcyhwcabE+2QOjbKNTrR9qoL/7cLBE3n42h4x9TohvHj+dwo5Q3YY6odsB4
 x/UJPQ9hyMAVASDQwyzB/tpYSCXMNhr6CS4VBB1XfJTqdZVH06Asfcyq52ThJPPqxIqY8VlP/X4
 mjz0jQ5I4VIf7lKe+Vw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a3a1c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hTN1O8pZ8yxOeXiBAugA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX8YB10nGoKBNm
 enpwlQ1n3UWapFaRAJ0yvy9WDdlcDzc0q1ndrmuFwOo6ybKJXm79nVBVFiGZckk2dhlbGoe3tgT
 vWMCJOSh3d8NAbxr81GGyZBWjf42YPk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005141_832210_E8FC390C 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCIe PHY on the Nord RRD and Ride embedded boards does not describe
the supply of the QREF block that generates the PCIe reference clock, so
the driver cannot vote for it.

Add the vdda-qref supply to the PHY node, fed from vreg_l2e_0p9 like the
PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts           | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..2cc20ff58321 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -631,6 +631,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..d5dac8f3f864 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -642,6 +642,7 @@ &pcie_phy {
 	vdda-pll-b-supply = <&vreg_l2e_0p9>;
 	vdda-pll-c-supply = <&vreg_l2e_0p9>;
 	vdda-pll-d-supply = <&vreg_l2e_0p9>;
+	vdda-qref-supply = <&vreg_l2e_0p9>;
 
 	status = "okay";
 };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
