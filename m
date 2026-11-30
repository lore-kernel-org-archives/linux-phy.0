Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A64A606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KDVObXRY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjhJ7wp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZAHTYwsM08ejhFHE5rqAMbkxEDLfQIvklrf4Qu9Jc2c=; b=KDVObXRY695jJ0POnQRIgbMqMi
	62/+ghML5ZJqxqTaGMhhy2knogY+Bdnx6qlFUM8ceb6z0/M+OfUlWRlayge5GVNEuGN9kSyL4e3Tn
	iAEwi/BO49+N5GGDw5+5WjIHHiDnMqm2hyr8yLa+Zy5BKKjOFjLg/YVwKp42SQdvWGuJWb78s+YHV
	j991QHOvg2Ha5BZKOO6Qn4f8dNfjGqa3WT27vN7O6lIdIAWWlfF2Au/I4j+YYOCs+5wCiMV9zyd3U
	qrczAb7lghFUWFRWNpj8wMzIiB5TJb+gbVZDVpLSqTVaWdB+jqtW6crZXX8bQPYWy0mBDxUgUXLck
	ux1o+UnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsW-00000002vOd-1959;
	Mon, 30 Nov 2026 02:12:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAb-1lQe
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2578D4496D;
	Mon, 30 Nov 2026 02:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275DB1F0092C;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004713;
	bh=cJjEAcJfAnucihTXPQ7C34g/chRm2QvtTfSV3mO7OVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fmjhJ7wpIUfdMdCfcsMZpDTOumuCv1DpJzXSMHesaNI8Jg+BTaMQneedQZAXKbw6c
	 GOVu+KzfBBxO8bvdstEMkGTyx+/r+5/ANzmfjr3N5CXCDipQVD+LlHsoFUJG62CXRO
	 ZfJxXEsz2BVZSsGGj7kKHw/iLcQ2QVJeuo9zT0jecoKCex3sI63negfOuSR19QzMKu
	 2vHoGojK/8Nvqi/85Q3CAYwi8veZeL6UKzpWGeABErmn5YUjo8En0YqcAOmVGa8VB5
	 FTt2JMIjmJtu0LYtNIIirXWABPgNAuBGl+yI8WxABpzcfwnB8VffJCX9pgD4XCaYtV
	 OEiG/i7unO0tQ==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, linux-phy@lists.infradead.org, 
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH] phy: cadence: cdns-dphy: Handle TX clock enable failures
Message-ID: <20261130-worthy-shapeless-ibis-b05fba@quoll>
References: <179598033780.2.12207855005478822008.pattern-ext-083.10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179598033780.2.12207855005478822008.pattern-ext-083.10@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On TI K3, the Cadence DSI bridge calls phy_power_on() during display
> bring-up. Either D-PHY clock can fail to prepare if its TI SCI firmware
> request fails.
> 
> cdns_dphy_power_on() ignores both clk_prepare_enable() return values.
> This loses the original error and can lead to PHY register access
> without a required clock. Cleanup may then release a clock reference
> that was never acquired, triggering common clock framework warnings.
> 
> Return the original error before programming the PHY. If enabling the
> PLL reference clock fails, release only the PSM clock. Later failures
> after both clocks are enabled release them in reverse order.
> 
> Verification included static review
> of the clock and PHY core paths, git diff --check, checkpatch.pl on the
> diff, and a warning-free W=1 arm64 driver object build with the TI SCI
> clock provider enabled. No runtime or hardware reproduction was performed.
> 
> Fixes: 7a343c8bf4b5 ("phy: Add Cadence D-PHY support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/phy/cadence/cdns-dphy.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
