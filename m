Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66644606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 02:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nWWToV9d;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eGjdVi12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D2Mgk9SSGbsT95KEsCXbTX8v5LnwbOH6HNxs34dXlyc=; b=nWWToV9dRFSKhPumGn+euoQY1z
	lm0aD6QXD4kRVFU9JPSmAwFVSnjx5dOZMxhCq/QLzTQLV1atFnMy9Y9AKkZiEqtOSr6hArxiUqDD2
	x+yQkJXSrZkZwYSbJPRc3hDYAVlEpuo4CP1IDtIYlriVpTsJpvNbRSCSUQ1h98V2C7zNyQVXS3vOR
	1DCbHYyR7QuUb7WphAmo4Ay3n3ImWnRdKUBWF2dzYSQrsp8DUP2pL/t3vZSnJkMXqpp/wMYXjOIuV
	aNoN/LxLlHtuLa31HzCoFbAbR8g2u3iN3Ex3hVnBl1OiEl7aZ2FezyGjWToz220BgQz7hep28yRwu
	7YQR2vaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqv5-00000002wFJ-0Xjp;
	Mon, 30 Nov 2026 02:15:07 +0000
Received: from cmccmta8.chinamobile.com ([111.22.67.151])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqv0-00000002wDc-41SC
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 02:15:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eGjdVi12hC+n/6D8/acqJpuMvY+pu6VsgWcotWFB7XSeGSGJoJzzB83HUZGtGfu8HyflCGytu40q9
	 PL+hlzwRmjoAJEXXjtwnR4G5m25Zi6XGc0/k99FvQhmnbk5TenUpvsn0GWhiEOwfAC/Mi0XlTXQHCd
	 NTwg97j3oFrGChB8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0cdc1b6ac-41ef3;
	Mon, 30 Nov 2026 10:14:52 +0800 (CST)
X-RM-TRANSID: 2ee66b0cdc1b6ac-41ef3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b0cdc19993-6a363;
	Mon, 30 Nov 2026 10:14:52 +0800 (CST)
X-RM-TRANSID: 2ee36b0cdc19993-6a363
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v2] phy: tegra: xusb: fix OF node leak on lane probe failure
Date: Mon, 30 Nov 2026 10:14:48 +0800
Message-ID: <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
References: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_181504_004066_249BAF6A 
X-CRM114-Status: UNSURE (   6.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

tegra_xusb_pad_register() obtains a reference to each lane node via
tegra_xusb_pad_find_phy_node().  On success the reference is
transferred into the lane (lane->np), and the disabled-lane and
phy_create() failure paths drop it, but the pad->ops->probe()
failure path (e.g. tegra_xusb_lane_parse_dt() rejecting the
"nvidia,function" property) jumps to remove without dropping it,
leaking one node reference per failed lane.

Drop the reference on that path, mirroring the phy_create() failure
path right above.

Fixes: 53d2a715c240 ("phy: Add Tegra XUSB pad controller support")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
v2: drop the stable tag per Manivannan Sadhasivam (not a critical
    fix to backport); no functional change.

Verified against current upstream master.  Not runtime-tested (no
Tegra hardware).

 drivers/phy/tegra/xusb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/tegra/xusb.c b/drivers/phy/tegra/xusb.c
--- a/drivers/phy/tegra/xusb.c
+++ b/drivers/phy/tegra/xusb.c
@@ -234,6 +234,7 @@ int tegra_xusb_pad_register(struct tegra_xusb_pad *pad,
 
 		lane = pad->ops->probe(pad, np, i);
 		if (IS_ERR(lane)) {
 			phy_destroy(pad->lanes[i]);
+			of_node_put(np);
 			err = PTR_ERR(lane);
 			goto remove;



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
