Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340DB606A32E
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gZ9SlRS9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=vs7MicMM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sg/pohMvVpgDpakh0LX79C/nc7ECuLs8X/anxg/OlJE=; b=gZ9SlRS9Hg37aSDwpF1y6wmqnL
	dCGK1EAKaUK4ktdAk8Vqt8O2oU+0GGm1RhYW29Dg2CbJLk1keNwvhIw+fQj4A2nVA/ud2gXOpeZgu
	Ls9yXDDWxzgEIMRRPXGDdwtw06xzt8Hs24Bgq6AoYQKoBYZ2UK8XnqwnJ96GqnEGPiCIK01oSztH9
	YLY3+JD1hlX3sx2ocVlezNdKeNqzAPm8iD2qPQ0u18m3du7iFOg+3y17uNItg550tQ5kvBNNEi1is
	d5ZfTdT+JBn7iq7kwYKycPIa4Hnub/W1ruUXj3QjLFnPGNZKj8YTexyhilaAavbKElZQ/algDwDsm
	gFf+qu+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXYs-0000000BOqQ-3HHg;
	Tue, 15 Dec 2026 18:47:42 +0000
Received: from mout-p-103.mailbox.org ([2001:67c:2050:0:465::103])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXYp-0000000BOpR-44Me
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:47:41 +0000
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpmJ42T2BzKmCt;
	Tue, 15 Dec 2026 19:47:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797360452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/vXWVHKO65jCXZHnLf4dxlCqwn8qoMwSej/pttkFWNo=;
	b=vs7MicMM83Y4Ey9i/4iUKqBSMRen29tM6dOrtSSl3KR74uCFHMbxs7kgrIH0oKf3OokEJw
	aWFJ1EJcoToydU9V15+TyuXwfnvVqUMGteUUomRjN2nWuuo03XGkGvceRL3A/LvVDuR+mT
	iNo7G7YDHaTqgVL/Z1fQ/EBbKiN5CBQPFwsWe9RLiu+ABGRgOkHxCQRgFWSEAFfbjMvs8V
	cpaKk4rnSFQzRGs6JAgq4B8I7MxzT+rsFB9MWhkvnAfU5H9x7pYMnDy2uSb5wifuwBB68Y
	lJNl95g3jCVhpvRdKBWSLMFjEYtM+L4Dwc2/G8YqdCYs65chLMjuGh34p0SllQ==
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
Subject: [PATCH v4 0/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Tue, 15 Dec 2026 19:46:20 +0100
Message-ID: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: ede63a09e3eb27127ed
X-MBO-RS-META: 9k8bjy85zzc15n7j6si3ynk3frywxq9m
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104740_160792_2BF35691 
X-CRM114-Status: UNSURE (   8.66  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/phy/renesas/Kconfig                   |    8 +
 drivers/phy/renesas/Makefile                  |    1 +
 drivers/phy/renesas/phy-rcar-gen5-mpphy.c     | 1057 +++++++++++++++++
 6 files changed, 1250 insertions(+)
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
