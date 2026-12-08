Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C01606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 09:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A9hv6mUx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amfoHgZ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7GZmI0mHPQ/XzF8S5CVaU1F1Siuq6TPsRtumgwcSQws=; b=A9hv6mUxjHzvCvYTZ+mbMOqEmw
	BEtilS/amWfSzdgaF7Wo51CqH3ay8QGYvr6pt/M8SNEjyR0C1eWLtH3jNGhUEUe0XBQQeDO58cb87
	XpZlyiZM8Xr9zkKrSfjdTK+dQvJj8qmMwT4kN5TS7hAGtvM7qmtKBNyQ5TqfZXH/IaGKgyov4CMHB
	SMJjuIERb4CLeCSh53snTI7OcnB2zJpSF3669bElJZewwHmOBzrB0mHDUZZ5ROK4KhAcO55D22EJl
	UrWBW9vgogyTEPTxtPIB1grd4zZIJMw7KZMlWcAGTUjHS4mBFvnv4AXHFC5p5oNrr8XNmfnXFcn/E
	elOZ1JXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarRL-00000008c1N-2C6N;
	Tue, 08 Dec 2026 09:24:51 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarRI-00000008c0e-3dj7
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 09:24:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 422E21A18FD;
	Tue,  8 Dec 2026 09:24:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E4A760259;
	Tue,  8 Dec 2026 09:24:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D69AD11EA0A2C;
	Tue, 08 Dec 2026 10:24:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796721884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=D2Ozo0QqZP5h5o40HIGQFHimiPlH/m7zB2QpVxqcWX0=;
	b=amfoHgZ20H9/HTzpO50z0+hGvWM9QEUDCY29ioqU+IJ9L2uigHkxf361daqcwG5yo9GzQY
	HwrJd6XTjrnUU3FzIKA+45dlCJc9XWNR123VSFo4vdjlv0FN1330w0Pu93uhl0Wg7BKdWT
	/+WYQ38z6t2h8CjcEfmHsle3gB8uo3lnuiaS0gWUGR4lhAa3i4LAO6VZ9MEUy9USUq5aC8
	figfeE1F6TzJifo2t0TxJ7go9iL/Cg6cMvmp4ATUjj11X/p80tY8/IBskCgBnaNON6P+oG
	0SCCMKJ0ycqQXApxR9PwFL9WD8y0wgNPKMLNez9/6eBL3I1nGz8AaG3FTF/EcA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,  Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam <mani@kernel.org>,
  linux-phy@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE
 instead of _SS variants
In-Reply-To: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
	(Krishna Kurapati's message of "Sun, 06 Dec 2026 03:18:00 +0530")
References: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:24:41 +0100
Message-ID: <87qzfs86qu.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_012449_056534_CAF5286D 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 at 03:18:00 +0530, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com> wrote:

> Both the A3700 and CP110 comphy drivers used PHY_MODE_USB_HOST_SS and
> PHY_MODE_USB_DEVICE_SS in their lane configuration tables and dispatch
> switches. These _SS (SuperSpeed) variants were used purely as structural
> markers meaning 'this comphy lane carries USB3', but the USB3-vs-USB2
> distinction is already conveyed through a separate mechanism in each
> driver:
>
>   - CP110: the firmware mode field (COMPHY_FW_MODE_USB3H /
>     COMPHY_FW_MODE_USB3D) in the same configuration table row tells
>     firmware the lane is USB3.
>   - A3700: the lane hardware is inherently USB3; USB2 is handled by a
>     separate UTMI PHY driver.
>
> The USB controllers on these platforms are XHCI-based (marvell,armada-
> 3700-xhci / marvell,armada-8k-xhci / generic-xhci). The generic HCD layer
> in usb_add_hcd() (drivers/usb/core/hcd.c) first attempts phy_set_mode
> (PHY_MODE_USB_HOST_SS), and if that fails it falls back to phy_set_mode
> (PHY_MODE_USB_HOST).  After this change the _SS call returns -EINVAL and
> the fallback to PHY_MODE_USB_HOST succeeds, so there is no functional
> regression.
>
> PHY_MODE_USB_DEVICE_SS was never called by any upstream consumer for
> these PHYs: the XHCI host controller only sets host-mode, and there is
> no gadget/device-mode caller that uses the comphy _SS variant.
>
> As a prerequisite to removing the eight speed-suffixed enum phy modes:
> PHY_MODE_USB_{HOST,DEVICE}_{LS,FS,HS,SS} in favour of communicating link
> speed through phy_configure(), remove the dead _SS arms here.
>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> ---

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
