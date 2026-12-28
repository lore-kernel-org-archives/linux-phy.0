Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99815606A335
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2QjXBfK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdvfydUC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Ypo3oAnKHAS/hip3VTCttiasjDduNzo3aSOXN3e+eY=; b=r2QjXBfK1MPR6qY9ar/3R5452C
	OsfTslxx03WXcOG75ypeFhcGRl+cMDcZO5gK7p56PWmDpUBNNG9MTEZKWAuyJSS4zmIpv38QuEPzk
	jr7zzPOMeQ9txOMeo7s3UvZWLWdUKbFL58AystUlz3DWYXQ/hWW7v9p5k6irO+NrrD3XClM7hEGZQ
	EVBwfo702BjfIVVVQt0gCDL16lIYva2EON3IU1wX7lEf1NwXHP+xujl/scAqsfEy0e0Er6SCmEJtz
	OYBZSWBkv23cUflgMIA6Y7E1paZFQlte3BwoeHVDYREd6ArkwDJ2wwNNB4pxQeyhdjIzfsk2jnxRB
	5gvAxHDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ7C-00000003168-2VDR;
	Mon, 28 Dec 2026 22:22:50 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6n-000000030Oj-1VGH
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:28 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f738ca2c22so33803025ad.2
        for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 14:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496544; x=1799101344; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=tdvfydUCsbDd+QMgG1aDcamvIFBIRHvWqeXdB1Yyu43v2326R8MgbbV7xq/T1ktNK4
         rTGb946jwCh6pEjikCGHiyCT/is+P0nfAxJl+saOVflQ8Q1CSEsjGOqH3YxeQ8zOUjGZ
         QF6WIhEwWWHtpSj2tWoZdeFvZNdymSDbA8/R2SorjawOPWALt7PRIbzTYVlNnwoFJpEZ
         TvjSMc2gNBOc3rhS2p8TiRWhRP+klHsCVjkk9biwaiIutIHqM6CLnewh/lp0wH2fxvA1
         z/fqZho4RcraNNmg48TSJv9U+Ol1KHzhQNBL193eWvT89SlTlIAwrY5MM4w0fPpTWFNG
         pi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496544; x=1799101344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=QZ96PE2SOkjHsIWBJT0LHEeusB4iXvPHo0e5FfjoKy9tW1TCpFGgJARysELN/S5x+G
         1nxd/ORRXU4dte2JDRJgXh83UZC9DErLH5fEQMLsoP0bvdQuwl3IwEn8oFWXPkjkYFmM
         Yvlwrtm/Eye8orPOo5joILqld0pb693Zi7DrrUYZyxBsUMqKyExjAw7UVOv1A+DdDNl6
         14vplKmVmUJEUwZJUddgnZ1JEyhy22TyCxg1tezTgtkXRWE+iW1zIK4CKw/5unm1Brsw
         YxQfGiODaYlwNuh26OhmwAaZjQV2/o4kwlV9gDvgc/ul5notH6BsC70dBeblKOHHMbuJ
         KkpA==
X-Forwarded-Encrypted: i=1; AL+hErGh0PFR30/NC5vVL/lom/N73fx64MIoZTLd9OegTajFi6QO2flQOu/w/Z8JPtYnP83Sw8prsXFCYlI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRS1ruRnZ1EeZ+RK4BPQfBnoy8ibTWGrG4OlU8mvVVaeDPNi93
	NJIVjUBBmQiSPBruGq4ApWQfFfZlUo0UmxK6YhKEl3HZPFxG1AOz0lyP
X-Gm-Gg: AZFdTZdyZMyTvB8V3FIbXZUvi5QJJjSvDQdfzNJ/p5IM8SBfF/0HE+F5WAIS8mf9NPi
	9iL1YJgQcEO+9U/gk+/oZYdb2Ts52WlS5k+aD3GH1Z3080hmPc+BjhGtTJTJ9XlaeWfHwOkEhQC
	pjnWFmsH2o/GGwXo78XJ6KYQpEJ/X9ctzt6cNwJew+IkK9dqZcWC+pHDWfLKFquy3ZCTpDfZ0rJ
	16XM5bQOyHUSOWIf+lS7Kz+RdZ4mTSupRzi1wCe6XkSHmp7bX2R6WAYuQG2qO6GN19ckJDggZhS
	6mELB+m8fpehdQI+XSdze6JMfaEO34fD+oXBDZ1QDIHGT5gT5lojaR5ppDF+yZFFlnYajZNcWvt
	yh293x7rDgJiPMX2MtBPfcNe+sqdBGqpXIXNmLtIbN7FJjjVOcYtOMkUkw3aePTBTeUI7g7no1J
	854Dp4s9ZRybdHnzWlfHfg36MAG275E0MXt37PcLu862Xsjp4YrEzaTQNEI/UzFn5RgGPQi0Hxw
	b240gqtm+B5b5GyDX3lGMn+KFk6itnx6WsZcmJoeGbC5Co6KyipDapa3y4E7VPb9sW+Pkf1Iwcr
	n6guk6jel0c0ClR6HvLydn0xSSSJi1rEA67U1v/GFKsk2ae2
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr170200815ad.36.1798496544264;
        Mon, 28 Dec 2026 14:22:24 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm73673765ad.6.2026.12.28.14.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:22:23 -0800 (PST)
Date: Tue, 29 Dec 2026 06:21:44 +0800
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
Message-ID: <azLgK88XQBQBtgh1@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_142225_425603_75B7C3D7 
X-CRM114-Status: GOOD (  21.06  )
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

On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
> 
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
> 
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status = "okay";
>  };
>  
> +&usb3a {
> +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names = "usb2-phy", "usb3-phy";
> +	maximum-speed = "high-speed";
> +	dr_mode = "peripheral";
> +	status = "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status = "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> +	status = "okay";
> +};
> +
>  &usb3b {
>  	phys = <&usb3b_u2phy>;
>  	phy-names = "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source = <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };
> 
> -- 
> 2.56.1
> 

I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
as mux controller, and the type C port will has stay idle if no
driver for this mux. so I think there is a node missed

Regards,
Inochi

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
