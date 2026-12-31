Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44989606A6AC
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rEpTtpQO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSocrAmk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2LvsXzRf08vZtLVoG9U8zpk4JxNKOck1suU37xUThhE=; b=rEpTtpQOBRTsEdDCCTRARlcxQy
	0B+dZC0Z1esW3xc/V0QYoRSCF1gZyiVstxMbw9yJaC2Oza5SBwha5VGwuVBLyGtaDGCJ4hiciDBiZ
	08+uIxDYACywJmC0Pu854BFPChqhPMpid8gxmJxkceXDbWws7d5iJTTXyOzB2mqhiqtN4Q+XdtQxw
	wWGK9E3G6mkc1F06Fb27+/A7xZxHx8X8l/PiTtlU+nxF1IQ9JRzkYyw4AT1opXcN54kr3rBF1D5+z
	/zivuWRRTVC87xb3O+mGCc71To9w8UadQESE6RlDzX5XizevjQ3oa9p+vQNQASTmXuSu3EVIxXcSL
	GTBE8fiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgP-0000000788i-3x9R;
	Thu, 31 Dec 2026 09:42:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgO-00000007888-4BZa
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71B744192E;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710172;
	b=MlP/SmdDKbmiBxy88qZJV29pczOynVnzavsgNk2mLphHu8+bTp5yoR/5saorLYzUgIxA
	 z4r4TfLOmRzajb5G/0mF8Ea5YzG+U0ucy/Gt2r/Mq4i6sEcFO6gwqdF31SPnH3+ohv6WN
	 SjphN4R9E+G05qzIVwVZLfvqJcuHgPhjR+m3LMn+aqDGInUvVGvdTrMHcGVIF3TikcCzj
	 iHYxZzjW++tTxFXoJjIUoPtciY8Np8OYjv4HzNUCbg0FvG3k6XIZjx+nlc4mcumnZz2Or
	 nDQWtKfgYjFSBBwRUq2pP4wGW3qPrJHbg0Yr1/TPhy/mFxciyuWDL6TQ1xnvvajZYmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LIB28jeVyc9W+g4UxozvPRVkQQDBt4rg9HR5dSE1ytM=;
	b=wPRvAn9jHo6i4SSNvqpJylDnRWaOPDEL4HFiEBHbJDZU1niF8/x2czTd0pDrPIJHcByy
	 vMzGio7EEWN/UfdYabQfIw8WDUjeMmKm0TqVUC843vpNf1yf25rRCM4eHe8o+io6gujtS
	 GvloUzjzqs/qtrtQH+7QbaKdKSiyTprWKHgEc6WALwG2KZsDJ+0Rgfe4rVIF6HEmXhLAJ
	 kdGolnREfPMUJwrOw0LMfi52xCQGqo6VvnJlYva5ZVqhATenR/ciTwBHQdkPUh/X+evlC
	 6IHPeJTlkQc4h51HEa6P4qOvg98wG52/qYo+5UhlC1f/xCdS2xPT55W0UMCtRek18EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7D71F000DD;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710172;
	bh=LIB28jeVyc9W+g4UxozvPRVkQQDBt4rg9HR5dSE1ytM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kSocrAmk1SuTkJRfKZ/aZDtgM7DD1A2LvjslCMzeVhBaukhL3sln8sVdOAsMroVeK
	 e20CKBE4bUlNQC5tX9DPfEAjV4HISi8cSzJUDfT76RjqJWESn8d//5GKqk/6rYIV9H
	 rpHJNaRpNdvn79GVh5jljn56VsBTVklGM5QouRJPXP5iaGyrRCsuqCX9xFwunL/G//
	 9L4yBxjuNJRFYNAGKv8jOOsc2yx0yQfZeb2s1eBr+CSNVncOegKk1dfgHqLiS4t08I
	 6cMn4x7MBC6FJX6YR0wR/S+BesbBrbgjWUgC744Mj3t6UX2nY599hT3J1t+EKpwxKI
	 eDYQVVjD3yC5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1885D58E29;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:43 +0400
Subject: [PATCH v5 03/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Remove
 unused of_device.h header file
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-3-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1009;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=dDUkFeVD6PRJ4JJSnyXC+jGdxj3QpNoMtvDiQdWpkyE=;
 b=TDFA6SA30/ASy8dLZ1sgJErGDnx2bLreQYQYRVYlNVyDhO8fcoFDPZBGhG3KrfM11NlT0h55X
 XWZ+XYPenEhD5L2sj7lAWOVFXtf5TuvENGsbUOMKOvBcroLuOwoPleN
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

Drop the unused of_device.h header file as the of_device_get_match_data
declaration was moved to of.h in below commit:
commit 82174a0a9c5c ("of: Move of_device_get_match_data() declaration")

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 7f3500318dd4..5f1470a8b9cf 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -10,7 +10,6 @@
 #include <linux/io.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-#include <linux/of_device.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
