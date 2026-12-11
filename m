Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453E2606A330
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 14:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wuNckxDV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S7hhKpQ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HueaLgdBtAn2Lrcuf2v35D3B8Ni/6YmCJF21S1eoXtM=; b=wuNckxDVVglvn5kotyiWBQ/3Lv
	K5q9BnVL/I5rqNHZKuA/Dj7t9uxqO35ttXdE9ECCL8YLoUQGqB3kj2c0snmgBKw0Jc86gFrGiWjE/
	VCKnNeyNTvDp+WwKjbXxU9T9BwJRpWau60SLSktWk2nYkCsch4y92zjricBnx+hWSdW2lUYOHBnLw
	bhSW0mrme6xfudmcgKHlwX/Tx8+FJWwh/cXnuEDH7Lwo6pYhERcyvOieFK+X1zS+PaQlvAdhrVzBB
	cnw1boiqUXngSSjTyRxEcVQT7WtbBtAWTRrwS2OjFz74NNQnncPK8ezjlEgDa+BuW7qMQmFwXV84Y
	uV8nL2Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1nE-000000010Cf-08mQ;
	Fri, 11 Dec 2026 14:40:16 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1nB-000000010CA-3B6k
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 14:40:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000013; x=1828536013;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O7W59fPRA9IVczBhXDVrEyNcpVnZdkQBqZXcPHp+bxo=;
  b=S7hhKpQ0aQp8bAn75lU+LptIkjwmZWAVNBVxxhxUjuVKyUDH32FKdamD
   +1bLAJFGkZfps5s4SEzII4BlZ5dSz1FnLpbYmnQfovD1VFxJJcCUZ0wHE
   qu0mk+jgaAH1zCVO/XhauMzT0gR2jhWuRmz0A8o4UUUGUA0RT/6tQ5CWA
   GiiIjbuqskavQWrYaHBYwd6CJKFhpijCcrL4xDqhoxaXVnZ7wsXtxrLuk
   G3LjLx+CzBuylfr5k07dXyLhTOmLOk5S7OD8MkQZWrltWJjQ63GqWmL0h
   vQX3FRrhygZ+C0bRORDJ+m5e4oSg4wd0VuOU3ZttKbGxCXAhjqQpyn4xd
   g==;
X-CSE-ConnectionGUID: Kasw6+U/RvuV2xLJivZz8g==
X-CSE-MsgGUID: gqj5OvqJSvG8MLA9EZRFPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6139484"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6139484"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:40:12 -0800
X-CSE-ConnectionGUID: k14ELh3PRoKVWUWELmFt6Q==
X-CSE-MsgGUID: 1nLDR1utSSW9VseMoAGmWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16435250"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:40:04 -0800
Date: Fri, 11 Dec 2026 16:40:02 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	abelvesa@kernel.org, krishna.kurapati@oss.qualcomm.com,
	sboyd@kernel.org, angelogioacchino.delregno@collabora.com,
	wesley.cheng@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
	Siva Rebbagondla <svr@qti.qualcomm.com>
Subject: Re: [PATCH] phy: qcom: eusb2-repeater: Enable babble timer on
 SMB2370 Barrington V2
Message-ID: <axwLQoSwsHkobBb3@ashevche-desk.local>
References: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064013_833788_56DB4A52 
X-CRM114-Status: GOOD (  20.73  )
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

On Fri, Dec 11, 2026 at 10:15:41AM +0530, Tapas Rana wrote:
> When an SMB2370 eUSB2 repeater runs in host mode, transient glitches on
> the USB 2.0 DP/DM lines - for example from ground bounce or supply
> disturbances when a charger is attached - can drive the bus into an
> invalid line state. Without any protection the repeater keeps forwarding
> this abnormal activity downstream, so an attached low-speed or
> full-speed device loses its connection and the port never recovers: the
> device is not re-enumerated and the link stays dead until the cable is
> re-plugged.
> 
> The repeater provides a babble timer to contain this. When LS/FS babble
> detection is enabled, the repeater stops repeating LS/FS bus activity
> that persists beyond the configured timeout instead of propagating it
> indefinitely, which lets the stalled port recover and the device
> re-enumerate. Enable it with an 800us timeout so that genuine LS/FS
> traffic is unaffected while a stuck line state is still caught quickly.
> 
> The babble timer must only be enabled in host mode. On Barrington V2 the
> hardware does not force the timer off in HS mode, so if LS/FS babble
> detection is left enabled while the port acts as an HS peripheral the
> host starts the HS chirp handshake but the link instead drops into
> suspend and enumeration fails. This breaks peripheral-mode use such as
> USB download and flashing, so BABBLE_TMR_LSFS_EN must never be set in HS
> peripheral mode. Later Barrington revisions gate the timer off in HS
> mode in hardware and need no such programming.
> 
> Read EUSB2_REVISION1 to detect Barrington V2, and only on V2 program the
> babble timer by USB role: enable it with an 800us timeout and LS/FS
> detection (0x0b) in host mode, and disable it (0x00) in any other mode.
> Leave the register untouched on other revisions and on other repeaters.

You sent two separate patches against this driver AFAIU.
Do they have any dependencies?

...

> +static int eusb2_repeater_set_babble_tmr(struct eusb2_repeater *rptr,
> +					 enum phy_mode mode)
> +{
> +	if (!rptr->has_babble_tmr)
> +		return 0;
> +
> +	return regmap_update_bits(rptr->regmap, EUSB2_BABBLE_TMR,
> +				  BABBLE_TMR_MASK,
> +				  mode == PHY_MODE_USB_HOST ?
> +				  BABBLE_TMR_HOST_VAL : 0);

We have regmap_assign_bits().

> +}

...

> +err_disable:
> +	regmap_write(regmap, EUSB2_EN_CTL1, 0);

Respectively, regmap_clear_bits().

> +	regulator_bulk_disable(rptr->cfg->num_vregs, rptr->vregs);
> +

...

> +		dev_dbg(dev, "eUSB2 revision 0x%02x, babble timer %s\n",
> +			rev, rptr->has_babble_tmr ? "present" : "absent");

Don't you want to add the string choice to string_choices.h?

-- 
With Best Regards,
Andy Shevchenko



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
