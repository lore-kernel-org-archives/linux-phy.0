Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D718606A334
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 14:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIqFor1f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OZ0PyqjR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rkpnfd9mK0ylf1EBuUseP61Im/gt7H6pyJuehdXuLvs=; b=qIqFor1f7RXEbsKC7FdCeSSFWy
	7k/LYl3fEJPUB4iOGU8hKMXAHBk8bBWIX6u4Pk7CV2Js9xDJWYuQzSDSLjcc1kIbDXNdvuT+XGxeD
	PcB/O7V2JYg23gvb/laEHIMC9gRIQae4E+JMwdYeiELOFacHX9v0Tmm0kuAj3zDqzIJDOufnxfXh6
	uDCpPGCKOr8FrxryuUVOr92Oqj5wy7SEoAdJHycR8hlEhzh2UOzDejhPDhPNnez6ZN8P0DPTX1Mzj
	5d5wnU8wHmmDWjlIfmVeNrcGtSSUd+7UzcwSIr3pB9x8ihhO6YodZA5U6uT5OuOK11V8p542tOOGt
	yoeZM72Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1oQ-000000010Jm-16wY;
	Fri, 11 Dec 2026 14:41:30 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1oN-000000010JK-3RT5
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 14:41:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000088; x=1828536088;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UeCXbtubBdYmISVyFE+MUzkNbREDfq463f1HMP3TctI=;
  b=OZ0PyqjRFa5HW62lRGOaF3V3ylaZz1/ePoeVaiiRY7Maq/o/vZ0mEF7U
   f9+/ilbAvKxoHHR42v+sdjxchGomTs2puIyxPz5FK3olv7eXrwXyypoq4
   M+Q75NRCVXEiFme75P0om3m3omc3zyjqCZeQBnu59dDRcay/V/ycXRqJN
   OAM0VBM6nTOWoDRc6HK4BlBoL+oQf18VDzpAQHWmIWG+zkIbHv9oXLfKw
   CMEAVlVe1rcwILHo2lDvU2+I55ByrZ0ZaUHkI/yoza658NYlkp3XhyZpc
   Crrk1BiUZzsHzU5Q0ADZ57I1nPuNq+s4o+88vXJ36UpYEMJ00b5B5ggvw
   Q==;
X-CSE-ConnectionGUID: liBP9sAaTlqmNuG8+ecq+A==
X-CSE-MsgGUID: L8QLrECSQeyxYh20Mza9eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5927321"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5927321"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:41:28 -0800
X-CSE-ConnectionGUID: i4cDZEB2QN6tKujpqYf6gw==
X-CSE-MsgGUID: 0msiWwCxSjm1ff/kAMkiLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15661397"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:41:25 -0800
Date: Fri, 11 Dec 2026 16:41:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and
 program host CM.Lx at init
Message-ID: <axwLkrceSW5FOavj@ashevche-desk.local>
References: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064127_892717_F90D0157 
X-CRM114-Status: GOOD (  16.39  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:22:20PM +0530, Tapas Rana wrote:
> The repeater init assumes the hardware powers up in a clean state and
> that the host-mode CM.Lx programming can wait until the first
> set_mode() call. Neither holds for a device that is already attached
> when the system boots.
> 
> The bootloader leaves the repeater enabled, and its supplies are shared
> and always on, so the repeater survives a warm reboot still holding the
> link state it had before. Unlike the PTN3222, this repeater has no reset
> line the driver can pulse, so a device attached across the reboot keeps
> the repeater wedged in its previous state and never re-enumerates. Force
> a clean state by toggling EUSB2_EN_CTL1 off and back on at the start of
> init, before the PHY re-initialises the eUSB2 link.
> 
> The host-mode CM.Lx programming is only done from
> set_mode(PHY_MODE_USB_HOST), which the USB stack invokes after xHCI has
> already powered the port. For a device attached at boot that is too
> late: the repeater has entered an Lx state and CM.Lx is then prohibited
> per the eUSB2 spec, so the programming never takes effect. Perform it
> during init as well, so it is in place before the PHY and controller
> come up; set_mode(PHY_MODE_USB_DEVICE) still clears it for peripheral
> operation.
> 
> While here, widen the RPTR_OK poll timeout from 5us to 1000us. The
> 5us timeout was smaller than the 10us poll interval, so the status
> register was effectively read only once; a device that is slightly slow
> to report ready could spuriously trip the "initialization timed-out"
> path.


Seems like AI generated stuff (previous patch has same issue).
Please, reword the commit messages to the point.

...

> +	regmap_write(regmap, EUSB2_EN_CTL1, 0);
> +	usleep_range(100, 200);

fsleep()

>  	regmap_write(regmap, EUSB2_EN_CTL1, EUSB2_RPTR_EN);

-- 
With Best Regards,
Andy Shevchenko



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
