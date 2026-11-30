Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829BC606A692
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 06:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=at8+o13H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lsdyBm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hl0bfeslV+pc6seTde96A6R7PfJeJhBNK+PT1Het+R8=; b=at8+o13HQjvV69fzt0q/06letr
	Vp4f7V1OK4Um9cAf/vgCQqHNNkBx6/QjId1oaIiXWtqn0xpxtsdcm6zvgAB7LwgGPDq2BRN8CbOc2
	8f5CN3VKB1GAOA0STCH3Cc1mVuACC9poSl7bEq7hQDrD2a6x/dWTC496oGNLixGyf+vEICXI0u3zR
	oLKZUJFHZo4LLJ66ihhG2orFGIynCnFSYXb0+ml7SON9Zv1gfkRTajLS+uWfsXnMgwHdUCm4k8eZ4
	TbNc7zOsrF8apMMpDF8b32oiRfD7zYotNM2EP/pSKYG/2bRRz1zSjUoM+sbj3+mycKW93PYAfK5fu
	t761Pizw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0I-00000003RTn-0sXr;
	Mon, 30 Nov 2026 06:36:46 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0C-00000003RPh-0die
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:42 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso4877573a91.2
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=0lsdyBm309vlO3JbsoViAcDZTObxjtciowYM+ScugjuzLF8dsblJRUtuakIfluBchc
         UOojFP2Q6xPGJ/rRmJalb2IYo9revimAyJrIVF4oaCKUbOx+oskIl3FOPZxY/fWeIPYU
         POYStEzJCd9psyKAnQ7yUQxE6iQu+fSF2PisTh2v0OVhWiiueP23QZkucJogXsBtek0W
         R4JaIy/ICgO8mSdJTssEkz3GQB1P4xDElyujuR4bor1iTBaB5cCNlCNbc91/y2QXHrVv
         EyICKgPofh6+jdOlpF3X0eKkgVIIeBQXAR+j8LJALfkFpAzwZ+L4vc19jDg4inmkDGgK
         81Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=Yf78BxRCGgw7PvEyVSEjBfg4TSFHSi1VHFIBj3WKVU2m+7uPrMfs/1vgY3/mgSOLiR
         CECrA8D5CHP62JRljzA+3zoOPn1wfKx7KJlHWWoe6gSq4WE1+UC9SobTnZ93nheDmse4
         fEpwEbVVrJBJ9ZZD7knOHWZEscozEjuXECJDSFpFAxcFLwcrEqeZvBl27g5SiginJaJX
         zYFac3bxrUKgkDqrnzCLn6v/cUgkfR08J7RYy+HjbQ9y3YrlS4GPJM6Ky7LrdBZfmbPY
         IM6RPknZk+N6wGFA7EzbzwQbcfA9U3sQtFOuyO5cqSPXn/tvQSa35nkqI2NzDPcsRJul
         9HkQ==
X-Forwarded-Encrypted: i=1; AL+hErHNap7vMIctWbEpj0V73PtXbSKf9jPyY6ZjttdPE71ilDaegppI7k65KzQEiflFwjP8Q/D/KUPGVk4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+Ch2MNoVf1WDaEaP5/PzIRHFDuA9p5szKySyitqfVHR2Hdkx1i
	VCOwrHlXVgP1zbv+14cUPBL2JCsLzIJ77QIgcl1YoSUhyV9rQcJYGBr6
X-Gm-Gg: AZFdTZd+mzJAP2QEd5fDHAKsYeIZZ4bwbrsaItUM+I6a/8qE/f59qMapMT3llGwGZ3x
	fafaJFgbKLy10BuOJcddPoc6AzEYkXMe71868D7fauLDoDdwafv206wmipRO22+9m7TTnIAIMZJ
	ym3m+N7f9/jnGyev4yI5DLgsfjisgg58+DEsyQ7L9TtOs7XCwFUtRLTH+0oJw4nHQI0jGUR4M+y
	cQQysvh0cPeBtY5B+BwjhWkyE94uFHfQNBBoDiDxezxkHC/yXflTfrjWPdcEeLs+ekndUwhOCyM
	5i1EXrHNPp1wSt921Zd6GPwafgQHPlTAVN72H4ujqA9yOdzDb8CwO1Rw9Pi75dPAf7e109+U+Fm
	cFtBea/P5Bo1rc/lqdenLemzADfC987zQYWIeFvgO23KoGh28pmBoHu7tfR58a26f3YiMCLTt8G
	pTy+IDwet0SrWaSYpq80JNOa56ZPTyjX7jCn6bOhKPUwwcPjx8fyIwpg/aagyKdLpQKiGvoOFxF
	DInTEOl8FZmzcOcJ2FDgot+m2U0MDewPMBZekSvTHaGIQnLg59vi40ASCZZt0qzrJufG/QqUdrC
	ATs8xNBECB9GSoEDAV/zMq36+iY=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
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
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223640_398178_A380053F 
X-CRM114-Status: UNSURE (   9.68  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
