Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C5B606A33A
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 06:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1srkfG0c;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GfcRQ8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YuuwGTi2/K29lAsQ0L5NeWmnIJPRz3D5SOTbLkY3Qmw=; b=1srkfG0cNgTl7H/4PmbmWXOGm3
	Rntxc71tVL9OjxlTZcJVCSt+39YroPB+7/1yf0vk/NMyPnefx19ecFtZ64q1wYCJH4zhLvGKjHhGF
	jZK6o9lwQxAhlB/kpy6J9K5ex9+p/v/gZbZGUSUKEM6W1VghPFYFdyDUuRMKRtq9s3GuqIrhHQfsn
	mAy1XN879yR60MhPajS5exNaD8lncTSpEKTnFoROkOeZzmYCfYshD3dHgipMxb1ZJwAGqu3TXPjRM
	Yj4gNtLnz1chBWyog8mn4W5Impi9pYbf9YrtvcpvYnfU/8IvO1DsxUoxhRWvS8JVH9CY6P5n9Sfim
	gWG7pXJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0I-00000003RTN-05IY;
	Mon, 30 Nov 2026 06:36:46 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv04-00000003RLS-3mTY
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:37 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cddc250d815so3787428a12.2
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=0GfcRQ8dKrSSFGpx0nnXPgi5iL6iS1gwqc3Yc3WZSM3UtD0Sowu64G0AvtTx83dlly
         fHjSX9gAYyDoehj/AGyfxlQ2JjgJgyLfhu7l2y3odQFN8MG1AgPbSbHNBO7nqNNQI5Ii
         55Ti1/nKv0XF/tlPeQpsqF3/Lw8V4nV8GMhSkcQyGxJLBrONDDDIU4nqki3+M26Z2kw+
         EpUNKcj4qw/TcuwJyGWiGGP2+/6R1FCoFwzpJf6TwM2L2ygD0MWyJLQytJhxspYpqDi7
         Ow5QgVWREUc4uYEjab7m6N3y5746EdnB4V8+tuVPxo1MyXT3l/Uck4mnOG4uMJF7iAKU
         bTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=SH5bDMm0WNydu2ANV4Y6Q3vaSt8Pm6MqkriChdElXjIPAY0OoqrUT0cZegi+8sUJG9
         Kiz8d0YKi4QDuGhxDjWi3J+hdtPjT0B/Nk0G6amIjOKdO74i/7nNXtLNEVhfiUrIXCXn
         ep7LqhN4JSPZlLIJ02cXZvVz2I4F6HxHAg4j/r0LkiRjfajfy2b4BGWDGRbD3UYNQoUb
         wtfBPRqnEgdilyWXTgjKflIhwDoHfeAxXq5tZIhHob9GLah8V9fsv6mFUE7+hoWxKN/1
         7FbImZz2NRuJeYb60gQ5R2R86BAz/Q2dmITeb9Ok9QThPEk0PVC45Bq1iKc219Ftruva
         Zvhg==
X-Forwarded-Encrypted: i=1; AL+hErFEeIoWdTvKGegJ+1bH2R/e8fG1UspQFr+hEs5P4lcoW91mauvRp2jefZdvytu4CEezOTlOQ2ZLg3w=@lists.infradead.org
X-Gm-Message-State: APuU4Z9DznBVmGvE689HF87V4r12sIKpJ7c7L2Xedi6ORo9EbAiiws3c
	9B3u5J9XBks4unNWEWAvee76wAdh1mHw6/RLzNuKAfp5iPXrPn75Ruue
X-Gm-Gg: AZFdTZeb6WvrfSj7eB2zhKYSEtEdTXmPuugk/qr+kV+gMI8SQqDbKJqIRx+JoeyEDYy
	DryiqcXt69NHxVDJXWa9jfdzuxhnk3rVZ8iCw198CbJN3VMNB+A8dMDbqB7IKr47ANeFqHBDkNM
	J2LzitL7vxluTm373jVUAA5XqlkblWJBRQIQf3VDoljenJNmBwaoUaboBXUKWeDANWaJtfNWXOI
	PMqlFaFqVB5PlmS5cVsDDX8m9m76dO/PlRjKDlR0qaVPfls97x2QG3ghN+SQHxT5tdVztJXGfFQ
	/ZVaKlAal1mQkM44D+BO3nZ0TcLWnya4QC26qvnqDVW1bDuEwJl+2JClKzhPb0EfIy+GZDbqnuG
	YYo0YQ6OiL5/vDeDOUsKDIg7v4XQZCbh3VOK9aYarkSDtcGw+tmf2S1Syqxc9eie306ry7ofqRk
	6/Ntvrt07lVuJr2uCvGL2Ak6xpXUSnoYqa8JggXW6xdNwZ9gnoSpLB+7R/IchT8OWYw/rXj3jQU
	psEvLMstJ2s1LP3Mq49DKf2sucrftNge1Tj9Nj3zEhAfwnBS4UAb4mxnzzsDJGne0ag8uPAnQAp
	+KvBKW0DEqh4SxI4AsTMpfInW1DS7r//J8ERyFT90fhejYSD
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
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
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223632_937828_A0A55FD7 
X-CRM114-Status: GOOD (  13.96  )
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
