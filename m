Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87378606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 10:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUMnCCXG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V7vfmqeP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qvy2PWBLYadPskYEPuBnnA/M/+2Y3FzCO+MDdBx3JTs=; b=qUMnCCXG5pw7/h9OzljbmscRCd
	IVe2IJGNwAxIjm8gwKsTtw1gSRtAyD8K1MCyPZ+ZVQReCVhFN+IkgOIyD79FrsBVrS5ytGKRMZqND
	fLC689xXg2uahNm21huykrs/GKaYJg6kxyA+LYUBi3Iy1pOZkTjjJOuysRcxjSOqCe/4veBMUwsjq
	Q4v6dzmpVwtYxA07sYj13xAlPCeF88tA0BUsgnLCbMR9mo1vzef8Gir2nTaoqSrV8ehlOMylDMM2s
	ZFTNO038vn6lwb87Td+thjz/+ODVcRZaTqRiU7sZeTy+cHBTt5MBdDPPX7JBX38AmhSvMDIsGXg2P
	YAG71XkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas00-00000008hXK-1Azt;
	Tue, 08 Dec 2026 10:00:40 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarzv-00000008hVC-1ULE
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 10:00:39 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso3865265e9.2
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 02:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796724033; x=1797328833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=V7vfmqeP+e6hnSxnYCPFheRZx08GD+h/KF9/6ntp+xF6RhEEZ/dcciw4ZMSFToeI0j
         QKNa6cytlwadhsXbEqlpsEnucQPqa2pXJjbTcGdEb+atc+6MWXRVmnSU3GFH8Ai+v88X
         vdRQPsQ1VCjFHkZrM1/VVUkMhwRJ8xxATrnqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724033; x=1797328833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=eUY+670flCJFT1Gb9cVbjFOyaGaOuNZPxZpRW0QBCtC4lE8GXC+E5fWpHmqIvKovST
         HhMKprIw9l2Jfqiotk/J25hzqq9vXFk0KchZB7GepXy6fyFYZC30VkNXEoYhIoLKXd7l
         3GMIxVSc1L2HcTNiEGdYjX6tLlQUOGifWeSoLyuK/zUGoSPGWpXCn6UZLaBMiBRYBcL6
         rIzkJq1KwAWLrCQhBxqrM68WpijTai8YrtTDJRw53bwBOI99x/wta6n957DoTB7pR0Td
         eIMB88getazscbLZFhM9x7naWSMr7wREClU6/hbv/n7Pgm86I4gKRfGXBhlbP2NWqSKa
         rI3A==
X-Forwarded-Encrypted: i=1; AL+hErF0bB1NPNrsCZNe1TPwe/26SwTG3+slhDxV++95/IZYtug69f9eKnncuOlO1+d22NNunbgf1YcuJHk=@lists.infradead.org
X-Gm-Message-State: APuU4Z93rm5kMl8IZoihvutKX+5Z/Ii+zWrPEjwy8hNWXSR2ivGxwiUl
	OhSL5GCjTRc0zMmXK+Q4TRZb8IbOalATNFV3anhIEJ5vmpBEu3SjbqzNMEjZ59gJzxicQROHcqh
	1BFVP
X-Gm-Gg: AZFdTZea91r5zBxBb+9/Yf5vvIhUW2/cPemrV5XEe5sHLdNiyeQ8huw5DzQhAlZJPv1
	qTrP4SlEMo17D4ThNC+KyjLn1ltIetGS18M4bwPGd/eShvNHlBgPy6lZsvMwrfCAJcf9gsWzK8S
	polp/YxIcim2PBBxVZJB6W8qA3YCQ2BB+8GuOoAjNa+lq2Hr6d7K3p0sliQzMH4IEKVyEQh3ogv
	sxotLxLSF1O4DB5KbK3chWpYY49wHb80RPqllRo992xjhHaKTf4SxtqaE67Wx0EMDhU8pMZhpYS
	6b36jxnLKUOfSzzOhpkmrrnNNre1M5qGkuzkBfigS+rMxWi53bkJKNQ93iVGXHX/enV3MgStXD0
	7HoUOS0NGwxCrcWGFNX2FWRq5G06ac9rryXoterVZzouCTALA3cozOPcRytkbf/ZmKiD/tP70JU
	/OsbJQ/CjIp6PuV8zBkESnZGK5m6kFE0zLQkhm7km9VUDRtY5WT3bHOPahou/RK5HbFljzMYqXT
	4RHwDNcwT5x03LqKrIlr+qsKUTrUz4uUJDJh44GDL+bXxFmOvepU7V/d1F0Yz14ocLjs6U33tNr
	Dg4xR7NJ0Db83Mz6w68QhzDxxyiEOJvNA8wX13M7Sx2DBk0+U761s1TF6wPV65QdoHE9bNmrrdB
	0ShK54QVan4XvG9M8EjaO27CQ2FnV966V61NOl5Badef3FxEIv+AnfXJYT5UwCjNjFWowOpSqbb
	l90V6jU12H+2wgNepGt3mh9fFVG2fu7p0n
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr257133235e9.11.1796724032228;
        Tue, 08 Dec 2026 02:00:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm65668905e9.6.2026.12.08.02.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:00:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Marek Vasut <marex@nabladev.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	linux-phy@lists.infradead.org,
	Pankaj Dev <pankaj.dev@st.com>,
	Rahul Kumar <rahul.kumar05@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Christian Bruel <christian.bruel@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	devicetree@vger.kernel.org,
	kernel@dh-electronics.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY
Date: Tue,  8 Dec 2026 10:59:18 +0100
Message-ID: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260902141312.649406-2-marex@nabladev.com>
References: <20260902141312.649406-2-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020038_065627_45C6B11D 
X-CRM114-Status: UNSURE (   5.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
the onboard hub.

Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Marek, patchwork (linux-phy) marks this series as "Changes
Requested" and the only review in the thread is the Sashiko one.
I can test a v6 on the EV1 if that helps.

Thanks and regards,
Dario

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
