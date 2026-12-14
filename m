Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45A7606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 23:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cp+cxPxm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Sq1ETcGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+5KO6+A6qCzVSPIaV0JyaklvYk/GvpVILRU0r+ZZ9z0=; b=Cp+cxPxmrdQjDr6cU29twub1yJ
	FiidQN0fHZRfoBfpY28LW8M4yDXXsAa4An0IW9kjNsYKXRrQ3+TPN4FFah6cGksmV/zG8pCkkLhOT
	gwmp9EnFCgg4enGJI7LdBfcemBHGWxtF2YzuG0bg/HkZ4qPgJe4yA18IhuUxFVHllkAXnCoVQ+13+
	rAhIYExfsaELE9v1I9wIx+rPEZzfaRxB8dFeQR6QGH2KCua9usUmS0JJje8Iog4PZzgQ29uCAXs2f
	3EdKtno7zx8HCXB3UD1wt61cXkpm5sfKqE59URa3IUS0cRBfIbojSBhbebjY1GZ89NCoVR3q7LHsm
	3fxBSzQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFPJ-000000098yc-1kQb;
	Mon, 14 Dec 2026 23:24:37 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFPF-000000098yF-0eAE
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 23:24:36 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b589050416so254158c88.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797290672; x=1797895472; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLLMr70cRqU+nrzWFckaogauQVczaKFL3A+gdephJdk=;
        b=Sq1ETcGNDtoZXvSZpx31YnAwlUp1wEC/9y/A5PHob2Pc28Y2UdCiEHBwoeMdnVnLSy
         c7eT6JKYE3A5UnBtqFYGIjBHyy1759nMi2TUvJ+PvhSvA7RG/JG+SxccHIgnQKtp6vMm
         FiocC1M2QPmWUg7epj1jiF3+nMcQijZ5A58jM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290672; x=1797895472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLLMr70cRqU+nrzWFckaogauQVczaKFL3A+gdephJdk=;
        b=OPwdgpv5fcaITctgfAqrzJ0BI6erOTvDfv99L38B/hNxhp54A0V6MU5Rp1BMEDIiur
         3T8nBz+IsTWOSiyuAwj/do01wcImMIAlMmrGVS42yK9cc+0Ek7Zbc2NvEmLJM3KfJKpi
         OuJeA64onuJOgPVYVnq1Qa5Md3zGTtszBL319JXjY1IzIsMf3wVK3L/EMz8YjqXzQTFd
         96dhStdkOcOWi6E8oBOzZLgcD8UphBw6LoRVXm9yLHCb4FMufoq37inJ0stzFw6Abk2r
         hK2U33F7bX0FqJr81FJ1GLoEIrtq10yqBy1sjI+7L3DnTMqJKmYZZZnAyMurQJrDzXOL
         rfhw==
X-Forwarded-Encrypted: i=1; AL+hErH8FDiPApqATQOKAaxsEfrn+MnQ4HTNC75xIQfVidsRmLc3iXgt7AB1/keixMmpsE6wxHpQ/CaUs88=@lists.infradead.org
X-Gm-Message-State: APuU4Z+Njl2vQRqLggpXi/bwLp7ink+WSIjlQJJw2CRGQXj9oZTVajMs
	qgErFTHcpTuQGalhSRkcw1lJWZXR5P5qeQQ0F/T/6zC9pd9ElxztjJjIkNnGPJqvqmxgTRn9FPs
	568g=
X-Gm-Gg: AZFdTZejwo3Sq1kCYvC7YkTHlSURlzGTnm7/OGz45GRAO2L0+WCEWG1dkDtZHy/GyOt
	Gl1H31euWdfFf0QecRiXDVmX7Fu5BwKNOjC60Z5r57E2H74Cit5Dyb/Pn06Go7Jdxcu0XgbPEzm
	n/qAMr85Ebsjy2RjW4pbFYU6Mc2TlOTSXUgwsNi6E8qXQWJtChKKLomXcxDMFRgl2Iwbr5QpDCX
	sR0/3sNF1GgxSEVuaJLnyKqu/esDtqBdXFuJkok+6CT8LpWejoVbkFeE2jWMnNk0cTmiHOEiqim
	Tnr3dGhvLLV9Q894QFWFCr9j8kP1Lhz4X2RtUKAivsuY7xWpLuNJDMHU/KDHmshGiSRmsS0MATj
	/UOiDYxu4zCSEi9NOwE7iG7Igg7L5M99n5tmYNBjqUwevWT0KpWrezjUZGzvgLWbplLjPnIji66
	FPOLHr04wbBKc31PxAc6nru6/y6IYqLLqBGp0syXdwJUfSATHf4ZqYate+u++tcfKimwKOW9SOO
	8Qcqv3YhiJE+iKP5pYoFTIXS+9uZALlqWGpE0DgEhbv1ylnSFIB9u7SWFyVLkWDea4290LCCgwe
	JfRp9BbFqb2cbCslDoKxCaMUdxCxh4/S9FNovIk4DHw8KsaqZuFnfGvxYXKwAbaDZ73u
X-Received: by 2002:a05:7023:c9c3:20b0:147:8a40:cdf3 with SMTP id a92af1059eb24-1b625341a2fmr5517968c88.24.1797290671467;
        Mon, 14 Dec 2026 15:24:31 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d528:72ae:c426:ab02])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841d92absm110421c88.13.2026.12.14.15.24.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:24:30 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Felipe Balbi <balbi@ti.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-pm@vger.kernel.org,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	linux-phy@lists.infradead.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH] phy: core: Latch runtime PM enablement state in phy_create()
Date: Mon, 14 Dec 2026 15:19:59 -0800
Message-ID: <20261214151958.1.I3e7f9cbe155e0c9ff31db4f55e2ce746d081e855@changeid>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_152433_272958_889F8F5D 
X-CRM114-Status: GOOD (  16.44  )
X-Spam-Score: -3.7 (---)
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_create() enables runtime PM on &phy->dev only when its parent
provider already enabled runtime PM. However, the phy_pm_runtime_*()
helpers re-check pm_runtime_enabled(&phy->dev) on every call. This
conflates "runtime PM was never enabled for this PHY" with "runtime PM
is temporarily disabled".

System PM disables runtime PM for all devices in the "late" phase,
before the "noirq" phase in which many consumers (such as PCIe host
controllers) manage their PHYs. While disabled, phy_pm_runtime_*() skip
refcounting, desyncing PHY state from runtime PM usage_count.

This can go unnoticed because strictly symmetric phy_power_off()/on()
pairs inside noirq maintain balance; however, asymmetry across the
disabled window may leak RPM usage_count, keeping the PHY provider and
its power domains active.

Asymmetry occurs especially with:

* pm_runtime_force_{suspend,resume}(): a consumer entering
  suspend_noirq() still RPM_ACTIVE with

     pm_runtime_need_not_resume() == true

  (i.e., "not in use" but "not RPM_SUSPENDED yet" -- this is a
  relatively narrow race) calls phy_power_off() while RPM is disabled,
  then skips phy_power_on() on resume.

* DPM_FLAG_MAY_SKIP_RESUME: suspend_noirq() powers off the PHY while RPM
  is disabled, but resume is deferred until an RPM-enabled context.

To prevent imbalance, record a persistent choice about whether the PHY
provider opted into runtime PM management.

This change is safe even for RPM-disabled scenarios because:

* If the PHY is RPM_ACTIVE while RPM is disabled, pm_runtime_get_sync()
  still succeeds ("already RPM_ACTIVE"), and everything works as it
  previously did.

* If the PHY is in any other state with RPM disabled, it is not safe to
  run PHY APIs anyway; they will rightly fail with -EACCES.

Additional notes:

This may go unnoticed on some PHY drivers (e.g., phy-cadence-sierra,
phy-mtk-pcie-sphy, phy-stm32-combophy) because they enable runtime PM
*after* phy_create(), and so the PHY framework never tries to manage RPM
at all. One can instead manage PHY PM with fw_devlink=rpm (which does
not have this problem), so some systems may have purposely or
accidentally opted out of the PHY runtime PM model.

It's also possible this has gone unnoticed simply because "asymmetry
under RPM-disabled" is rare, and the resulting persistent runtime PM
usage_count leak only manifests as wasted power.

Fixes: ff764963479a ("drivers: phy: add generic PHY framework")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 drivers/phy/phy-core.c  | 12 +++++++-----
 include/linux/phy/phy.h |  2 ++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..287894870ebb 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -158,7 +158,7 @@ int phy_pm_runtime_get(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	ret = pm_runtime_get(&phy->dev);
@@ -176,7 +176,7 @@ int phy_pm_runtime_get_sync(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	ret = pm_runtime_get_sync(&phy->dev);
@@ -192,7 +192,7 @@ void phy_pm_runtime_put(struct phy *phy)
 	if (!phy)
 		return;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return;
 
 	pm_runtime_put(&phy->dev);
@@ -204,7 +204,7 @@ int phy_pm_runtime_put_sync(struct phy *phy)
 	if (!phy)
 		return 0;
 
-	if (!pm_runtime_enabled(&phy->dev))
+	if (!phy->rpm_enabled)
 		return -ENOTSUPP;
 
 	return pm_runtime_put_sync(&phy->dev);
@@ -1142,6 +1142,7 @@ struct phy *phy_create(struct device *dev, struct device_node *node,
 	if (pm_runtime_enabled(dev)) {
 		pm_runtime_enable(&phy->dev);
 		pm_runtime_no_callbacks(&phy->dev);
+		phy->rpm_enabled = true;
 	}
 
 	phy->debugfs = debugfs_create_dir(dev_name(&phy->dev), phy_debugfs_root);
@@ -1198,7 +1199,8 @@ EXPORT_SYMBOL_GPL(devm_phy_create);
  */
 void phy_destroy(struct phy *phy)
 {
-	pm_runtime_disable(&phy->dev);
+	if (phy->rpm_enabled)
+		pm_runtime_disable(&phy->dev);
 	device_unregister(&phy->dev);
 }
 EXPORT_SYMBOL_GPL(phy_destroy);
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index c480d6cb42c5..eeb578837b93 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -165,6 +165,7 @@ struct phy_attrs {
  * struct phy - represents the phy device
  * @dev: phy device
  * @id: id of the phy device
+ * @rpm_enabled: whether runtime PM is managed for @dev
  * @ops: function pointers for performing phy operations
  * @mutex: mutex to protect phy_ops
  * @lockdep_key: lockdep information for this mutex
@@ -177,6 +178,7 @@ struct phy_attrs {
 struct phy {
 	struct device		dev;
 	int			id;
+	bool			rpm_enabled;
 	const struct phy_ops	*ops;
 	struct mutex		mutex;
 	struct lock_class_key	lockdep_key;
-- 
2.56.1.987.g2ec0ab4260-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
