Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5033606A693
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 10:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nTR3iPnu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdrDv6p6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Iln0//YLUiXiFW16642LDhmEUWNlDLr6QwgBUFAucQU=; b=nTR3iPnuAqLack9a78zSteRjoW
	8YrB0pB56Nb7ZYgBMmWJogUX2r12nlmI4TNLb0r7ifFhtrn8JamO4CavSlmS9qoLBPzQ2q06M6of4
	DufCAwQ9LvkJLSEOuhR1BUeAgWc8aH6zzzCvBsu8xhrRJMPZhEn18zDPYjsuMQAt5yIZU89fY/Nb8
	4evmFfPiz/9pI1JzvSXXyk6VHZ2Y32FMzdg9WC0nYJd5hANEy0uQ3gv33Z0IHm4Bh9gORqxXAvmpz
	FigK/0Wj2BrQd15/nApO9iSfRdNA5IXpioafP/aosEI/nNM5qzkYNwgs/OtBVTx5xwzSkkS1eX4G0
	3Eyj0Ppg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWAW-00000005GnG-2IMb;
	Mon, 07 Dec 2026 10:42:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWAU-00000005Gmp-17D9
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 10:42:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8819E61356;
	Mon,  7 Dec 2026 10:42:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F4C11F00A12;
	Mon,  7 Dec 2026 10:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640121;
	bh=QWuCiWsJinINr7iOKSor2XdR/H+YtQvVGDaqemDxWyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EdrDv6p6rP+YW5RXYXi5l0s7WhcbMWxYhv9s6uN0rRVys1izi8SGE2KI/KBwP1kA6
	 EbIrOPRT2NRHlCdMBJr+3WsaUgPh7QNFyq4LqLOnBGUx7ePrWX9IUonU4LbgVv0eW+
	 mvKss5+HQMrZqwPJANNU+PPNYSEHnnAAvza2ELyrwrOaKYNou1mDOaVil/Rq+TZNXy
	 UKzo+dePjRn48ij4uBBBms1vnjOUR49oR0/m+04bUGYfaSmYM4PxROGR9PRmgXzvdg
	 jMTZwauX+4UVEBzzY4HpQMy3SDVsW8pAPm2tvksMp4hCVTFSPl0lj/C1QBKG4eElC2
	 0fsA5GZrBWaRA==
Date: Mon, 7 Dec 2026 11:41:57 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Message-ID: <pahfmmwvoo7r44axbnpf36o2vho3gg4orrqmblomfwbq3gnvxs@3ewqodq2vbar>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:29:10AM +0530, Mohd Ayaan Anwar wrote:
> This series adds support for the Ethernet SerDes found on the Qualcomm
> Nord SoC.
> 
> Nord uses a QMP v7 SerDes block, which is an updated version of the
> SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
> currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
> SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
> to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.
> 
> The series can be broadly divided into three parts:
> 
>   1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
>   2. Prepare the driver for PHY modes which require different SerDes
>      programming and readiness checks. Existing SA8775P behaviour is
>      unchanged.
>   3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
>      sequence and readiness checks required for USXGMII and 10GBASE-R.
> 
> This series has been tested on:
>   1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
>      fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
>   2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
>      qcom,sa8775p-dwmac-sgmii-phy compatible.
> 
> Changes in v2:
> - Group standalone compatibles into a sorted enum; explain why Nord
>   cannot use the SA8775P fallback: Krzysztof.
> - Rename default_interface to interface and fix alignment: Lorenzo.
> - Rework the series to separate out v5 and v7 support. v5 only supports
>   line rates of upto 2.5G. v7, with its different register offsets and
>   programming sequences, has support for upto 10G: Mani, Sashiko.
> - Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

LGTM with Lorenzo's comments addressed:

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
