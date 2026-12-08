Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C16606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 10:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ctBYkLUO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trDxuoMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5v0n0FbdvYJ6Y0DzXmhGiO3jaV068kV6PlpQwuc6Xa8=; b=ctBYkLUOuym5zRLmJeJciyclBD
	6zLk9kJNJJ0FOY5be8hSxhWUB929OeaF4UXfxz8KhwaeQVlNNob2hvU7RYoXXHt1Jlpxi8PEM0eZ3
	VKyervDBc4HCr+D/cOqI0Q5NhfuhUi3JQHnEAVoQNXisIddncUVIEJWd4adKublf3JooZDE3Q4iQG
	OmF+CPq6c9rRH/IOFhM5GBuar1v30CLrXVl8eL2Pw/EZzXf8XPgeWWZ8tmZpGLgOWM1964CfZf513
	Ho044+eThdQ/19CTDuRTigyP9RbVCuN0wnHpC+XFXe4fbirkGHWeEwAaA9+3ikV5GGTgQpj6UY9p3
	rjV4e0Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasf5-00000008n3G-1ufV;
	Tue, 08 Dec 2026 10:43:07 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasf1-00000008n1m-1R1X
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 10:43:06 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3874cf7625cso5556303eec.0
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=trDxuoMh1iKd6ibYzO7KPn90/l9YAWp4rr60SVrFRozlHFfnTiDbXdyU5sY1BpWDO4
         dGLpReQvtFh/yBte3SdSyKbR/Fr/zboGNgmCrc5jqoLOUJ4S4RqGM6pojp5pD2jBnZga
         X1G0CBcl6dh5KOJODMJ4nWgvWiJjazUpH8D9sO8CJ2IH+tuZ4lWc5suocX1Obx/LGXd/
         8knQaz+shlPxYCL8s2yX0u1NXaETsdyOWVMDhs0OENOpBc4h72Kr1u1nJR0NoFmdHwqS
         Dm80X/42feVzWiRqv186pXlTjSr+c0kAd3CR3jYz7hrlxfYtTRISmx586vUByRhdOcbc
         wn0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=J0M3eOtn0gu2EByD2+2IMuH+mSK4EfgxFVEkv8TDt8YQN0JmJMaI23kA9EQaK+B09F
         nzLMr+E5syq4s2s+ogDmCkVXnB5vno5VyHj+6UQsWZo8xw2uYTCi0yqrAM39M8Jid05P
         p8G4GqjakvG/Rxp4kPnEEGpueMZdpBM+i400TY9NxZwk30gJe4Jbay8I0m/YfxlA/HPp
         A8YhPleV4rhK33tIfzJrARU+2pwH/F8+U+zIJAwiJ0ZUR2gU0UXbY6MF8nuyE5+MQbxo
         2EKoaCl7TzoaqFGg7FUFE8G3C365Dlco4CTWGVhrmQfJTCVbLVsyX3D78C999G8koHVq
         BXxQ==
X-Forwarded-Encrypted: i=1; AL+hErF9lzAmNEhIV9zSUd1IGj2Lop2M/QLUc6GiYyoBG86GkR1BN+Z/TETeZIa+4NdLHqoeVxnUTFlMWt0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFO7+XrpmxdJHsF00fWw/ovqFMnH92Xj4DjdtndUcvqbHhKTYzT
	GPV+o3HZdOeIhcKbLnf0NQo5wmCcsY5pjAEX594yS/uoIKB9QiDW90KD
X-Gm-Gg: AZFdTZfQA+6As1vesBsp4KaBN8XXoPA6veZN5Bi7BzPf/TgbHbU4Nil2VwDpHr7A+R3
	1S4p+EUfXsJgwpVaBNKEtj7TZNEzb7bU36QOpizH5IXNEMbMz4b8NSN2CXMcFBJHHyz0xg1MBed
	Y+7QqaFdao8ldNR0E2ieWerU7lg7kt3wa88wgake8WdsDeHlCGgftXommmDU7HptLVXvMYa8XjL
	pl2pMm256k4beo9orgFzEdjRZxTnc0rCTVl0w/GXCDt6x9dUcN2kSojrhZCu9BDHcQhEZlZXDYe
	TcuEnGQYxO3G5ui/cBeNBDVPc8OANvnvJDJFMnbq5/7+tQx5/BSqoUCKr/KhbOYXrpfOx62ib6j
	OW53nDFDq2RESpOGImkx07rWr9MTChGQnMo/8/y+UPOj26SW6bKfTqM/wEEuPMOOgc8C1O4E3Yn
	6AJv4tu7BDxrOy1jUPTuNTStY2p9Y59J9pmrchkDb+fEGfqzpoahjqj7Y5PUST7tBvWiBKEWffe
	eMprYuGHSSwjSrekFco0ReVXSSptGYGzleT8fD6TUnH622vImjPd8+RQXM/TtCl/Wh8bkytBi7K
	FciqWE1dKvr7RUPPN8JquiooPulGW3M4wqX34mjgY6zs051ZlPwhr0q8qOHkW/cmRD1ZVMjMDjU
	T38L7jdHOkASRR5fUnlU46R6nhpQDHj4q7F2vnESqZLmOpKn5
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024305_375550_77146E83 
X-CRM114-Status: GOOD (  10.94  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
