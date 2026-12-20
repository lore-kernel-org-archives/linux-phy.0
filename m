Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3A2606A6B2
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 06:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+0tUBsi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XIL9EGi+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fuMkl3prjNUVeE+NrdBn4b61ZTmu98NTyIwVBQZ7k6g=; b=i+0tUBsiNfNfxSEyGeT8P2kz1O
	i1hsM2Pgbkl1bZbhIgtsbqOcp+Nww3Osbyg9xjesgyfMRkIgkUSDar10g4+T2N+FOC1hjBUy3vZnd
	JP5WpwqwtMvjUUU21Njw/YB0L0aQlPJwr5UG+0PwqmFkVcUVBoLRoPRVaHf5WFHtPWS78kr0Vry/c
	EUvDTefIUpPrqKmytt202pP7UTInTmjfcceW1amBsM1L4C2zn3prZYfIL/K5E28+T9G6N/d/sTI+h
	PTveYy+ou1y9V1r+dde1dLcPDcdbcs7CORQ4blXsmU5MACNglpk0YLdHb1elvLMLVWhfl2k20alW8
	zaxltLpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA9i-00000005kN3-1oTt;
	Sun, 20 Dec 2026 06:12:26 +0000
Received: from out28-125.mail.aliyun.com ([115.124.28.125])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA9d-00000005kKx-48ub
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 06:12:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747139; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gbrU8gkQDqjYNj5pkZkGn4LnPEdnDMXy0mwhyA09jpo=;
	b=XIL9EGi+mlp9OeGMQnvV4i4CQfpQG7rqJYulp/rHIVcja+WsSxLGHD4Q0pwsYldmhQqAXDtfWUj6MXh64ZgvZRcIiirk1SDiTwEfHOEhKpKvkAOjknU45XtQNS1/y7vL7PpQq2wfCjFoh6NoY2yO3brIhsq7jIpKpR8J95mLKoE=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07790531|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.000513883-0.000157478-0.999329;FP=4358329902775037870|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kRxvJRk_1797747137;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRxvJRk_1797747137 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:12:18 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Justin Chen <justin.chen@broadcom.com>,
	Al Cooper <alcooperx@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] phy: broadcom: brcm-usb: reject phandle arguments without a phy type
Date: Sun, 20 Dec 2026 14:12:17 +0800
Message-ID: <20261220061217.1720847-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_221222_371681_6636F68E 
X-CRM114-Status: UNSURE (   7.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

brcm_usb_phy_xlate() switches on args->args[0] without checking that the
consumer passed an argument at all.  When the PHY provider node declares
"#phy-cells = <0>", of_parse_phandle_with_args() succeeds with
args_count == 0 and never writes args[], so the switch tests an
uninitialized stack value from _of_phy_get().  Depending on that value
the caller may get the USB2 PHY, the USB3 PHY or -ENODEV, instead of a
clean error for the invalid binding.

Reject the phandle before looking at the argument.

Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/phy/broadcom/phy-brcm-usb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/broadcom/phy-brcm-usb.c b/drivers/phy/broadcom/phy-brcm-usb.c
index 59d756a10d6c..665d301b2aa2 100644
--- a/drivers/phy/broadcom/phy-brcm-usb.c
+++ b/drivers/phy/broadcom/phy-brcm-usb.c
@@ -183,6 +183,9 @@ static struct phy *brcm_usb_phy_xlate(struct device *dev,
 	 * values 0 and 1 are for backward compatibility with
 	 * device tree nodes from older bootloaders.
 	 */
+	if (args->args_count < 1)
+		return ERR_PTR(-EINVAL);
+
 	switch (args->args[0]) {
 	case 0:
 	case PHY_TYPE_USB2:
-- 
2.50.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
