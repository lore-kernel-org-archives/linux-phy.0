Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D70F606A699
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XPIcMEqZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq9xIQqm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F7yMBJXj3h9TncvpIqjy8nBvJGiIJK/BSlbsfWj+s0g=; b=XPIcMEqZL8PBPTPF1lyUpMskxQ
	ZNsFq0MdXkTRv6LOUYOIXrwh3lV2b/bbhMFtDKtQCCFMFPoemishmXTRuN+RNjc0MXkjxXsTEgQAo
	noHvbZxDRMF9oeBvWSQq7PteKPCVBosMdswMvLl9EikkbZsGM0rqKECxrh3JFo59Eh/zb0RemIKK6
	0ttMAVrptcZRv3xnmylz5KB8aeGeDoPH6FI0gFBO5gPgmQf/FEMZs2d3LwBuFDUyzMgTCO7mGoG0T
	05GB6jA4GbpNod0D5Wg6QdkCRb8BRrf0eWRNiNs2f1aRZPH3jG5E1XnBO11SS97IXD3KA7f7dpFO4
	tudRKDZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgV-000000078Az-0SJs;
	Thu, 31 Dec 2026 09:42:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgP-0000000788R-3K2O
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81E5F446E7;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710173;
	b=UQQHRm7KoHcpg4hU4Opyvbb0Nk53oLccMRZujAnxljMuZEzPvnjl0Ww7nGPFn8//AeAu
	 bp8pbGYz5LCI6aspHWHgcnkZf3ABlBOfmzkEbnWw9amOQMswehazBRwnAORXeNy/VpBl5
	 yyZOtnH5aa1wfbxeAaAafRmhDMYOzzQTwnvMd4exfrAl9OYphCtqqp/JHgDzX5w/BwfHo
	 wASPpvGIfnaCnNRkGnE1X2PXmWdDxK2zx2DnKDM5N1oXHUu2BT6TOUoa+JXlrgZ5yYMOd
	 c3kqHS/Z36/eUd727ooc7wWmwrcEme6rz7T3YpznLP+99wpfxVlacu/IJ3i97d0/Yvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710173;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6h68RnBGSQcq0BCXoP8DcvWLVaVuw4tgOKau/B93nI=;
	b=0m2q4Hqe8MOXFA9KDeEMbIqNJvdn5xaO1vAcafeiVtYgyc+g3lEosv8cSge4PS6TOAd+
	 G0E5vjBFC378B5x+6YUBfFt6DxchWqqQ+Fh/1lLzutIsWpaiVKXg5hIKS0oU674W4klq0
	 8H6z7jdsvz3jvFt6OPPenwmuahu+d/Ng7ijxtZj8oSvPc+N2WXI5ehwLq0Lvms5qcX3Bj
	 f/wbDnlvdXjD4+GLlQliuZH+Z7yzS0VnOTVsaY+kITuWzd8UcblDvgAx70lhs8/k24QOo
	 lMK4SQip9oz5/brfzud7x3wMDA7M+KUidY+x2/jwWwG+gl4xWPjdOxqOezYC9sRC99g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCA151F00AC4;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710173;
	bh=R6h68RnBGSQcq0BCXoP8DcvWLVaVuw4tgOKau/B93nI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nq9xIQqmlJDd8U+bXBCyBSz+GuRXKLvCdnzJ9J9O8vrpVKBcGuhw2gK53dHDjNnR+
	 ywF5BtlQN0Wtvq8CWymR3UopcnGEO7zJUw3Ari+mJDoOZU1rtUfSbb41WWhEaimXi0
	 rqIuN2FF0x8hon+8ljk5KOthgJGZhtiFGEwL2paMX5NVXy+/AJTjR+XBADXJA/z7sW
	 DWqmQGfy3dOGGT3QIDYIbw7mCORa+HGIUxEczPs0lM2kJPZOrCmXZnkn6hljx5n+J4
	 v18gtaB+RBv5D0nEElkZSB8l5qmLZ+FDzhDCt6lTaPD+FKc/LpXXuz/ml5J3PvXgMX
	 OhZLOyw6UFUAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 56E9758E2D;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:44 +0400
Subject: [PATCH v5 04/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Drop
 unused phy_to_dw_phy macro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-4-487dc1ef1241@outlook.com>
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
 Stanislaw Pal <kuncy7@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=924;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=/qLmWP+ftqJCKDHnYqCUbkyo94foh/XSGuCYVngGL3I=;
 b=O0w0g7aaJGbxKZmyOIMKnEqxHAx+sSnxSTC24p5C9HVPUeDjsFe+MLSk0XW+u8SyVWeW7VLRe
 fDnLDnk+edYB9rmZ/7d/sLAkgaY2jtTSBaYRYeacL2xMnSAXXkKqzxh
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

Remove the unused phy_to_dw_phy() helper macro which is not referenced
anywhere in the driver.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 5f1470a8b9cf..386bdc782ea8 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -72,8 +72,6 @@ struct qcom_uniphy {
 	int lanes;
 };
 
-#define phy_to_dw_phy(x)	container_of((x), struct qcom_uniphy, phy)
-
 static const struct qcom_uniphy_regs ipq5018_pcie_regs[] = {
 	{
 		.offset = SSCG_CTRL_REG_4,

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
