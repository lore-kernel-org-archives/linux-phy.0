Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132FA606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 00:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EfiFG16/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=QIFIo+mT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:MIME-Version:Cc:To:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QO882YsZSKwG51v38VL+COgo6BbRdjXe6uRNtEZW0eg=; b=EfiFG16/Wwa1tzXqQfZbr0QKcC
	dgbMl3xLQacviSyUWRk5fp19hY5ZGcynOwssoNmpxa/3GB8906up7/BJrBThADbRD8r9iJmZCmhVY
	bc80E61Rx/9UIYAYe1JMCvr8pk+OhaOKIumuBdL35ssPCJQXRvo+hzA2Kj0mEsAlGdiSjbdDxF1Dm
	CleHaRWD8MdVfuF1E9BXRTGT/mgt1D8AV9t4pIHfg1KWaeTHg7oPwZ8LPhUufMHWRajyISPra9san
	V1AXbeDLHmaQlP/0inZcPajNmlDrA/4HMGAcGVCxh1Fdtgk/ffpzXnEWPJO8YAdByJsl9eHCM1jxD
	zP8hQnSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGrY-0000000GDEj-2oyE;
	Fri, 04 Dec 2026 00:09:22 +0000
Received: from out-240.mta0.migadu.com ([2001:41d0:1004:224b::f0] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGrV-0000000GDEN-2xhU
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 00:09:19 +0000
X-Envelope-To: linux-phy@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7gNQ6Fq2RYH2OKenWu4GUhodny6zEQCGuHFav6N6hhk=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796342951; v=1; x=1796947751;
 b=QIFIo+mTrZiHudH9NR0AZ9GQRk/kRo0+4UH6IYIj5qQdCnA7Re/KJCIbFjc8Vyf3W2+dfNUi
 J63MKfSdvV08cjbXFU+Il/j4f5Yxv+9Tnj+2XCddc3dqSYO0OAu7uX8BQkVlOe4/ApJt9faN9Bu
 OSqdi0ysuynS4ln3UeF3h+52ElFW5tGCUx+88HyqNW15NlyiiWD2bD45oPK41Ie495GPAEEinig
 bbloajArQU+KmcCZA0rlHwaFZN2CjWypMHTVdKIZaNA+gvpwZUNIXNKGSHmtk8ezsoelB6YueII
 eZEJs1DYYurjD+698t3jWJ4QCwLzK6VMHH5LQSrPZbF+w==
X-Envelope-To: linux-phy@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3dcf6c34dc27e5f7;
	Fri, 04 Dec 2026 00:09:11 +0000
X-Mizu-Trace-ID: 3dcf6c34dc27e5f7
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
X-Change-ID: 20261202-phy-sierra-count-order-dbea75e514b9
To: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 16:08:56 -0800
Message-Id: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_160918_212673_B34A5EB3 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hws[] is annotated with __counted_by(num), but
cdns_sierra_clk_register() sets num after its helpers have filled the
array. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe.

Set num in cdns_sierra_phy_probe(), after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
Functional tests ran under QEMU TCG on arm64, with the driver on
RAM-backed registers. Mainline was built with Clang 20, v7.3 with GCC 15
and Clang 22, and 6.18.y with GCC 15. Each build reported the accesses
before the patch and none after it. Not tested on hardware.

Code and text developed with LLM assistance.
---
 drivers/phy/cadence/phy-cadence-sierra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
index c90e3cd6365a9..57b341c725b06 100644
--- a/drivers/phy/cadence/phy-cadence-sierra.c
+++ b/drivers/phy/cadence/phy-cadence-sierra.c
@@ -922,7 +922,6 @@ static int cdns_sierra_clk_register(struct cdns_sierra_phy *sp)
 		return ret;
 	}
 
-	sp->clk_data.num = CDNS_SIERRA_OUTPUT_CLOCKS;
 	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get,
 				     &sp->clk_data);
 	if (ret)
@@ -1380,6 +1379,7 @@ static int cdns_sierra_phy_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, sp);
 	sp->dev = dev;
 	sp->init_data = data;
+	sp->clk_data.num = CDNS_SIERRA_OUTPUT_CLOCKS;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base)) {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-phy-sierra-count-order-dbea75e514b9


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
