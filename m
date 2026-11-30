Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06861606A329
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 22:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g59BQJg/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gg9KjODz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=WP5vqn7WqpNWZgQCPVI0Vk+7TQ85B3v1g2Bv+2AFW7c=; b=g59BQJg/KBuoCL3l+yBOde10D1
	ax3cOnmf6sUiXAkvQG4k6IEUFKiWAvj7UCULGKE0HUJ7OtPSpyoDIjeA6R/496faXyOvyPDYl09hJ
	QahyMj3RFbNc/Jer118+LLPBZUJaOgKo2usbIpDSdyKlB+ToCDmMcZbgSM8txP9Zt9r/eSswJcECm
	dRl7xjSdHJnMGqts2eQiv8ZMjRM9e1FPVP9zoxYED/a+1V3jUFbDTuRh+49IH4PASfWXB8oF4XI24
	v3LELmYasAeqk4iuthinO7GcEv52XUp5fSw7kV6SKP8gBUwKXCI+VK1JbMRkt1uYQyADTsDO304zw
	I3rbslcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAH7-000000060yQ-2neu;
	Mon, 30 Nov 2026 22:55:09 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAGm-000000060o1-1L2E
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 22:54:56 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12974397eec.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 14:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079287; x=1796684087; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=Gg9KjODz78fZmTSew3K7UDeLiWnsdtF0AmkMSyNsvATmJuOUGQXkZnjYjQAXCd6C0P
         6CWjABt+OrmqBlFsOGJrtIjFQ0LLESMyrP4GO1nbO3/HEmTc3IvNQJa0boQJflcVwEHn
         UGl53B6Yy0AieH3XZRl/ghu3AhRr4SiQTmUo43kt/tOXSEOD2wfixHPOO2mzSCM4fE+m
         rFREC5DipbGfXfn85tUxCU6Hg515tUpgNyGXhV5dr6z6uuxLk3rvcdKEQ7z7iaGVoR4m
         jgWSMfEYJZGbSRM5EvWVofaOE5AXRdH0dNr5gsJ3VBgDSzWGK3kJ7JKSgC+ylM8cj89U
         PQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079287; x=1796684087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=RLX7urLgBOGLE55jHzb0mq15+VM/Ez7P6NPysAMOuwRHz8iVakAZquFhy1iI4ZaIMn
         xcJL+xcpOX2vhQD4f3o1bg847NnSvV+Pss7cq0jtM2xuIu05m3kbUlAsygDsqMA95TLh
         oOlKKEm/5C0Ep9LAPg1NYcxjgpvzMFZcqiyueV5EkW146X93327Pk/ciP1gm6rTJF/PM
         00//Fj6RW1I7mjse/vyvpr2FLbnQl49UBxHvCdfrthe1n47dnt2YGLk16VWnEGqPXcIE
         YrXXaSCVB6zwZRALyg1VADUuZVpr5olDZcwJ+VuQNPg8R/vA2ZTCVEoomX7mts/FOw9r
         HedQ==
X-Forwarded-Encrypted: i=1; AL+hErG4vBiKy0aSiaFUpo+4Fnm9IHUNDbxeYvEDPFPYOHQe0t2qBtwnms9totfWLIzJQZfpgR1E8GwU8z8=@lists.infradead.org
X-Gm-Message-State: APuU4Z+SV2z4GYO+jMBoS4DZg46Yk+N7fefrD5OR8T+zh0wpdj1RI6/r
	w2RVxaMF9QvIVkMG6/QBnO7ObBVaNMDiTzB6YstKEA8VnpclaPHMGm+AO4xHKHfVaGJtTpg7xzV
	RBCyq5GyypQ==
X-Received: from dya17.prod.google.com ([2002:a05:693c:6211:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:600a:b0:37b:4a2b:81a
 with SMTP id 5a478bee46e88-3863f13587fmr33619124eec.4.1796079286778; Mon, 30
 Nov 2026 14:54:46 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:23 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-8-irogers@google.com>
Subject: [PATCH 07/10] phy: renesas: r8a779f0-ether-serdes: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_145448_386094_BAA2BADC 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in r8a779f0_eth_serdes_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 742859441d44 ("phy: renesas: Add Renesas Ethernet SERDES driver for R-Car S4-8")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/renesas/r8a779f0-ether-serdes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/renesas/r8a779f0-ether-serdes.c b/drivers/phy/renesas/r8a779f0-ether-serdes.c
index 721d8ae527ca..c82e82fe7656 100644
--- a/drivers/phy/renesas/r8a779f0-ether-serdes.c
+++ b/drivers/phy/renesas/r8a779f0-ether-serdes.c
@@ -404,6 +404,7 @@ static const struct phy_ops r8a779f0_eth_serdes_ops = {
 	.power_on	= r8a779f0_eth_serdes_power_on,
 	.set_mode	= r8a779f0_eth_serdes_set_mode,
 	.set_speed	= r8a779f0_eth_serdes_set_speed,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *r8a779f0_eth_serdes_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
