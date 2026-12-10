Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA9D606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 19:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T45THBmY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYwvMx2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+PwlttmygXT+QLXoV0vMnbBhk7A8lfOO7o2Fk7vXcss=; b=T45THBmYmDu+R0dcUTGH5fQyy0
	mcUcKCP6IX0uPZyXtixrzXwXIkJ2hm8IGHafTqBezmRA775+IwuxQKHFsczF6LwJgoBiC7PifAliF
	u0KZPtCv1l/FY/G1C1wRpqt9HXngQuLjbdclhkowVtPMLsw/yzIsF53OTJx2SUxOF/eVkjggSlIA5
	7w3TrRY2gchSkfyjekaHdV04y37Q6Vo3enP6eDtQ+iNlDVepSvMMz4pMU6wPHi5AE+NY4wNHNnxu/
	azHhEIJAjq/jONg3gQrMNBYc8kpJYg/tFGUUcGmQXedK8UWZUel8A7TYfJe0xfdquJcC+28xFSFf4
	h6Ur+Jmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjwk-0000000GPyp-3j9Q;
	Thu, 10 Dec 2026 19:36:54 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjwh-0000000GPy1-47qX
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 19:36:53 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1449625e9.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931410; x=1797536210; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=oYwvMx2CYYAsdK//5L6gcZiDiTOD+KouuGBm5O+4FeAFWynIo9m5rKdr+B/HQ2A/0i
         jZ6wOgTAsEb2efgOpXHOGqa2mIKQZgRIB66D/NenZHyUtNRztInkRgiWhoqRlkAOiN2Y
         ar/bxvy+Dwb4hBmfhpAE9H1jWcVucN1WgsWzwOHOFL6lZExbognT5LK389ob8vgpgGMY
         wHDYRJ613eiR+e1xV2CqmQLaThyvwHjxpGRHsXv2/HP+sVWolx2rP7v77iMF45sR9EQh
         URLb0qQF1u65YOBvI8NU/QgkOhxjhgQn6ZsekeQJ74Q+YcTrpFwN3w4nVe1cp+7HVzku
         LsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931410; x=1797536210;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2st7xJvgiGLxP8lao1E6WqNmp47hc+AgOA+eeR6YKK0=;
        b=wEVpr1hzvNDRWCKqItNw9+o97qNChUP3Wdn/Nk1oV3mXsPjexo2PHpwoZUgEooxip/
         L1rTNRg7OMGV9HbG50h0QtWNBPyN+zU3OXKh3OJZ9pftbinhKCc+E4VlVckyCYFUlYUM
         5u/u4zfWPQuZcEMRbxStbUo+ovvtamot9Y/YUgOmbocZmNWjpXfev13g+Le5EbxKsXuW
         qZzwRAVEEyymuLbY2SBa4AsPtZrGMar2dsBtv/YkX3329BSoshSR8SuJK74myHse9AVS
         /1Iwjwp4bsMU7hoW8G5Uip3S22Ag7RGusoSMqmrFlZMYNDryCWP99p7dTfs3/FIOCMbg
         k30Q==
X-Forwarded-Encrypted: i=1; AL+hErFKIDqY4dDMRrar1Hke/ZOagU9EM4mzXNwz/txaFuf2mzYcADSkZgFg4+Rcs4aQ7eDu1kJUygsJSJc=@lists.infradead.org
X-Gm-Message-State: APuU4Z9hnX/0cK3ma9IFqHWSKL2LTLDLtVZ5r07RyWPAkH2qbD+kcKZ5
	OaPO2KtoB8/Qk3f09AbH635rA/OuUslD7w0VsXj48GcrSUkEqigpAt8h
X-Gm-Gg: AZFdTZdXd2L/7emXNsFOQHRfqxzw7xoDufLjsoMc/KgMJl9riwVZnEvuWHDpEUDRi/P
	pAnokdBi8GFTHVNnBwpiDbV4/72szXu6kSy7LZSUvOxTtsQYxDAbUUCoue5SJ/xeYifeCwYGHzW
	1LSb+54YyMGSLnCRQwzpcHqt1OZdM0F0+4jg/++UG1Tt+7bPbTVWQPf2uFMzgC2GkMIjE36B+0M
	gVXtHe61S+88kRBjVvl+EtIqZO+dOtTJIlyjkiI5RbTj/MSvseKJ6oya//MYUdqeaDLVQghYahC
	9mxESsdFRuF4MFPqbG4NhtuDcJhnt5EEWHRKuJ4ZEC9cQGHZCZsUvNO8ysH92usvkfagV8Gdc7N
	B9ggbgtuAGk5GsWXS/7H2twxD7vin+2SK989YSQy+HGeUWXlkdnrGRhxCnAL/pynDBWP9pIAt1p
	EYalSl9luDXwPWVdDfIlTQgWZAvFW68Z2vSBlmyv4V0znDaW4pL+H+boPJHHWJ3jveOqO5zxt6Z
	dXLM8dU4SQrEnKW7KpwnbTa3z/KncnndC8u9ta8NI/TZg6naAMyLSYkLehoUsqMp5LwqH8VJRb3
	LwD9EduEbSX5nRPECWRix/HhkKvlZnzhduLxXXYQb5BgWPl4NGiPf2NLHSzhg2N9ejuuDKTlQXS
	/lInrCDk9SthkuTZHuWU7BDD//mt4oTJPrMSjGYQ5BBnQ0pqG+vzTe3lHHiTHZNrAsPiZmDzcdf
	eJ4GnRz2i7eDosViGu4ORGlv4prX6xix1TpQOZ72bYS3atMVAZkwdH9P+1xaqpm/8XF7FAA0kEV
	Q0f3eCxyc064ju2LbB6zMDF8LqccdJJypBIYhjKIiqa3EbmrvkKUGZ7oZsR3tIGuQ==
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr7136875e9.16.1796931409916;
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f2b355sm5177855e9.9.2026.12.10.11.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:36:49 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Vinod Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe host
 controller driver
Date: Thu, 10 Dec 2026 20:36:48 +0100
Message-ID: <nXbeYcJ3QgSiJr27JuaJKg@gmail.com>
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
 <20261130052450.177136-5-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_113652_042038_4FBE40E3 
X-CRM114-Status: GOOD (  20.66  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

a few comments on top of what Bjorn and Rob already said. With the
SerDes node from my reply to 2/9, the syscon goes away from this driver
too.

> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

The driver provides an INTx irqchip, which can't be safely removed.
Other DWC drivers with one (pcie-dw-rockchip, pcie-uniphier) are bool
and use builtin_platform_driver() without .remove.

> +#define SERDES_PCIE_ITS_TAGT_DEFAULT	0x00000345

This is the reset value, and MSIs work without writing it, so it can
go.

> +#define PCIE_APP_CLK_CTRL		0x0800

The BSP never writes this register. Where do these bits come from?

> +#define PCIE_DEVICE_TYPE_RC		BIT(6)

I'd write the whole register in the init callback, with the device
type set to Root Port and LTSSM disabled, so the link can't start
training before the host is set up.

> +enum sunxi_pcie_clk_id {
> +	CLK_ID_AUX,
> +	CLK_ID_SLV,
> +	CLK_ID_MSTR,

These are the ITS clock and reset. They are needed: without the clock,
every read an endpoint does times out. The DWC binding doesn't allow
"its" as a name, so I used "pcie_inbound_axi" for the clock (like
i.MX6SX) and "mstr" for the reset.

> +static void sunxi_pcie_app_irq_handler(struct irq_desc *desc)

The INTx bits in SII_INT_STAS0 latch the Assert_INTx and Deassert_INTx
messages, they don't show whether the INTx is still asserted. If it
stays asserted, no new message comes and the interrupt is lost. The
driver has to track the level from both messages and retrigger the
interrupt on unmask while the INTx is still asserted.

The Root Port's own events (AER, PME, link bandwidth) come on the same
interrupt. The Root Port has no MSI capability with the DWC MSI
controller, so the port services use INTA, and these events need to be
handled as INTA too.

> +	irq_set_chained_handler_and_data(irq, sunxi_pcie_app_irq_handler,
> +					 sunxi);

Please install the handler in .init and remove it in .deinit.

The BSP DT also lists the eDMA interrupts (SPI 136-143). Without them
dw_pcie_host_init() prints "Invalid eDMA IRQs found", so please add them
to the binding as "dma0" to "dma7".

> +	/* Enable AXI completion timeout response and clear coherency regs */

The BSP doesn't do this. If it's needed, please explain why in the
commit message.

The Root Port also has a VPD capability with nothing behind it, so
"lspci -vv" makes the kernel print "VPD access failed". Calling
dw_pcie_remove_capability(pci, PCI_CAP_ID_VPD) in .init fixes that.

> +static bool sunxi_pcie_link_up(struct dw_pcie *pci)

The manual marks these bits as write 1 to clear, so they probably stay
set after the link goes down. The default dw_pcie_link_up() is fine,
please drop this.

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
[...]
> +		gpiod_set_value_cansleep(sunxi->rst_gpio, 0);
> +		msleep(PCIE_RESET_CONFIG_WAIT_MS);

PERST# doesn't belong in .start_link(), and dw_pcie_wait_for_link()
already waits PCIE_RESET_CONFIG_WAIT_MS.

As Rob said, PERST#, the PHY and the slot supply belong in the Root
Port node. I'd move the whole power up sequence (supply, clocks,
resets, PHY, PERST#) into .init and the power down into .deinit. Then
the core handles the error paths, and suspend/resume only needs
dw_pcie_suspend_noirq() and dw_pcie_resume_noirq(). Note that the PHY
needs the power-up reset deasserted and the aux clock on before
phy_power_on().

> +	dma-ranges = <0x03000000 0x0 0x40000000 0x0 0x40000000 0x3 0xc0000000>;

(from 5/9) The BSP has no dma-ranges here. Where does this come from?
My version runs fine without it.

Best regards,
Jernej




-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
