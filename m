Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17233606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 07:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ElMLpEc4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FvBps3HG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2GWu0IYule+3jhZrIGo1Ku44KCEnNHmSLqHy+6HfkAc=; b=ElMLpEc4iBtSLCl8CIMW7zQw8p
	9Jh29ZXR4IEE9UWjfuJ/l1+q9zDAxviGb9kHy1DO/HFD8dGs2ccAsvT9uloeJC0cMGXoHi1P1th3a
	oCJadsiwmCn31tz9tZwCnewm9OfTEogYKA15bNhf1syKDtZqtsmGc1AA99z5VvRHv8Y9MZxB4hIJk
	UyiC/+IIA+5X3ynAC4mjmrSHtpoJu9tubf7rVaGjnszobdeIglskMRWzqgstNCWywF8XRaTUVFJEo
	61CjyV2lH80PsK4xbzkalMnIiQKBiRqT0gqkHo0WGbV5l4nqSF/wJcfC8Y8kjEM72yxH+wbd9qA5d
	qOckKTpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapka-00000008PWH-2Wt9;
	Tue, 08 Dec 2026 07:36:36 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapkM-00000008PVA-0K4h
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 07:36:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796715382; x=1828251382;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Wyl/x1rhKgznAGieDEdIJtH6Xk5hKjgAeWKshGAbge4=;
  b=FvBps3HGodaMQCea500AoVtroA3qxW4NHI3kb155vdBdXXni6vAvOGDR
   7qLIkiz8YHIBFfXe1G3rCQVUEEZMpNh4yiwCfFBYngzNshHeGIQv5alnl
   lUz15rzmNLG6rM1GyQ1zDBmxUftafw8KEuWDzm5oDm2jrGxCy4LcKOU7H
   2IQnIelTqLLSPxGU7GTJJUakM/kO87mSqvTCXt9bVb0SuTIoqHweqNeEg
   MwaRhApuZ5/3M6ox55PiL0Mplz9ZiEXJerXecGXqESaTtiwWU72chKQnU
   3e9SANIDo+i7aXPbAIYBEUXgyhsc3ar0tMpiUauU+/bWJtRLc7QRFKTB9
   w==;
X-CSE-ConnectionGUID: ip1TFx/wQsazYlt/qVBzGg==
X-CSE-MsgGUID: LuugQcl7Tx2AHQugD1VHJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5550485"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5550485"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:36:18 -0800
X-CSE-ConnectionGUID: fCGaMomtTtyqxntRd2Ws3A==
X-CSE-MsgGUID: 9cQQE4E9T0KNuqdR7e2NSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15047659"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 07 Dec 2026 23:36:12 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 3008699; Tue, 08 Dec 2026 08:36:11 +0100 (CET)
Date: Tue, 8 Dec 2026 08:36:11 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
Message-ID: <20261208073611.GE3985361@black.igk.intel.com>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
 <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_233626_197939_DCE94FF8 
X-CRM114-Status: GOOD (  27.50  )
X-Spam-Score: -4.5 (----)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 07, 2026 at 06:01:18PM +0100, Konrad Dybcio wrote:
> On 12/1/26 8:41 AM, Mika Westerberg wrote:
> > On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
> >> The Qualcomm router firmware requires a three-way handshake during its
> >> suspend routines as the OS writes the SLP bit to a connected device.
> >>
> >> Add a hook right beforehand to allow synchronizing right as it happens.
> >>
> >> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >> ---
> >>  drivers/thunderbolt/nhi.h    | 2 ++
> >>  drivers/thunderbolt/switch.c | 4 ++++
> >>  2 files changed, 6 insertions(+)
> >>
> >> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
> >> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
> >> --- a/drivers/thunderbolt/nhi.h
> >> +++ b/drivers/thunderbolt/nhi.h
> >> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
> >>   * @release_ring_irq: NHI specific interrupt release hook
> >>   * @is_present: Whether the device is currently present on the parent bus
> >>   * @init_interrupts: NHI specific interrupt initialization hook
> >> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> > 
> > pre?
> 
> Yeah ofc
> 
> > Also the tb_nhi_ops starts to look like a collection of random hooks. I
> > would really like there to be some logic in it rather that let's put there
> > everything.
> 
> I think that's what every 'ops' struct trends toward, in general.
> In this case it's vaguely "a set of function pointers that the
> NHI driver can provide" and I think it doesn't diverge much as
> compared to other function tables across "<protocol name>
> controller driver" in the kernel

Yeah but it cannot be that each "vendor" adds their own without even
thinking if there can be some common logic everyone can benefit. Now we
have Apple/QCOM/MediaTek adding their "ops" so we should find some minimal
common ground here.

> [...]
> 
> >> --- a/drivers/thunderbolt/switch.c
> >> +++ b/drivers/thunderbolt/switch.c
> >> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
> >>   */
> >>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
> >>  {
> >> +	struct tb_nhi *nhi = sw->tb->nhi;
> > 
> > USB4 side should not call into the NHI like this.
> 
> This was my immediate idea for how to synchronize this. There's
> already a couple other functions (nvm_authenticate(),
> tb_switch_add_dma_port()) that do it for the exact same reason,
> to get the ops pointer and perform some NHI-specific action
> immediately preceding/following some event

Those are bad examples, they predate USB4 and I would like to get rid of
them as well. Definitely not add more.

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
