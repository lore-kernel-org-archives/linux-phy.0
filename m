Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F423F606A683
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 19:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TuW2FCAA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ou/sSruh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/WLrDV21B4twDwraGMqBXH2J2Xh5KVxIFiwfCy5xzww=; b=TuW2FCAAmNmuAIxtE5r2GOPcpu
	7sgxR1gBAgBiOLhSXSO+68UGtVDYhovDbYV/LfsUmN3kE+OJ7msj3wGgQd0jMAfbXSq/jMDJEWT1A
	w1gtK+azUN0RFDCJOd2JDi5cpjP+8YWqzIeHkIsJWqeb9PI6yS47TkZakDkHvSdr/uTvwVVHGaMoU
	2RkkPix3vPCyKLHCOkIzdYuag7oL1SeOBJc9uM4lJMs5oGEEUvg4ppMukrtGlvEshA4PiBq3ySx5a
	/qvb7wTqjEGYmvp8W6FNEfdw0r8UBj3O1enMfiGzOLs4ABczWT4gx7sX1Hcat0Cq18/AvNuwU3RnY
	QWW/sJFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyj-00000005GkI-1o5n;
	Sat, 19 Dec 2026 19:20:25 +0000
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xezyd-00000005Gjb-2koH
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 19:20:23 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsDr03pqqzMkyp;
	Sat, 19 Dec 2026 20:20:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797708016;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=fN2vif5SxwBHObwWFFNsQ+OSpeAyuHuW87XDS9/oZKg=;
	b=Ou/sSruhctfUE40smRfKo0EGZZV8EeT5c9tEg6VSE3SqbK3uCVPylQ9clfMwM9Xc3zfITO
	Tz+lavnhIRierG0YdWtPJu7xQc1Yy29IN/F2fkD337H8UfpWKBKL5Ic0U5WFvB3lbrFM8s
	ILNaI5orIkFcFjCw/lJ+sRUTFDaCn+sT8VgAYhWCentMS6AzMhmOeSUSrGZsnfEG31fxyR
	05D8S47JV6myoa/OW+GdxM19KIt9wtMTjp/5IdvPmQcsle+YBizlft47V2mRFxjjaoPlj2
	p8DvwkYaR+3tWk2WqMNeqC2P3zuXKdhPX8BpRh6B7eo+qaRYu2fzn6mTGse2TA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v6 0/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Sat, 19 Dec 2026 20:19:25 +0100
Message-ID: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: rz96h9qhhx3cdagsh636mzhksasg41g8
X-MBO-RS-ID: aad97a568793fbbc50e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_112019_912108_B77AEE07 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Renesas Multi-Protocol PHY driver for R-Car X5H (R8A78000) SoC.

Marek Vasut (2):
  dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car
    X5H
  phy: renesas: rcar-gen5-mpphy: Document how to obtain firmware

Thanh Quan (1):
  phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H

 .../bindings/phy/renesas,rcar-gen5-mpphy.yaml |  150 +++
 Documentation/driver-api/phy/index.rst        |    1 +
 .../phy/renesas-rcar-gen5-mpphy-firmware.rst  |   33 +
 drivers/phy/renesas/Kconfig                   |    9 +
 drivers/phy/renesas/Makefile                  |    1 +
 drivers/phy/renesas/phy-rcar-gen5-mpphy.c     | 1076 +++++++++++++++++
 6 files changed, 1270 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
 create mode 100644 Documentation/driver-api/phy/renesas-rcar-gen5-mpphy-firmware.rst
 create mode 100644 drivers/phy/renesas/phy-rcar-gen5-mpphy.c

---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
