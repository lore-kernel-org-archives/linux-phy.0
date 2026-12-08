Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EA2606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 14:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUS78xxv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KAUIDfgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bJrWLa40JJp0LSyAKQiErNLvt8V8A/9XPfc5HnehB8E=; b=qUS78xxvz1M7DkBnMexl4a+F6T
	M9GFNARKJvR4NT9Pi8OIPrBYfypIq0XgC91K2Mp8CWAcwC9azenkNm5WUQt60exKG7UNF7dysXviI
	jnzPJRR34bhSg87t/w4J5x1DQpYNMCT/STOQ1Ltwsal3CqzW9qie8sXhIp6Bbrp61WJ/TUKYCMGoG
	tVUX7FnCXanx4Q/kVLEQfWCzOW4buaZoKCEwqXNocmvaOSkG/u/DQ88tvS2ZFGgjCk2YdVUFnoAyD
	kqV4x2m0QPz/nbk4TZ7t2EwlLZk67o0oCGbbUrL4nYUvV0B6jhuCeR+QTTs6vAw2TdmOAy1TC+6Z3
	rL3rImNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawNL-00000009GEv-1VrF;
	Tue, 08 Dec 2026 14:41:05 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawNI-00000009GCf-1jTF
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 14:41:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=p8
	bdwMTmx7v3ZUzAEelG6JzL1CYebde4QGfByFWn45Q=; b=KAUIDfgKMUCOZTs4YL
	0+jEwzGCGn8mMK4gSsqv12ehvHWg6EOGJGRiNnNFMPyi5pS2Dab0HT84eEyF6Pyg
	zOzTFMv6RkciFhuzbtA7/JIuZxmD+SNqbC+tVmpvVGeYSkKTgEdGmd69fJQRAmyH
	LrRIydLkCIDg9K35iGqnURK9M=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXs7kFhhrsusiNA--.4814S2;
	Tue, 08 Dec 2026 22:40:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: intel: lgm-combo: check device_node_to_regmap() return values
Date: Tue,  8 Dec 2026 22:40:35 +0800
Message-ID: <20261208144035.2157559-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCXXs7kFhhrsusiNA--.4814S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF15Kw1fAw4kKF4UGFWktFb_yoW8AFWfpr
	45urW5ur1rtr4I9ry0vF1YyrWjqw1UG3yrGa48Ga4Y93WDtr47Cay3tFyjgrZ8Gr1rJFy5
	ArW7JFW0yFn8Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgDGOUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QSf72sYFuQm3wAA3h
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064100_874313_2DAD157B 
X-CRM114-Status: UNSURE (   7.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_cbphy_fwnode_parse() stores the return values of
device_node_to_regmap() into cbphy->syscfg and cbphy->hsiocfg without
checking IS_ERR().  On failure, the ERR_PTR values are later dereferenced
by regmap_write() and regmap_update_bits() in intel_cbphy_init() and
intel_cbphy_exit().

Check IS_ERR() on both regmaps and return the error code.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: ac0a95a3ea78 ("phy: intel: Add driver support for ComboPhy")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/phy/intel/phy-intel-lgm-combo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/intel/phy-intel-lgm-combo.c b/drivers/phy/intel/phy-intel-lgm-combo.c
index 72f8c32ea..3edab7db3 100644
--- a/drivers/phy/intel/phy-intel-lgm-combo.c
+++ b/drivers/phy/intel/phy-intel-lgm-combo.c
@@ -458,6 +458,8 @@ static int intel_cbphy_fwnode_parse(struct intel_combo_phy *cbphy)
 	cbphy->id = ref.args[0];
 	cbphy->syscfg = device_node_to_regmap(to_of_node(ref.fwnode));
 	fwnode_handle_put(ref.fwnode);
+	if (IS_ERR(cbphy->syscfg))
+		return PTR_ERR(cbphy->syscfg);
 
 	ret = fwnode_property_get_reference_args(fwnode, "intel,hsio", NULL, 1,
 						 0, &ref);
@@ -467,6 +469,8 @@ static int intel_cbphy_fwnode_parse(struct intel_combo_phy *cbphy)
 	cbphy->bid = ref.args[0];
 	cbphy->hsiocfg = device_node_to_regmap(to_of_node(ref.fwnode));
 	fwnode_handle_put(ref.fwnode);
+	if (IS_ERR(cbphy->hsiocfg))
+		return PTR_ERR(cbphy->hsiocfg);
 
 	ret = fwnode_property_read_u32_array(fwnode, "intel,phy-mode", &val, 1);
 	if (ret)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
