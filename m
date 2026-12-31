Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476CE606A684
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gsorene2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU2zPps5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SLJslJHEtF+Gy2YDw6k11+mKYmTrohjZljO8CVkr17A=; b=Gsorene27cEJe5H6glr6JwSR1J
	XHx3pYL4O4i2QIjFvv6Fmg1FxxepKemov3wRy9fZtglxje7fCqbYoXIkLIeu//cD1OLVcmdxOW6jP
	Ss3HBmb7jWi/6JW/6f4DgiL3OXhqiheLM52ZWk+iOxbbGomqUrwIBDjrFBGVynUX2OTyMSL01W6VB
	broLJjMfWuysmROGzou/KK7PblFSpGsbI6gUJ40N8Xs9LRh6OkBlmOVmJBvdJzGX1OK2qFTdh2v/5
	6APYAVwGQc7uD3MNWrORygaYvxuhm+2dA0hRDtQ2LqwNa3cf90SEkn7cisXyjVTM9+4D78XM5em53
	YesgCKZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgg-000000078Gr-01Aq;
	Thu, 31 Dec 2026 09:43:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgU-000000078Af-104K
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ACC9761917;
	Thu, 31 Dec 2026 09:42:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710177;
	b=TI3VAd27gt443+GQjBwaUrUVkFj9CflB9mKp70kdeJof5c2n2W8NwBlkaWBa2yXc0cEg
	 b54rH2SU+vYVyY1MPlXx7OhVg7b0rHXWIItgh/O5DP/lqlRlDsLX4UHWFoB2sUcRVFRe6
	 XLdoHrqI+rNdGT937Nj06J3zuNcSBizU9ukHFQ7cgevtB5JM9r7loilbi8LA48i5G4mF5
	 7ITxmkUMXx1pp7OfL1PwYRNAaXOGkpRC6k7fJdQyGuYjF9oBAjgRSu58nimNI12Qq29qQ
	 lovP5GkVUPAnC6Kh2E98GgxOfIjdbWVbyhqh7f984xdUD6+NM05dUVtk/g83D0seHcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9YBhkwxw+9x6iMNUnGhMqglMHSH7L8n+47+295VwbnY=;
	b=DXjvVR5jl5Ua08iU1JO1sFQRLATljl1VBkrnvgGNy6ITs60S6w22mDlSJ7H8H7mIQIEj
	 jTT2lPTY5bYHguhi7stq9lfZzJRlqZGxE78HHAnMDhOi33NH8L2dH/IfozDU32ge1lKXw
	 pjOzpX3mF8LDRRTfQ22gAqAQiIHVi9YpWi3HRXHZDV56FL1e2OWRL5wRswtwF5TRjq1OX
	 GoT2B9GmH3aazLayJ32wQB4EAnZQqZ2+KMvHfmufy43XZS1j2T0s18TTwOQJJ0yx6LptA
	 xTykp0NGVDag0OdbDQT6NU7llhssxXl1yquOJNk1oUFSg1XpvSR0vrxj3XwvDtgI8KQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 374991F00AED;
	Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710177;
	bh=9YBhkwxw+9x6iMNUnGhMqglMHSH7L8n+47+295VwbnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MU2zPps5YZQmfJMKPF+dKi8i0lxM6qFp4ydTYTQMn9kUBckZxrHKxAQd1mDkyK0fs
	 T9Ipj+DHa1E7hAsVsjZzAcUA6KtK5Tj4PYwecoE+w0kaZMYvzz6Q8TUVYzPN2JQhWA
	 mGGxEtXbgM7HU018oWymQ6+4X6ObGdsFJ+iYlxs+UlIo22jScJy80g0Flz+cn3n0F/
	 +0pfP8vc3Vxx6c2xD0stGiMN+z334K4d1Ao+kDLJP6eOPxIvhU670tMGMt9YM7BN9b
	 OnkRPotZcIixssXW1LrtG9nVUcibv+HNhyQYEY09h9ly6yJsP6mKlid03QoaSz9R/q
	 Pd4uHXAHkoRpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B636E58E4D;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:53 +0400
Subject: [PATCH v5 13/13] arm64: dts: qcom: ipq5018-rdp432-c2: Enable USB
 Super-Speed PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1184;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=CrKnifkZDurS6OkzeK5u09Yd4qMJeuhJLDI3X4Pls5M=;
 b=VqD06/BTf+srmC7/zCljb3oMkJp6mWImwrCRKz6RkIUi/1FQGW2/UZPgL4qKAV4s2jJOEfnKI
 FZjD+GRrHmLBcBybYNSKJcWOX7BDxFG6s6ReVhHozZHNP5ZGl63Wk+K
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: george.moussalem@outlook.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Moussalem <george.moussalem@outlook.com>

Add the 5V supply regulator and enable USB Super-Speed PHY support.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
index 1c1006ec50ca..451a07031d63 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
@@ -22,6 +22,14 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	regulator_fixed_5p0: regulator-s0500 {
+		compatible = "regulator-fixed";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-name = "fixed_5p0";
+		gpios = <&tlmm 24 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &blsp1_uart1 {
@@ -129,6 +137,12 @@ &usbphy0 {
 	status = "okay";
 };
 
+&usbphy1 {
+	vdd-supply = <&regulator_fixed_5p0>;
+
+	status = "okay";
+};
+
 &xo_board_clk {
 	clock-div = <4>;
 	clock-mult = <1>;

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
