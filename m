Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959EE606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bfvS9oG3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piuTZn98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8MRYKEH0jtZXz43h50LJwxfdKUQ/2I0O4WvpiEE1wMg=; b=bfvS9oG3pcUnfXCGQMigd2RHNP
	H/FzD2ZzYKnyVCrmf98ojEPH7X+kmcpletgW9hiqRKbUtSDg/BY7L/gr0omWvPMVvM4H/HeDu2MSX
	doWTqozc+Jka/5dQ5HVJoawgYgIcZaU3epfzvyKJAjlUKHfHxBD9p5ZUqB+ql4UhlyyNkmLxoQMG7
	M8AjgNYauG/H4dNFrEJKDH+dEfEvouQqBEnf0Qd9F0ufuR3kc8y1Chk/1bN9pDva5h7w7C4hUGGme
	0rX5bDkQOL0RJlmFKVaOn4fhAoJqoR5yfH2EbfyzDMCee/n8ZMd9cBSuQ2YRYV9Jenz1G1KHser6b
	OcV18tZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUl-00000004K1u-1Qe5;
	Mon, 30 Nov 2026 11:24:31 +0000
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUi-00000004K0s-09td
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:24:30 +0000
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5ec20398b05so8547807e0c.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=piuTZn98l9vHVKLnH1vA+FQ087GHbyloLDkXpU5+vkSkw6AJ185Z2WZ2TJol3ZduPO
         hiUbW8JthtkgzIMCmsaib8vkrOzi1t8NS+zK6SGp0KOh/Zxy64zxMhX/nXtMkAcjiqvy
         vtQnpx6FGuIflW1/JD/x4fsyKnfahdnmRVfqUBcUr25ImC/p5Bu0i6ywk5e//m6s62t/
         KsKAvMAb1Lu2jUirAhxFu7lx8t7qXNp4Zb2lRu7n6qf0RVi56Qzdn8/oEZ6ZoPyjnXeu
         oTbU8LzG8/OrqysCosxZodMtJQj+dDhWSRa16wMbDcuqBI+ZLUcJX1H0az8Ky9Geqm5G
         sAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=HFFu+PRPNRX0NeMxwj1xDdOo8mzle7m2LdV6UnLhTwQ68DY8V1vLIaCjK6u5A8zRPJ
         Jo/Cd6so1hPenu22/M1I+D+5PnmflYF+Qb2extJLYYzCLEWiJf0kS297ogTwMEoL4nty
         PPV76z1ZKszJY/gxsqpLMybVv/yGjjl6ZZpdqGbLc/BSOrXPnbCq4zH6iepI5ZBcYp6K
         hbRpaBroZ0j8CTCKKtvbzbfoGx5F/SwkfKQxxL7y4mFqDDZYe8bAFLJV2ak9ecJbv2S+
         B1NQqleel1vMbMlKU/tCGQn8pVNEyebxrPGWDS79xboZkVLybiKp/cpWSJeXsJoNZM+a
         ePOQ==
X-Forwarded-Encrypted: i=1; AL+hErEv02kx475mG5gPsu71+IBEV3LDZ1Zzvzq/zZP14sW+QgthRS3nZUBTnNW590QbsEit5p4GPchVAMU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/eUrzAbqx83YDb71uGZcTR5D2VleFaDM9MOzGA+YZqQwEIkeFg
	rYgavsyixO1P/G0XdOtLuIZSwkwnxGmegtVw6W5AV3ZeBfW7YjY5b4Mn
X-Gm-Gg: AZFdTZfK/fjhcjwgawFwnAXSuG0+Xs7AtXNaThrlzT6kABBSQBUZCiBJwA7yaBrXYdr
	5JNAgzhGLGr/GLG8roPY/Wb5Mbpazlpgifc9BYH0RrUsvkZlzIovOejaQLCKEOGoN9RkOih/1Rc
	68lBozctIdpHrdMncw8fJi0aJXna7ToMWZ43CA3uYTiC/E80NoppIcnRJFrjUsGas8DAKtemfcL
	rs3v1auTksUpoe/vCt8+k0YNEcpC1sqp9pTjoQx+Fzh3q6/JdS7p8eZXQ4QIMZlsqZ4GdYHu77L
	C2snmA8AVzCShT8GolcCODJjsGubLCWVCCrX0H2uTHxr4APg80RlAHuFb3lByyiJe85nHlf1o/v
	RV+rjhrIQO61fwgkkwNmCOJFoTvGJhBYy/ESSJZtsMnB/ghWEsB4zt5uuhCchgODTGs9zzdcRYK
	Q5DOeZcgc9pju6IUP/V5j+C22LP3JkoH4xkMoXnqnN+rMNO4p3+XXs/wgdpg6xEDkwakGoFOoBX
	KdWrDYvsx4Ijl0vr5mMqUUC/65Guo51d26ntIkRZiFX5OGQjBm669+MPbPN4MOSL8+g7jUZRWtD
	UEdyJ8VBo204aOlxv9KxU5tCDEzfJqr7V9UDWchkiM56lmJCOpqFoe90PrHn4Ja6xLSgOYJzlKx
	Vmmk5POccidjr3/ym6HxY2WKgJ1lRlgPfQmaf2x8O3IJ94br321kGCcgncRuR3kFXv35Y6Q==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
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
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032428_804378_74505C6D 
X-CRM114-Status: GOOD (  10.86  )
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
