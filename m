Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1527A606A68E
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uwzy5Jyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NWVH6aVCm3RGPy3GOaKAa2AJTQhMivpu0Ef+eIeHUbY=; b=uwzy5JyluH6UtAMxAqy+0CAYbp
	wYvno+I1VVWwJtQuTXkPo3xqmP+XtxAJz9J92ocu60H3MShON3mWCuFVIMU4ZtedKeRA2UOEZ+ZgR
	1uv24fsZShZiaCQDvtCa32XtyrcULKsRfSuj1mTWSgejVhUQ0Ur5hqFF3uKq/FDP+5ULnEZDTSHg3
	S9PVXGRcla90f7xilYbRKlZENkqjHu6eawx2DTYtw0k9TK9SjizusZeUHNSqeLuTws/miGMsv0lKk
	JL9viVWOOhdQe5Dmcqw+QkMdlwZElTT1PQcVLd+i73AIeVUr7+0fxCn2vHaV3kT4QMPHWGYcDcj71
	JQrFSrpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSC-00000004WIs-2wqR;
	Sun, 13 Dec 2026 10:05:16 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRY-00000004VJ2-02j6
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:37 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764725e9.2
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=v8+M2iS3lfQENvGnHBhDwqFfsAYLv5aisHe5Y6NBC3SWnsthcIpAyKCaq/8WmAzWHU
         rMDBpmkLQaxhD9MdymYPLh5KQ/waWpAylP8mI0c00opjvYs4zpyIk2i6rdZTvMuzFFbZ
         cXfosCkDigS4BpHq+g62OGwLWW/vM9OrqL0usvrkD3JXST4XtHx+WzTeH25mwwlp8vCJ
         KAvX8lgkqf88ZEABN5D3zzApmAN+5P3suEUjlHDB1rrxCAtYSO8BhQ1LO25W1ljz+FO4
         ZvQdtdJvyQkFkKOttd03BK0Zt/T3Q+GTVYNsFiHot6fmvYK9ejhPEHLYLCB1/R/LWt3Z
         eEqA==
X-Forwarded-Encrypted: i=1; AL+hErHhgHNSnxRxatxgrrMZXQUCjlTJT1RqOKikrFOD/KesCXr0bg9IDPwaaGJUWJCWZPeHrFp0gANiGUw=@lists.infradead.org
X-Gm-Message-State: APuU4Z90iIZ0IcMiQ77tu6zD224nOlMstVeL2BcfJ6yWUK/IZ1Bvd+n0
	hplnweeVMdCMEyHRrwQLBmptvk5J5hvm0oKamoXDiTEhc6xHVCSn4lQE
X-Gm-Gg: AZFdTZeKsqYnhMmAnPkh+ikvUXEAAxghSVguz+1o+Q5Jph7Xv5+yVLvdnXz1HkncBDA
	hIjd9l4oGJ+UIGLykflePmenorflVHvxjaOxcWmukRjSWnWeOblo8XXQHYXYTEi2nO9ZkFaUL0Y
	uJFNkVF17pM9d9SKUxocJQTUIbsoDXnPlxt6SHG1P8BtnBpiJHWysp7/9OIBWZhJTcY+dsgvLvP
	4Mzioa3ty5BhV7L5JUqMNlqI4DGOkPBH651Qn0qyl4MHQUqt3q7FXoBDu5etfcSTI3uuhqUYhWL
	RVMDA+kQM0wHQk5bPjvFy8F6cLJNoOaHK/kCnB6DUc/pjjHvuB1JNKYSBNZFHcgtolAexZ2HZCi
	anBg5BdA0il3BxSihs+WgrKJFDYdvvAZTDrfKspsOUxRjSsOpArZH9TQ3H4MsFzmH6GWGEwrUf7
	8vTw6CkAGnmkrYN1jaAOMNV9T4inZwzSdLqgKGC41D8nMqCtghgQf+prMBjTm20Of45eK7buoUN
	GgcwGurgn70GODU28AZQDylmjKcYt43ilFzOQGFM/LGCE/laODAhzrdzDwZRGJ4evnDqMrlmF62
	E6xmL19P4QP4ScuaGYlMP9NDgRFSgLZ80DQHXOBkTvST7KT2Jesej18zeJGXzbG1sbZ86v8wM0h
	VhlolrX7uVmCFEiJ8bJCcj+u9
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020436_108685_AD7C888E 
X-CRM114-Status: GOOD (  12.19  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
