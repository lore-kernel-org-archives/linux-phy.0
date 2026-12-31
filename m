Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA8A606A684
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ikvbykrr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UctMWKfz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uJQ4r68SYR9o7gPfqf5CTt+m1gprpIeUtnGfR0LX5DA=; b=ikvbykrrXsbWgGgYDUWsCz78ft
	o1Kww6m5Db0kGEQUsaE7dfUbr9DLCnOX1X9r+SFGU7QXJwJVfaqsRmjZ1Lsi/p8Hhvdk/ngweUCsE
	GSIK0Fb055z9Pztwj2zfQgEYK1tCkwGu70g1HNnwgp6arxbaUIlROL1SjKVK7O/dyYy1+TnL3iZDS
	Vq1zFCSoPeRUxGgOwWFRaeWcEdpaXqy0JszLxC4FWM91nJB075nXlLmTrzJs27btQy+f5vinnIBTO
	cx8oYHvY4ZgI78iJ7VVDY0ONEMcZjDZVu5h+FBvjdXc/wDWMXEvHaP6dox+FaagH0GcohcMF2+18s
	qNU/2Vgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgg-000000078H2-0Fvq;
	Thu, 31 Dec 2026 09:43:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgW-000000078Dc-0lln
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:43:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97CD761907;
	Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710179;
	b=FFYqrtgPt8ucHc2yRa1RlJgYISkNs/FmrNmASfr1n7gJOJe9w2ipnM3asEsg4b5JgnCF
	 Naj5pn611MkyVmMU3CAOWNA/FLrDW7LPLrM8z7yNwqwtPgXtN2e69/97UBbnMwfWweVEj
	 qcEC3I2RGnTNMN9VXRt3pivPy4YQjPylR8X0f9GooKmRcU94xuM1qtLWUD1tqAikK8s8r
	 t6fLdV/o6MBuvjB9gIwBryBkPCk+cLJmfmDHrM+bcRS6L/Q1JVak7bdBKI+ujp4vTQyuY
	 KN0BfsQhmtkzOnNatolhvSu65nArMbM8SbeLSDgPCz5bUAjRm50XoRq9NIAj6ryj3mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ByprGGLrllugEFcpUHbXmRgCuD24skBHexWgoLxzBm8=;
	b=cd9FS/NwBV/fcxj8WJhM1Ga7bDulzejno8PEgej6O/0u2P/OD6+THqWfFp0NDZmD+8pO
	 Df3AnRarurKC33pfDfXB1+r41Z6Tl8A6lmjF9X81wn31CxZz0o70/4HCbcGlFrWeHKf+j
	 5LsOr7F7/eSeXdt8ePAdrnwsBTCdVaKrL15RlD7iXZabK3y4R00tUtK53aUjDB4790szv
	 Mn6ynBJYGsdYR5NCtICdnY/O1M8qMvOytU+fn2oPpEHwfq+oxOSnvNak5lDS1G9G1O+e4
	 0GUszzindBJ/zJoC/oVvtfTvtDRy6jdTsLUzZ/uZgQLNtWXkUVAtOT0Z3jGaMxF39hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5FF11F00AEA;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710179;
	bh=ByprGGLrllugEFcpUHbXmRgCuD24skBHexWgoLxzBm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UctMWKfz0Ivkqvadh7ElsmqxXxz40jkXqORpyKCKZdNf2Kmr2/qeSlZfeNVNuCVOP
	 PyaKWfKwM3GbRr6plqkPzzG/AZTIqWrmYwWEbIt+gLOsTdUUDsBJ0U5ANdOw1SVMxy
	 cFrxVbfFs2FbjbJNQtZJ6ZNMi4w85dP0knc4Lh9fhcNeNWxQpJZo0u0YqthSDfIDFt
	 OiMIAQiRIy146BHqIRXAYJ+hDNvI3PIMNeciSah71iIrci2ONnT1dcI9Wf8awUfAbC
	 0X8bG9DL6A2BqVzfiRLL5wjBFMSqwIRGxGh875X03GWp0i5ZM5JamTWiEiiyUdbUJt
	 cccK2tqbcBEfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73F5858E4A;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:52 +0400
Subject: [PATCH v5 12/13] arm64: dts: qcom: ipq5018: Add Super-Speed UNIPHY
 to USB node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-12-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=983;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=p8kgA7gKQ31WtQfLhGiXMdtMaCjck8PhG4G6RRUyweE=;
 b=GbJRMyoq2jbcYjlS7l4skbnnIxB8uMeG7qQEYBtbsUO5+RL/ib3fzKicWT6is8ZoUA1ewRYHH
 0gqZhDVb9lMDKFCWTjcNMlKs0IbG+IuGGm7q+H9vW7IDq87qsRpITRo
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

Add the USB3 UNIPHY to the USB controller node for USB3 support.
In addition, switch to the pipe clock supplied by the USB3 UNIPHY
instead of the UTMI clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 409978aaabb7..4be39d25256e 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -643,10 +643,8 @@ usb: usb@8a00000 {
 
 			resets = <&gcc GCC_USB0_BCR>;
 
-			phys = <&usbphy0>;
-			phy-names = "usb2-phy";
-
-			qcom,select-utmi-as-pipe-clk;
+			phys = <&usbphy0>, <&usbphy1>;
+			phy-names = "usb2-phy", "usb3-phy";
 
 			tx-fifo-resize;
 			snps,is-utmi-l1-suspend;

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
