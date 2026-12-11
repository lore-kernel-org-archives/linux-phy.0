Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250C9606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 08:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VGFUZM/d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VmFx53p4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cR3ExFf4S6E9mhoVH3Slk4v8UaDnRsGHo1hOjq22Bss=; b=VGFUZM/dEr3UK5IXes4qguD3/D
	vN+Ipyvbc4O+3ze7bu8AzrJ9OKAlJcVEw0dFJ4Xd0dUeLHNjs7aqVjrQksAlHpWnUHPkKlm/PT8o3
	6jt72PcGj6UqopkfVxXv4JnUP3yv/rB5SHGodW8Tl50J9zBm5dRpNHlh0uGmlVXw1vUgpXSkf7V1V
	w80HGSMt1eBsWMxjQ7w8K6ah5qWqHfKoSqJPOU3WL+erhdQYVynH+lwUtGdZXFKDfyqnS8yAzEW++
	UsBwN1CMORKOJFRC2OtLoEFDzYWA56G+8iywlHh2d/kE0qc0tiRprLb2wnjCA4q4eDS4fr5vngy4x
	Dq8KtmSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvbA-0000000017O-3mkn;
	Fri, 11 Dec 2026 08:03:24 +0000
Received: from mail-m128124.netease.com ([103.209.128.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvb7-0000000016u-2hyp;
	Fri, 11 Dec 2026 08:03:23 +0000
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7092d4bf6;
	Fri, 11 Dec 2026 16:03:16 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Niklas Cassel <cassel@kernel.org>,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-phy@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2 0/3] Support using internal reference clk in SRNS mode
Date: Fri, 11 Dec 2026 16:03:08 +0800
Message-Id: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26420b94a03a4kunm1bf4ae87219cc6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ08fVk5NGkoaTElMSh5NS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=VmFx53p4yagS9lO/jYatjAjZ9EbpZ+Vh12irl9hIFYXbNQr8o+29UHpI8WNOZOsdTEOHwErKURF5ANIRFUD6pRGROs/ZTaV28H+Cy/bTv66Fu1ufClOmTwoGwefOxSW1y6siydYu2+e+eZyzzoLBHS4Z4f9fEb/JDmZxBWyJvfA=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=6PFDCA7+MNb1EGZaZt1wzEvguJ6DMr5xfhYUbCHQA5U=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000322_242933_8C1C6E38 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On RK3588 a PCIe3 PHY port takes its reference clock either from the
external ref_pad_clk or from the internal ref_alt_clk derived from PPLL.
In separate-reference-clock (SRNS) mode, allow a port to select the
internal ref_alt_clk instead of the external pad clock.

Patch 1 adds the per-port DT properties and lets the RK3588 PHY take the
PHY0/PHY1 ref_alt_clk gate clocks.  Patch 2 programs ref_use_pad per port
and rejects an internal-refclk request when the port's two lanes are not
both in SRNS mode.  Patch 3 describes the ref_alt_clk gates in the rk3588
DTS and drops PPLL to 100 MHz, the clock they feed.


Changes in v2:
- disallow the internal-refclk properties on rk3568
- require the five ref_alt clocks when an internal refclk is requested
- program ref_use_pad for both ports unconditionally
- reject internal refclk only when the port lanes are not both SRNS, on RK3588

Shawn Lin (3):
  dt-bindings: phy: rockchip: pcie3: add per-port internal refclk
  phy: rockchip: snps-pcie3: support per-port internal refclk
  arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

 .../bindings/phy/rockchip,pcie3-phy.yaml      | 44 +++++++++++++++--
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi |  2 +-
 .../arm64/boot/dts/rockchip/rk3588-extra.dtsi |  7 ++-
 .../phy/rockchip/phy-rockchip-snps-pcie3.c    | 48 +++++++++++++++++++
 4 files changed, 94 insertions(+), 7 deletions(-)

-- 
2.25.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
