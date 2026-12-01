Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2FE606A320
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 08:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zE5cOo1j;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=SGdu+lYC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vgIwFCinZO0mo9stSCj20L2pSiUOU/yzA+I5+itHc0I=; b=zE5cOo1jj4LoMIp9SfXWwWmnhD
	w0bp/+3wkq4PdemiC+esPu3+Aa1hA1hMomNoP+yi2R62pSDuTTRsL6BBmnGBEeH1+K835ujP4Wv9Z
	i0cgR1SUj8TLzgwXLrh8nwnNWe3W6MZVid6xN+vxPuVI/b1JVeHggwI27EgLT343og2fCNTSUGpmf
	nZ68bGfn7Yufe4wyDQpZjhL5sABTX8Km53uQzbSMvXEKxYx31fokGHbC+KWMmsK5UH5QoeOKaqN2m
	JTeFNLuWADEkuO0jBqfDYU1BGIrZWzf6T4KD8OmpFKLcbo6r8KpP2Tuq4w04u/8i7ykA/Dvv1PdBL
	UrFbPz6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJLJ-000000072v5-0Ihc;
	Tue, 01 Dec 2026 08:36:05 +0000
Received: from cmccmta8.chinamobile.com ([111.22.67.151])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJL3-000000072jT-1JWW;
	Tue, 01 Dec 2026 08:36:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=SGdu+lYCgEZqnlvw5f6uoREpiFiraFPStPTVFxaQbNx3VPrq0jHQq49OhXdswC2TvMEdDbiD7GB35
	 NBF6wTa9OT2TvrqAAUGzdfMBq42SORk/qNAR+gPp1WUxsfIulN1eZSW/X+9FwqtCBJCHjOQDsVZ3iC
	 zr0+LLqPcFSYc3jU=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0e86e051d-c10f6;
	Tue, 01 Dec 2026 16:35:45 +0800 (CST)
X-RM-TRANSID: 2ee26b0e86e051d-c10f6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.0.27] (unknown[223.104.153.115])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b0e86dffe1-17965;
	Tue, 01 Dec 2026 16:35:45 +0800 (CST)
X-RM-TRANSID: 2ee16b0e86dffe1-17965
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, neil.armstrong@linaro.org,
 heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info, kishon@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, yana06070@163.com
Subject: Re: [PATCH] phy: rockchip-usb: fix reset control leak
In-Reply-To: <179578788741.13164.8538367481844332594.b4-reply@b4>
References: <20261115042640.426517-1-yanxia@cmss.chinamobile.com>
 <179578788741.13164.8538367481844332594.b4-reply@b4>
Date: Tue, 01 Dec 2026 16:35:43 +0800
Message-ID: <20261201083543.50160d227cb63d84.reply@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003550_689431_3A665165 
X-CRM114-Status: UNSURE (   5.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

> Stop CCing stable list for these minor fixes, please.

Understood. I have dropped the stable Cc in v2.

> Why not devm_reset_control_get()?

You're right. devm_phy_create(base->dev, child, &ops) associates the
PHY device with the child node. v2 moves the reset lookup after that
call and uses devm_reset_control_get(&rk_phy->phy->dev, "phy-reset"),
keeping the lookup on the same child node.

This also removes the custom put action from v1. Lookup errors are
still converted to NULL, as before.

v2: https://patchwork.kernel.org/project/linux-phy/patch/20261201082805.50160d227cb63d84.patch@cmss.chinamobile.com/

Thanks,
Xia Yan



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
