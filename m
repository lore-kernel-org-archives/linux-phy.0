Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308E0606A682
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 22:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hHJh2wJw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOS1hJek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5/KssHaRwo5g9n2BoeGRCtN27M9OaunPf0JXYofV6Ns=; b=hHJh2wJwMURalK4x9y7rsjhIc7
	UcOMVOTtfQ/qgAYxp+TKFIBGtu5KRMZsZVaY4aockDNyDYAnEufV28x9eGL6JFYm1UnzVftO03/+u
	HGy9lW+8QIOH/x3+FBmIaCw7d4Wq0I3Rz6srM/yxBjQnyOMYGwsGhvLXlEd2RAFTbPPe16xuSFEJX
	0+Ql7dv8ID6GGu9pmnzgOcZPQ1+KKrfxssYEcCV6k8bOe4/IfNt/LttrOqUHVGiQFeDtQrWy1ors8
	/nbGP466NItXVlW0cNoXIE+cnvq6db3tzWPX1Dc3urCMNRqU6d0/SnwNXCE8Npuw4Bb7khc5bTn2Z
	uQOBtYNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJFq-000000034gB-3GIt;
	Mon, 28 Dec 2026 22:31:46 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJFn-000000034fI-39Zl
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 22:31:45 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso2233029a12.3
        for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 14:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798497103; x=1799101903; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=kOS1hJekw2mIcb5Lqh8CP60rBbLCnIMgFYUfLeqT8LJp8FqMzI0YbTaREyT9Zg4hZr
         2ZjvbC02csO8FM5D/H3sgvtiWJSOo41hca7nKBuRxLxz7wyOQx9MxvYYVx+0FylHft3z
         519Z2RvwU8HTp0e5VIjz0FdblwkELQbRZ5hD1Ei0WTE/OJp4GgBlrlVzknML8uf80NT9
         JfqCDGIHC/uyh8GUI6NkQH8b313SGT9MnUJnXn4nuoJERBW12jhDCVTea0oRjvbqAvUE
         JrN9J+NgO+ldvhXVJnmGlE5DdA6ftyCfFlyYAwjduwFpw15QyxA+GKpqHcJuhv2c4Ugk
         amug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497103; x=1799101903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/hrn7kfwZS2foG47Tfs9yZT0oE5PLJyhZF6rdsCdv8=;
        b=qmsz1acCOS8dRt56hSz97kFeY5HxHMMUoGehQNlMOxZ+qsv2raDJM7hvxKVtOqdR/6
         x1DKXF3NsGs2PZfcE+ftSCurJSnQnHoanI7ZTF09PcTKkRpIbo8G3EMiTcYLTI/gDA7m
         wqPkyazKYGkgKnHJsBS7kJiZVZE2DEoIzgzd3y0UtWaSrBMK803kjaquXJxtX2MMJJI0
         NW+WNbazMky9ymHWOQy9qlKWrfGhRjsaT0j6Q5dY8UrTSkf6M3p8ndn+KPruLWqVTjqO
         QZAJaAoTQ3iddFYI0gkXn2rK+JTu8aurEvnXlFafkK1NKcdaaY4ikfV4UCZci8e4wpK1
         vkTA==
X-Forwarded-Encrypted: i=1; AL+hErEH9/sXujXmb7jT6BbegFbHC5okyIA/R1YBmHNTTjjp0JIRwLUV0OcNxwWg9A0pqePJ6IorNrduVz8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRCpkVMd5vnPsJoTdClDEcYtUXQiMMO8+EbvGrs1jtxDtvgrl7
	/yP1mtO+yyyCE/FlYBpvh9ajwSE74G7NIV+OiO3DJBbLpUdCC931ecgD
X-Gm-Gg: AZFdTZcZrOJDx9X9q2qQsRHQ8TKMFLR/h03VfV4W8xYvKXHqC+NGAInrBA3VFDY4Iae
	fGxhKfEDCrvkT303Ksf0b5VcXnYr3kaT1c2LymtsYbhWJJaIBJfyFfV+eMmPvexpstiY7pd2IJh
	cEBGoHrLXlVk7BghWjdcGJ9nDSMv1XUsL9j5Jw37n8u1ihqxA9aHzZONsO+RqrCYafAJww9x1j4
	MLmHuZxnZfwlQlRVqJZpsgnRsA9/vEb4utZNVb0u8A6KRoPVjDFCzWYkIAYZ9YYIb8+pi53/oUw
	ySIhlSNm3OGwhIBtdX90tQ6ruDS5eXAkTuBkASJBGcrhVXSnofLm35hMhyDVIjBDp+rIsDEKA1a
	YCN5LzlI6/T9gp6xkRoH0Kv4crD0Kn6VylYFBSLbdIoGbs9hqmelseWi8mlkobniUDFQjQe4kKz
	YFKWMlelMaEImLcjAARwOHw/eBefvi/7DSO7+ACCPCdQEVrX/uk47+BOfdPaTnWcUJp+JH1OXdq
	/kEhzn4YkDHJyxRPsNlXWRmHNy/3EZdPXnu8GFb7CxRxnsS5/qJeCEZuMsBb+2khV9SUVvds1D1
	fSPwYpfPmp9rfwp4795tLoW1ug0vz1PFlGmLM5tm9UimYDAYAqzrZ4BmNrJ4SqjFS9srkQ==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr17919830a91.8.1798497102757;
        Mon, 28 Dec 2026 14:31:42 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm25475073a91.4.2026.12.28.14.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 06:31:07 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
Message-ID: <azLjDS0yWjJaNpmL@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
 <azLgK88XQBQBtgh1@inochi.infowork>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <azLgK88XQBQBtgh1@inochi.infowork>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_143143_799265_647B9F7B 
X-CRM114-Status: GOOD (  24.40  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 06:21:44AM +0800, Inochi Amaoto wrote:
> On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> > Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> > controller drives the orientation mux autonomously through its DIR pin
> > on GPIO86, so no orientation graph is needed. Until the CC controller
> > gets a driver the port is limited to peripheral mode at high speed.
> > 
> > Mux GPIO86 to its usb30 drd dir function. The group sets no
> > drive-strength on purpose: the pad is an input, and setting
> > drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> > domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> > the same bank require at 1.8 V.
> > 
> > Tested on the board: the port enumerates on a host PC as a high-speed
> > mass storage gadget (0525:a4a5).
> > 
> > Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> > ---
> >  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
> >  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
> >  2 files changed, 32 insertions(+)
> > 
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > index 18d299b0f7fb..3a072090ae88 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> > @@ -375,6 +375,25 @@ &usb2_phy {
> >  	status = "okay";
> >  };
> >  
> > +&usb3a {
> > +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> > +	phy-names = "usb2-phy", "usb3-phy";
> > +	maximum-speed = "high-speed";
> > +	dr_mode = "peripheral";
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u2phy {
> > +	status = "okay";
> > +};
> > +
> > +&usb3a_u3phy {
> > +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> > +	pinctrl-names = "default";
> > +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> > +	status = "okay";
> > +};
> > +
> >  &usb3b {
> >  	phys = <&usb3b_u2phy>;
> >  	phy-names = "usb2-phy";
> > diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > index 94b9d6698265..81dd3702bed1 100644
> > --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> > @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
> >  			power-source = <1800>;
> >  		};
> >  	};
> > +
> > +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> > +		usb30-drd-dir-0-pins {
> > +			/*
> > +			 * Input pad: no drive-strength on purpose, setting
> > +			 * it would rewrite the bank-wide IO power domain
> > +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> > +			 */
> > +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> > +
> > +			bias-pull-down;
> > +		};
> > +	};
> >  };
> > 
> > -- 
> > 2.56.1
> > 
> 
> I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
> as mux controller, and the type C port will has stay idle if no
> driver for this mux. so I think there is a node missed
> 
> Regards,
> Inochi

Sorry, I forgot you commit message. Please this noise.

Regards,
Inochi

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
