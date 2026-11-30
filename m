Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF3606A320
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 06:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lz7AzI2T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYkMI4qK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hvnr/OvQWUEAXOeTlXSF7HojIoO7urGlQ781L4W1dqE=; b=lz7AzI2TgdSy0eOPmczrZSS+ro
	ZyxjCjRELu5MD6CxpuFky4mDFv9Jhwzayvx1uJpzYBibmS1vrtpr8q7dgxfERj/zuogKv67tuE1wy
	6Ai3kG/BpVQr8xxBAQ4mkKqzd3std8jtQgcvjQ+h4DByYARY3njqWfVf1iCWANHKH0B+NgAdEOyJj
	7itFlfeHvppm33wxLc36tT1gCzTDDv5YJnt3+mw3UTwOFgBNCwMF7QnqFuch0L1tZIe7Ft3UNzRA6
	dz4XGo7W/uM2cllYE989dmetKzW0MlswyMUNQI1uZz8agbxJ4vuhwh3aHTCoY3yCKmjbyY891jAxS
	wPTXv9/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0I-00000003RTe-0Z7v;
	Mon, 30 Nov 2026 06:36:46 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv08-00000003RNe-1azp
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:40 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cde5a7d79b0so5133548a12.2
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=tYkMI4qKqIWcPMoZi9pRi7s9Ah8aDs2fPAKQeXAhHnwncjZ0YXGKSsLHNBlLtMJiTF
         5lyKmPRN5hXHSOs9jfL8A3uwilPmMJQPXdkT0RFg7bJU3NX9ami8UGer5UBZpJONqnDj
         RnSusiY+ilEwR0QZNpXHeuC6cmLPnA4OnuUtaMEVzwRNQjhOkMzjwrTsukAPAApsXZUG
         Oa/PV5yqM3aNPH9gCpihMwVvyr9ztEjWIlMygXGHqngyMr4JyWdm7qWEReolwzuVuQBN
         5ctzU0k2t5qP9TVQNun/TUx7EIdZE2zAd1zDN4dJ88IR/SUQ9dVRTz9KVt7eX2bviY1h
         6xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=ub7e0E1DE1Qz+v0eAokupdrCUB/Rc1W2E1FLBygyapd0SXjhcXrFXMN2vzNXhTOJlM
         D6jAtssDrNd0EB0ehlC2DdmXWr5rDVjJbI76im7su/bpwbYXYOW0vgc/ritNqNQEDTti
         DsRmHG+j95rOw5sNFeZ5MCiQxplNdzQRCTxd/0BGc+eTEN22LohWxVUwLwdV2m9MwVq3
         fWDnrocTMR/8IagOKLOQ+hv5RTjEhIg5kIqsFbqmFjMupHhEPO+OpX0p0cgNMOZhViHy
         KqayWUHAZ6VnbNr+8N7NCypsJDrTa+Xnub2YoOATfFBfLXTh2eJuSzoQvrMfnzfLDn7a
         hMSA==
X-Forwarded-Encrypted: i=1; AL+hErERaKM1eBUyxR/f72c72LlFD7GKF2xg7nywjD4BilmR8lkSqtx1D1FO29cLZqbymNGToxgVY/IxAkU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8/4u4GwYGdq8hvxh5MLNMyB7tkA+hfmOIUdGe9SiObFiXppwWf
	MtlNs+oQ3hIrvhOSQ/LpR7UPkD0mFPQtxU7sF1YnKYQCqQatWZqa9SuK
X-Gm-Gg: AZFdTZftaCo5wMVsd3s92BGKRazBFwR2lubIGsi2NWXiILtsltRS+ih4VBukUGyZHLJ
	UdA6EMDrNoXqvoVpO7rblsW8BjehSI3BJi8uLOfHI5VGAnvBHC1U/A492FVESF+ZSvqDoAMR3C+
	LF185eHx2G83GpNWT1s+Uxj8DNMfZzF2ROReh1OFGdk9/hvBNj90rgMzFQm9cXOi9c621EiUKvZ
	zhQuzrhfHo1vha4CTudRdH6t6swEjz4ihgDADkas8s6gA1hHhvN6Tt6mv8x6YHrGjRcI2hoD0l7
	HWAmqqVKbMkUWkQXpmgEu5UsXIiMi0I/4uH4ddrc9qagA5rAQeoaZSLDyb9zc4A4RZc3bteA6Cc
	j9zDfWDV93U15mlyDaGJrbe18s8TGjFx+YHmo5giVpm2U4bbmXIbcxyvoNaCOf6YcjtfoycgvRO
	MfYpkDQ5n92GaZ3c0ydl8curAETv32sCy0bODB5fc+NqM7gbYZPMzzvDgP0whiUUSaYcDGxHiKc
	VFfJbclOQuhmwgf1R9HyDswCaw4wbBpUMJ75uJ/fLrjVsYZasTBNBsoNt3ulYYTF7uWMI83wqa4
	cRN6o6Dkkj8jX9ejvCtUwB+C5Wc=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223636_523011_368FC06D 
X-CRM114-Status: GOOD (  16.45  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
