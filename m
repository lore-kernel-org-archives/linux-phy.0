Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB24606A334
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pm86zIAT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioUR0k9x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KcKz0yP2RJGFxNkz7+53VsY9oQS8elUzRalRDtd0aGw=; b=Pm86zIAT6MKzspJuPsuTDpovJv
	8468QZoQS3aq7MKUagSgqaTQ/zfOhfVhVH4Kb5hc3OkXuMhHYAzxkperyrvfGtfgBdT+zgpOybhL2
	XvlY9VrsJblqKYYhmFNzuN64EsyxYhEBBdt53VoEOjO5BxZ6sHk/nWdFuVwW4RAn32Nik9eBhYLyA
	PhdgkskMNloR8BxFOXX3ukTpFPdQtWg7nDO3vH0T/XzSpX1dHL35S6Dco80Sb2K1eSD6iS3r4ORmD
	woJsCpbQJLDTK2Q1JsyI/beCZeTNXlK94pZ42urVryjzXk8Y74HFPn468SzKu75EK6cZWu09z3y96
	nV16a/vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBX-00000004GPG-1T8q;
	Mon, 30 Nov 2026 11:04:39 +0000
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBR-00000004GMf-47oa
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:38 +0000
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5eae1276409so3584413e0c.3
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036672; x=1796641472; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=ioUR0k9xjLQJyNn38vnuOpKQboGkxYKL9YAt1o/LgxkMd/wTEFtvQ36KI44TraxCnQ
         wssKinby8wgr9SG9BijGrVX3bjAdWCbQlTHfhBA61jwn68T/tJ4lA6LL142d3niRUxjt
         CnugH4iCs+VjCJOPkiHP7XZO/BgZ7gUaRhrivjoMSQVZsUAVOGOBLB8s0lN+yDSS0Eg9
         hN60omZUVH0QX8ZIcLU6BtbE1CVsxmWZ3wllkJRzLtcOF0ZGlqP9hbDV3TV7WUWDLKCC
         ShhJJo6Qin+FpA5vQBvoZAt2dSNZAC2AUf0+XT+HaJsmZr9zd6QePwlnSzsKmhX1SoFD
         8s4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036672; x=1796641472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=AESO2JE0fgvAehsqNfw5pNsjgvqO3d1IssSDSatq2GMj/81zxa5S36uQ7FtuXUPn14
         5M1ByR59aVpveHC8Kiz0m5mBibQmJUpvLL1OrnYHXZud/WXHnkV6CO9VF5TNpxiE/SOa
         fdhmewSNkvs2mS9XakYWrLLYppNBswqk7Ur7C7c/p3/tgis0guTvkhg3CSAi3ZcrSRBM
         p9Kom/WN9SyoVD/j2FY5QFHOkS2iKuHqOeubC721jCjRlAOPAbqLWfltui5eQuKxx3/j
         jIqgqwZYyAm+OjVYKSsEwewRmULc6RcPmU5libsMdJtQ7h2aqgK1RNhlddH8z7HRfr4/
         ef1Q==
X-Forwarded-Encrypted: i=1; AL+hErGFiCSD4UkSw144DkWHLKAb+/1sy3eH6lAmJyNPwuIjFXojtqQJp3KOiZZY+BqgH9yLgf9Wv1WK5Pg=@lists.infradead.org
X-Gm-Message-State: APuU4Z807aDqmo0ijScp+w8ia6jRylJADPy/Oz7K7uYTF0BGJXwpe8Cg
	U30T569sxPaEjk23fGoJdYVq530K47C3/pKuaEXvbElNA5nak2UIBgYg
X-Gm-Gg: AZFdTZf4/mE3x5cuK0efgmoWUp44HZvYnV3Puv1/GdxDg/Bl6GVfjDUuuYf6bGkAmwM
	2/CS+Cb3fhj9/yq52r1QOYs9PFvnHj9ReNNGtOeKYyRQN31IEqaFv4tftSucshhnzU9ZhVyXgQu
	Sk+2OeDmBv5KG6sy2Ee/nGd7SL3j12LyXUSbsYo0FakQNdp9ctmQt1uSBh66Sie9a7EEWB7aXvI
	0v5ryR9z8ff1Lxa+KX2l2p1XSTwHeWMBcPG3yRD+7/Xrj2MLI91yLZm3gsCRixe8c5WPBgcwNEQ
	+NRe88mIcJg0VqG/J35tPVcAAWP4FXBPKzcrn563Kh3V4yZBAWkb5f81wIwHJPPYINZiw3DOkuE
	CBw6FriWz4Va4yHOfDpLfFWDzn3Kc6aJihjJCl7r+k2rj1xaL4W8dgQ5bpf7Oh+Ta4YDuPLmHFX
	PXTYzrGBXdtZhFWoXw4/r+ixqgZ2Q1PyIv8Y4dutSlb6j0hokVLXP7p8E5Z0g8KQRhlmmpRVCBk
	ySvt5UG6Cta+RH6bXnBWBwWBi3k3kT9yy/HSn65DujH9oCD2nVAaWO37HOs5CpGvicRuxWLH3ya
	d1VZtgXUlVKRgMxBOP0KyQg27sWWMgswQsc=
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id 71dfb90a1353d-5ee8aea71dcmr18754006e0c.7.1796036672409;
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:46 -0300
Subject: [PATCH net-next 4/5] net: ethernet: ti: am65-cpsw: Add PCS for
 10GBASE-R ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-4-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=5726;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sBTKx+zoPMH/xG/dB8umcxh7knGN17E8WRAQP+gC2mk=;
 b=Tf8c6cRJIDPiWhIjO2x0lmsY9ZOMeotusyWfIgDCoS7wVLwnXAXnsDYve6Rshi7QZEhlkPdNc
 MivJWor+sEUD2lwwfuVVGT2gldGHGFGeMdkzO/JUeItFIou6VfWcmap
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030436_925845_7C4908DF 
X-CRM114-Status: GOOD (  18.47  )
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

From: Leonardo Costa <leonardo.costa@toradex.com>

phylink manages SFP ports in in-band mode and takes the MAC side link
state from the PCS, so without one a 10GBASE-R port connected to an
SFP+ cage never comes up.

Add a phylink PCS for the 10GBASE-R PCS (PCSR) of the port, reporting
link up when the PCSR receive status has block lock and no high BER.
The PCSR has no interrupt, so the link state is polled.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the
AM65_CPSW_XGMII_PCSR_RX_STATUS_REG register read in
am65_cpsw_pcsr_get_state() may need to be done twice if the
RX_BLOCK_LOCK and RX_HI_BER bits are latched.

Checking the CPSW PCSR registers on the J784S4 TRM register map, these
bits are not latched. They are marked with "R" in the "Access" column,
while a latched bit would be marked with "R/WC", such as TX_FAULT for
example, which requires a write to clear. A single readl is enough for
this case.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 64 ++++++++++++++++++++++++++++++++
 drivers/net/ethernet/ti/am65-cpsw-nuss.h |  2 +
 2 files changed, 66 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index f04ed95ba2ca8..c49e3db7f5852 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -45,6 +45,7 @@
 #define AM65_CPSW_SS_BASE	0x0
 #define AM65_CPSW_SGMII_BASE	0x100
 #define AM65_CPSW_XGMII_BASE	0x2100
+#define AM65_CPSW_XGMII_PORT_OFFSET	0x100
 #define AM65_CPSW_CPSW_NU_BASE	0x20000
 #define AM65_CPSW_NU_PORTS_BASE	0x1000
 #define AM65_CPSW_NU_FRAM_BASE	0x12000
@@ -85,6 +86,10 @@
 #define AM65_CPSW_SGMII_MR_ADV_ABILITY_REG	0x018
 #define AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE	BIT(0)
 
+#define AM65_CPSW_XGMII_PCSR_RX_STATUS_REG	0x00c
+#define AM65_CPSW_XGMII_PCSR_RX_HI_BER		BIT(31)
+#define AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK	BIT(30)
+
 #define AM65_CPSW_CTL_VLAN_AWARE		BIT(1)
 #define AM65_CPSW_CTL_P0_ENABLE			BIT(2)
 #define AM65_CPSW_CTL_P0_TX_CRC_REMOVE		BIT(13)
@@ -2160,7 +2165,57 @@ static void am65_cpsw_nuss_mac_link_up(struct phylink_config *config, struct phy
 	netif_tx_wake_all_queues(ndev);
 }
 
+static unsigned int am65_cpsw_pcsr_inband_caps(struct phylink_pcs *pcs,
+					       phy_interface_t interface)
+{
+	return LINK_INBAND_DISABLE;
+}
+
+static void am65_cpsw_pcsr_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
+				     struct phylink_link_state *state)
+{
+	struct am65_cpsw_port *port = container_of(pcs, struct am65_cpsw_port, slave.pcsr);
+	u32 val;
+
+	val = readl(port->xgmii_base + AM65_CPSW_XGMII_PCSR_RX_STATUS_REG);
+
+	state->link = (val & AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK) &&
+		      !(val & AM65_CPSW_XGMII_PCSR_RX_HI_BER);
+	if (!state->link)
+		return;
+
+	state->speed = SPEED_10000;
+	state->duplex = DUPLEX_FULL;
+}
+
+static int am65_cpsw_pcsr_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+				 phy_interface_t interface,
+				 const unsigned long *advertising,
+				 bool permit_pause_to_mac)
+{
+	return 0;
+}
+
+static const struct phylink_pcs_ops am65_cpsw_pcsr_ops = {
+	.pcs_inband_caps = am65_cpsw_pcsr_inband_caps,
+	.pcs_get_state = am65_cpsw_pcsr_get_state,
+	.pcs_config = am65_cpsw_pcsr_config,
+};
+
+static struct phylink_pcs *am65_cpsw_nuss_mac_select_pcs(struct phylink_config *config,
+							 phy_interface_t interface)
+{
+	struct am65_cpsw_slave_data *slave = container_of(config, struct am65_cpsw_slave_data,
+							  phylink_config);
+
+	if (interface == PHY_INTERFACE_MODE_10GBASER)
+		return &slave->pcsr;
+
+	return NULL;
+}
+
 static const struct phylink_mac_ops am65_cpsw_phylink_mac_ops = {
+	.mac_select_pcs = am65_cpsw_nuss_mac_select_pcs,
 	.mac_config = am65_cpsw_nuss_mac_config,
 	.mac_link_down = am65_cpsw_nuss_mac_link_down,
 	.mac_link_up = am65_cpsw_nuss_mac_link_up,
@@ -2633,6 +2688,9 @@ static int am65_cpsw_nuss_init_slave_ports(struct am65_cpsw_common *common)
 				  AM65_CPSW_NU_PORTS_OFFSET * (port_id);
 		if (common->pdata.extra_modes)
 			port->sgmii_base = common->ss_base + AM65_CPSW_SGMII_BASE * (port_id);
+		if (common->pdata.extra_modes & BIT(PHY_INTERFACE_MODE_10GBASER))
+			port->xgmii_base = common->ss_base + AM65_CPSW_XGMII_BASE +
+					   AM65_CPSW_XGMII_PORT_OFFSET * (port_id - 1);
 		port->stat_base = common->cpsw_base + AM65_CPSW_NU_STATS_BASE +
 				  (AM65_CPSW_NU_STATS_PORT_OFFSET * port_id);
 		port->name = of_get_property(port_np, "label", NULL);
@@ -2848,6 +2906,12 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 		return -EOPNOTSUPP;
 	}
 
+	if (port->xgmii_base) {
+		port->slave.pcsr.ops = &am65_cpsw_pcsr_ops;
+		port->slave.pcsr.poll = true;
+		__set_bit(PHY_INTERFACE_MODE_10GBASER, port->slave.pcsr.supported_interfaces);
+	}
+
 	phylink = phylink_create(&port->slave.phylink_config,
 				 of_fwnode_handle(port->slave.port_np),
 				 port->slave.phy_if,
diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.h b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
index 7750448e47468..df2a6ef866ee4 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.h
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
@@ -38,6 +38,7 @@ struct am65_cpsw_slave_data {
 	int				port_vlan;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
+	struct phylink_pcs		pcsr;
 };
 
 struct am65_cpsw_port {
@@ -47,6 +48,7 @@ struct am65_cpsw_port {
 	u32				port_id;
 	void __iomem			*port_base;
 	void __iomem			*sgmii_base;
+	void __iomem			*xgmii_base;
 	void __iomem			*stat_base;
 	void __iomem			*fetch_ram_base;
 	bool				disabled;

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
