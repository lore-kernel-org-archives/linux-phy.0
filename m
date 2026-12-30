Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550E6606A335
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 08:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=seSSaCdv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sijpiOUjwsM1X8pFxWI6h/SnbpnOoOIEc5Ka/UhkpQo=; b=seSSaCdvoTYPcumgkfXUJcss6T
	gQRj3PHPCG1y1yTyVqQLHNutRgzlHnUjecokQpye++rb2NAT8tmLc1qfQojNMfGHmiXQ7G9kQtqQO
	W0qM3BpTwGwjDrbLKlo2CMgkKTt8Uaw9woNrgFeIRIOhjziE9TDNUeA3hDb4/FJYrx2wWVts0rHcu
	o5oZ9UUNRD5bzWrLNyY1LAKm3vZsxMAiNNaAi3xf2KI0BH/DPBO2rn0k7zuPh+vTYreqE4ub9/nKF
	ZQshGq7dllshTupWr6dfo3fdV+dxgRr/5YsSTwPGj3DF3eFWB7ma/Ow571MtZ7tgarRtzvrdchi1a
	7RHQak6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiobt-00000005AwN-0MVB;
	Wed, 30 Dec 2026 08:00:37 +0000
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiobq-00000005Auj-2CIJ
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 08:00:36 +0000
X-QQ-mid: zesmtpip3t1798617595tdefdf690
X-QQ-Originating-IP: UPa3VeIPKeOuxfpFjK0CY0PTfFKkxDxy7/HCtReh3g0=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17600683589370907971
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 15:59:44 +0800
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF
 supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4770; i=sophon@radxa.com;
 h=from:subject:message-id; bh=o/V80VibQAHj3GqWqdmnUPYH03mch4/aFqkhzVrZ7Q4=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz+/5lvBUFHKwXBtfpvkCel5fp1Mgs+FZ2d/+7JuR
 VPDuZWBHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbi7MDIsLulw+6xy+ng+3vO
 3PafWlkZEHlTxiiA6d8viY3b36+bL8DIcG/newmPp9N91b8/tpi9qDaUO7LI77yaBHOx/7+H2/9
 nsQAA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NvWYEgjCCjcVfqNKr0h2G2vIc2KFva/vPLb1rH0LFZpZ6fBxAUposc3T
	sWJyWAPE2wW+uiZV1OCSiN3MxhA50ehSbWa4c+V5kTHVJ2dO87OmyF+PlAnBL9c6rNss/PO
	41cFNm33DYGEvibN3CryLwBBaNVosoWg3ixQ2NXvTiTvYSyU0ix9s+boWdfwXQj7btvhCui
	iO+lFc4XDCwQnrUyhaIiZ7yNtu0w0QXIdCAMiWLTQnXfTyogvJU92S7A8GRAMEYcRpyKrYu
	1iNxTtB2JFGdDs8t1juvU7UI5DzROcHMMgPs++1Zcqk+Bhx9oixJ1xAJ6i2p6xirfNqTFqy
	jh2ZD1LJ/9tqmRtZuUCDnnbmBEaj46bzBzvFV504sPQqeZqXIrn6of489nYuLb9uLqyY3Fs
	E1l70zrFKwp4cUjAxuwvWWxYbl9BdIZRT40HpHxA1NHBEitpeK0ElU7RWXPbbk9r3eUAGAi
	SEDIdkitJfmle7sVVdGplU4umNxHZspwBGQTwXqXBU12M+80T53h5wSBB6/sy9xozXhltUm
	fgtmv26dPBa21hoDiK5ROOqbZsRm66OE5eipigwr2McyELNbMdgMIHF1Cjd3U2n6nXPV7Gl
	09IdP0JTPDJgeIlgci9neYmxDtAcYzlT7WyF4yV/PIKwRvnzasIfLtLFvytmiJ3PsdYhNk7
	Yfsf+IArWomawaDCUIeAPFhaDTWRzzL/+q8Kh5+O1dTyBuvBNYEGFpI4mbKJ7+/Hzc1DGAu
	W2swK9pGCuvrNDnNYrpGWIMqPvmKrGc8yJNVx8YBzmJYcy8YTJyl3eeiIGB2PUmRC3nspNf
	u3Q/cfskHEJ/IPMOO1ZT5g61YcQpnDgF0x5UVwTKKOFN6t8E0UE4lwYtmQMcblDmgJE63oM
	KaX/LOV17hW15+UYVgtfeQD8OknhICo9MD7IPSOvapdPsgT3He2KYQT4zUsjl2nwfGOxkPO
	xIqD9AeAUYEbwKV+tCkkN4amo5DQiDSdnWLkfhyNNNzMUlkfTyFm760b57tSo91QUV0u5wY
	zeRFOyi2LLQD+IHaAeHYM9JEM6iU4=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_000034_846772_DFDBFF8D 
X-CRM114-Status: UNSURE (   9.44  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

The SC8280XP PCIe PHY reference clocks pass through the QREF/refgen
blocks, which on these boards are powered by VREG_L9D. This supply is
voted for every PCIe instance by the Windows firmware, but is not
described in the devicetree, so it is only enabled as a side effect of
the USB0 PHYs, which share the same rail.

When USB0 is shut down before the PCIe controllers on reboot, VREG_L9D
is switched off and a PCIe link that is idle in ASPM L1.2 can no longer
exit it, resulting in completion timeouts and fatal SErrors.

Describe VREG_L9D as the vdda-qref supply of the PCIe PHYs.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp-crd.dts                  | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts       | 2 ++
 arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts     | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts  | 2 ++
 5 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts b/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
index f0e19e3a2dfc..82d357ee5b3c 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
@@ -644,6 +644,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -665,6 +666,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -688,6 +690,7 @@ &pcie4 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts b/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
index 37d2cb3ddf0f..43b2572d0016 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
@@ -753,6 +753,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -796,6 +797,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts b/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
index 036b7338b56c..79015dc89694 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
@@ -957,6 +957,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -978,6 +979,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -1023,6 +1025,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
index 546e00e05edf..b6bdbe20b1d6 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
@@ -656,6 +656,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -677,6 +678,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -722,6 +724,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
index 8d2e62294f1b..5337ed83f621 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
@@ -638,6 +638,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l4d>;
 	vdda-pll-supply = <&vreg_l6d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -683,6 +684,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l4d>;
 	vdda-pll-supply = <&vreg_l6d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
