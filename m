Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15A5606A6A9
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=afzwq0+F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckwRfBnd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z6cZ4BnkXr++mvD777Gv/lFONxsaH1w69TDtz2HId0w=; b=afzwq0+FdYgaaaF1mRlIpU1MZg
	zMMBMnbaRsZoNqFMTJ+y1XgB2guac4lr1GAirFhzvUH82CzRZ4VXRzLhvPVTZSGzjpw5oJZ3yLkH1
	VZGj+6XBvIc+H66F3WiFnNFwmq1knREQDPXUi0aOQ+GnUdL2tIocZGLUym4Z1a5r9ooHbGz3bcvnt
	8+id8IpZOBEwgqJulv5eSk7mX3QIFcNco2LkLotRREZmIZUIzeWVTOZEDkIL8uGz/IUhaWPW+yJqU
	jHNWhPJ4Ecmq/wlUkUNvi5tx2q2kl3fFNuoherpfXWAqZMs8/5FOKD9yjHlNdGRAh7eT3nLzkNUHx
	AipJ6S8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgV-000000078Bq-1Gxu;
	Thu, 31 Dec 2026 09:42:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgS-0000000789o-0OXs
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D618C44793;
	Thu, 31 Dec 2026 09:42:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710175;
	b=mRd754q0e0JOetWMsOKG0arLd9ctP1x8rvAoNbQWqKW7+UXFEqMbriEn8gb5/PpOfk7h
	 BKFAod6CwnUGE6r3Kb90ttXjZyci1rbnNtNJmgY/KP2iNl5aBnkDtAzOPOQ5Rbzl2XSBA
	 agxITmICJjdWTwUBoobok2qmxdigEn0z1Myn0kPUikVtixY0pyr4dJ4h5THrUHfklzVt3
	 mrovuCoCgF97uDRfvn6JDbEG3CRsy3pEkNnSuGNuYneACHfFcLNnpIta5Wc/vugZsAEhq
	 Tc+NfAO180JTKUlXbUIxSaMtLgWMYWxapuAmsj/KWwA4zHR4YD9VwgEGGcEQiLOwt+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K5cDZ/hPwtTTEDaXkDRDl7yUibmKjHd2lAI7KLxS0a4=;
	b=KwYE/FksKUzFQf31WJ4k0AV2yNj/n8WtGR7EEfPOx0rI2tbMqQwM4WmMkvnMaLfSp9/a
	 0MfwjdTzsk5WNnHVqZUPr0VN/OGyOYiFF+u4sreRkyEHJTpgtghKp4tRmdKeTEz+gQ/zJ
	 DO6c8f0Ye1hLpkXII1K3TAD6WXFEgsRQD2UEhEsxq+VBU4w5sxl/mUL3p4802pMCo+055
	 kE1tDtBBKljifLw+iSfJFz6CdkIVSrGAiuqAMF+bXDQiBJfDFRArKH5SdcjXIS7ecV0Nc
	 y5g8G8U1j/a6H9BmmrLbDiYppXWoStcLkcfEM7Qo82LWb8lVYHkX8itW8Pe4EYZERNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C31161F00936;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710175;
	bh=K5cDZ/hPwtTTEDaXkDRDl7yUibmKjHd2lAI7KLxS0a4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckwRfBndJGeI+FIXBykdNqByTeudilCeDaniB40hrWg0fmZXHhBYOxB5Ehg8JjQp5
	 5WTzV7AcruQxWGbDT4UksH+uoxmk9Dur5qTZmT//yIYs7GZjRh3N53IiAaaz82pdhE
	 zlnvRQx6OOkxEKAGTTb7sW32TZIH6B8WsB51iGOYOrTiZBtlLA15ywK5LyVSQM/M99
	 O41dT6kpYcTrlT5xdQsVaKdmPDTvQWsDh/XuZAe7wxx5RimdlR8ZuZknih31Ua3zHN
	 GBqBQhnUmx28+ojpPfqHZSQXDzppg/o1Usr0jAPR3nQrN9YNj7i8/+mZNxEV6OH1IW
	 AG9GjK/gKGeeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34CBF58E46;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:51 +0400
Subject: [PATCH v5 11/13] arm64: dts: qcom: ipq5018: Add clocks required
 for USB3 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-11-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1295;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=Lfls1DqxV+T3HvXy1hFphdfzHJPhk8iPuY6Qf6jKtVg=;
 b=G7MbE0KGAPNH1mcsgZ+JnHyMiqU5RVfP7SlmxJhli32VXhM5LIXcxE0v+11q2biDSCfck14rH
 e9qQfFwQUyOBcEBps2QlGb5ls/LCS3G2S+9jmtqBxAYXJHNWKJY3N/d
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

Add aux and lfps clocks to USB controller node for Super-Speed support.
These clocks are required for USB3 mode only and are not needed for USB2
mode.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 6f58e6cd5cc0..409978aaabb7 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -620,11 +620,15 @@ usb: usb@8a00000 {
 			clocks = <&gcc GCC_USB0_MASTER_CLK>,
 				 <&gcc GCC_SYS_NOC_USB0_AXI_CLK>,
 				 <&gcc GCC_USB0_SLEEP_CLK>,
-				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
+				 <&gcc GCC_USB0_MOCK_UTMI_CLK>,
+				 <&gcc GCC_USB0_AUX_CLK>,
+				 <&gcc GCC_USB0_LFPS_CLK>;
 			clock-names = "core",
 				      "iface",
 				      "sleep",
-				      "mock_utmi";
+				      "mock_utmi",
+				      "aux",
+				      "lfps";
 			assigned-clocks = <&gcc GCC_USB0_MOCK_UTMI_CLK>;
 			assigned-clock-rates = <24000000>;
 

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
