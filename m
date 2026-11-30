Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD535606A325
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gc1WsHpH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0HekHyK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O+eB+mC52mPC8Br9pli843IZqdwZKYxxXj9JGQDTT8o=; b=Gc1WsHpHtHCeofuiAF6RaFRoA6
	5Gn+jJTq2XkCHIHivJuAo42VHiMBBr1HrBOADi6QVrYIeoJI5lgeFXZo3sbUuVeRhxyqE8shBgpp6
	+3Fgln/g+POi3QJ/zzBOb+TSiynHXtwZ9W22J4A7/NgD8uzqY+r22biN14jrMfkj4uGkgyQSDh31A
	rTrjNLuz+2599v+Jyuwm6lMgBfayFwmOJ2uT+vUkFJHK0v7eGpn7rYaI/pe4RBysHatFe1tKZx8GG
	bJtZi7K/7k/IhaAYf/K1mnurULwbmymH8unetcBOY80BtxQ9Z+ZKAv9UyhVyzbnj7PcLnomrF3eR3
	H5RS0+Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzW9-00000004KAp-2BO1;
	Mon, 30 Nov 2026 11:25:57 +0000
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzW5-00000004KAA-1Un5
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:25:54 +0000
Received: by mail-ua1-x932.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so5453295241.3
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=c0HekHyKyIHsUK2OcuhS85d8ZyBdfM6qTk0+kBlpCxvo9ZxnVCACbA4BLbo0TbbJ/j
         UD2vbmKBLjL5EDzdiUihsJLVL+vpnUe6tEgIfmLVnnUfvCGfeSuPCbVDv6y9NMpRoJdk
         SbRmav1cqMXncROanlYGCEQWCW4kuZ3koNsmkkcdHUMOhPv84GvmTBeL0IQMORQnVHPN
         vpGLCLCAeO09gR6ZQ+S9PrIMOAn8oDgIrtomz0Z1DbgERrrki2aKHIL3+ESzPJKehqck
         X/WWZN17bCyS+OOMscvrrugUfqoBJ2G54kXDjksRmYw0Wanh9NcfGrRWo1bd7/xmChWa
         S3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=gcnUv8+Cg8F5QfZcv73qfZ8F9DGHFd/Emsbigod9GIE1tnK8tzE1t1bw/d5LiU8KTb
         vNr51XVXaXjow2SP6LYE6WtooaNIpSnV4oS4/QKkHcfk6BCQhsNbLPwhWTny3Hinovp2
         4bip+eHtOjkm2fIEu7tEZJ3i+uv8bu1Im91dmF7kLP77M95ceWo1rNiG9wFRn4NRn9PD
         /ATnftR/AgElrEkSQkAFkgXMfo4wuOiZT1bXKSz12kqsqbAxbDarDy1/rr/W9aM+n/88
         X+rgbEuDO27hd3tM/f4wGDJ6NjJEstlQQm4cqf15jJ752wr9p+L/pm6sJvvN45TC3GoY
         xtIg==
X-Forwarded-Encrypted: i=1; AL+hErFSGoI5HD4Z/90Ef2lxznd8SF7rrhZILcOOICGEnQIMm+WOjrfqV+EKHLtuzapTwiTpfqI9KXIHAIc=@lists.infradead.org
X-Gm-Message-State: APuU4Z9Yft/dDJBwaLM1hGnxUJCfAxmBj55aA8AT0VjYj412sb6l71Gp
	TLGiBPaRi5vN7Ln6Wva0fF4YFhxfSxTw7/aRjtsMykOZ4eTby2eoYdWS
X-Gm-Gg: AZFdTZf+K0Nni1ESa4YNt/QATejWO3EWeourlUX+qN8a1VunyqX2BgRo4mkybLQECE+
	lTahrmajSA44whgznLIYjmstSNNfWoYGwHeUKmnQgyuKiPFSHiDIoo13FlTP6jLDCDkzPVBCWnr
	A+qDI7PQFnpW1PVKz5GGLAM6ByoRxhzoLDtKPcYZi9jzz1t9pHEWzgk3oBuHeVtY3nH0HHzlobP
	rNMv4Deg7NnNHK9z/ln65LQCydbWsGiNwD0J+Ig5JnJrtTCYX3GXV/9ONbUCe0tMG9dwBn8SOE8
	6xTeFvXP/7RBiKt72ShmejdmEMMrvV12hUSz6EwdY+iPXEN//+if/IK+SPd6dp/qMRCT+ihO+B9
	bAIit5h8mjzykynytkoaC4dypM5lTYQo3opb5D59EGSY0SHicX0xhnUNsCB9D8GR2kfRmaG26Yv
	suq0tWeZCS9zCytP6QP49SoMbpiws6T6t4l3YGNVzl5NBqna4Dipz/vy3NXXvLvhUAXACDe6Dkx
	hRUrf32eGubm9q/IlLTBDj9jgW7auV3eWuULJu4k2PMW4QtxiZLcM/RF3gx0es/HkFArweZY1wa
	OR968Ift8MaQ0RHpQPBLn1U185P6MuxlCgW0wfgdjx+1tlsOOVeUN+neNkdEjIsZIO2nmUlOQVO
	1TxB24A+NqTL9sVMgkhtTQOkoFw322fmJnoDX2+SqnbZrj1dW
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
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
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032553_435423_00CD2D62 
X-CRM114-Status: GOOD (  11.21  )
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

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
