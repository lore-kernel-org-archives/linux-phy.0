Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C96606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 10:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQjCLulS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KorOl/SB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0aj6jD+dHUIrWNHPfXdTvPDm6CBq1m7MGvC+K4BGbx0=; b=vQjCLulSurxZXoqz8X2he1bO5C
	EXHzM5bwLjrF/OfVF993cRMaPIxgGCfu0WY64plQX7FqJ4G6BPxGwI2M0WGdT74Awa8eHrfM1DL//
	SIqm7ORqdQ+kun28V3s0m58BriO1bu/gk7NVGKiQ5EcCZxc4BOGj0sD1Pe20RYMRIyksf5LXRdxHq
	p/VhmeQkTuqCNfvyDFoJxQHtyYh0YrO7cSLOuXy64LJ/5kCRtWUnuM7uTspd6UhtJmV7pOsT6motL
	OYiJ0q78NUoIDTlhhhcSWhuK2Dxn9PC8ZsbnEw+tX/9wuWv71mPKG7JwhK1GR3WwoCsIraeeRhxfl
	8lcQysAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfi6-0000000Eqpf-16ib;
	Thu, 24 Dec 2026 10:06:10 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfi1-0000000Eqov-2cLG
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 10:06:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rV
	6Lee6NuXG7fZdc088LtiDtoi+2RLvHnvHlgxIMOhQ=; b=KorOl/SBhf6zzrnqGP
	qYzmIJ3ZqKGT+UI/j9SAl+pH/3GgBMsIxFtKps479zzVa26b3qiJJr2vKsft/RYq
	ZzsmB19KA418IUyfAUUICn6J77hD83hIZ5vo0OrFu1PF0kRWxPfRCdYt0gGMwLez
	QtIw/mwUoJ/M6bNL+OHWJnGqQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3TxJ87ixraZnxQw--.3217S2;
	Thu, 24 Dec 2026 18:05:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: intel: lgm-combo: check device_node_to_regmap() return values
Date: Thu, 24 Dec 2026 18:05:46 +0800
Message-ID: <20261224100546.268770-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3TxJ87ixraZnxQw--.3217S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF15Kw1fAw4kKF4UGFWktFb_yoW8Zr1xpr
	4UurWruF1Fqr4I9ryvvF15Ar4jqw17G3yrGFy8Ga4Y93WDtr47Cay3tFyYgrZ8Kry8JFy5
	ArW7JF4IyFn8Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Um-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h3AEWss7n0u5QAA39
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_020606_129508_4287ABD2 
X-CRM114-Status: UNSURE (   7.73  )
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

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).

Fixes: ac0a95a3ea78 ("phy: intel: Add driver support for ComboPhy")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Drop Cc: stable@vger.kernel.org as requested by Manivannan Sadhasivam.
- v1: https://lore.kernel.org/r/20261208144035.2157559-1-zihengw03@163.com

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
