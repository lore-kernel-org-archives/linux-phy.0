Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A514E60DBC4D
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMhMLmXg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bEAUd93nLWq7L6oFh2URBdc3i5Ca/WgzxYzFaEI5AkY=; b=qMhMLmXg838IVf2WmDqtsdlxzE
	Olhe1cFaoVDCrxY3oR0tsBjpG6yyZbErsdG+IUpAQQDny5yH8fbXS/UOA5CfZo7byE5G3uCcAq7Ff
	DfPf9+jWw0BFhrXeh6nr5PpyNk8Hq3ztjhrfcELcnkiSHjxEz03MPDrX2ceDNoVS7rZcPWO6qaOn6
	wkg6ESBSK5bM4Y554VbZhNQ+LEgnJ1744Zl6XOsqun0lgrWKykgyiX0gPG95SNUhry/BwOq4NGX32
	XirZ3ZTcJk+Ab1R11hXmutKIuIIFceoucT+Bw/35hkW43MIYHRYShEXGHzK+mfonJTRMD+WqszFzG
	jvn8LUeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWv-00000008qmg-1JcP;
	Mon, 21 Dec 2026 17:50:37 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWV-00000008qMl-3h4a
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:20 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so305995e9.0
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=QrhfQ7KhBkAFZezRyKmEFgkIsv0HU9p2b8t0vC4sCuHwzOQKVtKycmXUGrvLOkTX5V
         kJBuYeClEkIql3VhV3K6IRU3QXgrqnxrl0JAE8Dsipds7lla8L5cgpbewShnWcThv1Kk
         mJMyd6SBUqeYzvChhh28F3w2OqXIz2sqwtQ7JiGVBDnYg7Ame1lECih5DAZ2fLkhLWj6
         HO7h3hmFcZc6NtlcQb/Zd+kXPK0OVF9oon2Yb4Cd2cmflWiyPuqv9jcdMSgzjiSQQncw
         izGjZ49Z0IaXpnjq8z3I7ACId1hJfodswPyuNxPfX50/1mCmEAjEDy0Mbzy0yzZidw9F
         LU9g==
X-Forwarded-Encrypted: i=1; AL+hErGm1zgLhHxRyj8bPEgm0YsxTj6uXyETdA9REqAejiiR0t5rdyWL06lPi0ji/ffGxxc+8tlbw4P055s=@lists.infradead.org
X-Gm-Message-State: AB4q+uFbe7Nhp4vJtkCyZWquXsvK+bFc5tnUzNzXFowXwmTU/rSMZPu1
	r/jOJJVPLhH4G/hHwcBXmEGbyj5v9QGD14IuoMtoHWZi2hhfTs8mv0UN
X-Gm-Gg: AZFdTZecLPJmcBYeH7/eJYF7fOh3JExbjT7ghitH+lzkCBZGFUplJPn72ZbuJmNaFVr
	ckN69Jj49vLjMdSZdxvwDfKAgXmGVw8noBr97oJ9Uv/k/YBq64tgd1DWF7TMVl5i0woIwzXEOJv
	l2GSbZ6MzD1Dydg6eZjpUh/XzxvEu7EXq1h5ZN6DJXpWYzAejN75CQnoZfOSUNXf2U/jq0toNQT
	oxKkVituA5EIwlEvhEOhNVZLjJxis7UhcEbuWeph/Bz9OeOl7nPJap/oEfqlynM65DxSg2fNFcX
	Eji8MIMFf/YI/yU1Zliepruxr+lV7ShOBHtZrcpucoQFVGiNUD5nKUe0KpuivFPD3KupgLPt53/
	uRCa87ZXyXCge6jIasdelzcrhHQW07nLLDj/XWzWFmYVZYXqaaVPAwCGb1AoWTD9a3+5+28Z36A
	kpWOIvKsn9E1lF5FazLmPxxK6JHAkZuRbuLX5N62G91r/2Gk+2knyOWeOg9k0JPCCpOjexRIb9A
	yrU24FNHt4dWcwnmpS9k3wdPZ5delkIeuvr+JeY0W9YEOL49imtDEfNl+uALO2r06IuLQ25Ur4m
	XM4dLy8cRh4XFHMqrgtN7A4hYGGbmJNPsT2P3fsqh5auG2PaiaICtejFt0FT/YjUvN7gNfWE8Wu
	v0W1kIfzyOrzmfZF4AkJNJtQAfyYMGlIpcBCiozaS/jcx1A==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095012_053066_DC087544 
X-CRM114-Status: GOOD (  16.53  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
