Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47247606A326
	for <linux-phy@archiver.kernel.org>; Sat, 26 Dec 2026 14:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZVBOrJb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jGRr9gmp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Tl1jziwgwUSnz2YY945e+WkQwror2vGKUBXQryP3n5s=; b=jZVBOrJbnBQ46THw/UcnRYLWad
	Lk/IBZCOnrUkYpSFVmKPOMy2bm86mufc9au8NXb7h4O7J7Yav2gbhRlia/bm/2U9zsFjSvve03OWN
	uJD3z86Thnllx9N5I/U+Ijq1aBRH08pw1cHJDF+8Vq3IH3wPR3rCaRux+6zuoNVaVEXTXCpx4RBgT
	Znr4PLvx23KbDyYFf3/fXOPPWKHYkJKRjld4pC3H9qx1KpORV7v83LVuBFj/etWQu3t7LMIOS/R8o
	bUBypVl+0CtAKKraTPSb/eNgr9/nSqfgHtOzRrh/1grM4UcUHmZ8PWXqkYZobcTNnkRBaq8ceVnZ5
	F2elYgFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTCQ-0000000HWxJ-3mhe;
	Sat, 26 Dec 2026 14:56:47 +0000
Received: from out203-205-221-202.mail.qq.com ([203.205.221.202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTCN-0000000HWwK-0Cs6;
	Sat, 26 Dec 2026 14:56:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798296996;
	bh=M4UfwpyarKx6zKhOOrgY5xK0Jzyp/g5ZgxzvSThnq0w=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jGRr9gmpuiYwNsKngYHxD1LrZSG9J5DDgbomDeBYRLrgL6M61+ceqJONQSZjDINfV
	 UbYljQGdnaZCIZ/bTfQCGUIBULOFxwStHd4GZgdpy+t7g+pAGelRGj+JrnKfVQXmY4
	 GiEVblz4kPC48i5NjvxZYUrfXhgg1tUzzthdqgrM=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E223F0DB; Sat, 26 Dec 2026 22:56:34 +0800
X-QQ-mid: xmsmtpt1798296994ta34uif09
Message-ID: <tencent_EB85B560133A5DE6A55D7AB24AC4168F8C09@qq.com>
X-QQ-XMAILINFO: Ny8TND1S5Qyde3Uly+0Dr01vM6KYq8rDmR1/5wvN2iKmd9l/TTA2BzTAGfZ93U
	 hBfbxHWovsDLW5pG0scRXM1XtvSNM0oeFiESHE9+JUYg3n6A4GLRk2tRHGxD8YBQT9Z2adVIPBY9
	 vtHwty0+qx3N/VNPhD+hrBxJ7Psv55/pVjEs7KTo3Wh7ZLrAsnqoQJsm//wkPvT4QXpzjs5/8O8z
	 iOJYfOhfg1EZCmKCBnPydh4FtdP1N57SK10w1IN0bwWN0iDuDTlvulzYhdnpSPdHEWZ8CUrVTtya
	 JXo83hAq6ZIhy/fKsZndiz97CqX5hSPQhJfUWgbLQDK55LCs3FZcIxhafYv5IkeZH65TuA6vw0yW
	 +UHzrCjVxvU9P+dLSkw77zLYFdv5Xwu+3oDtXhEdsGiukkbzW7GASwzdfl+hLmPxrDPZ0i9hzClZ
	 vxvsDUlkCD33lNbpsGSmmKunKZ8GHMmH8cSrpDqnL83oMPZdJTY/hx3MnARx5RKbf6pj8jPPVsxZ
	 31fhWsEBfr1sX+KDDw5ogqqQYSQZrBtDE0CQGFmpzJPwkMGB4Hi59nQqaEn57drobf4Xk8W+jm4f
	 k7g7XN/ITWWcJyLnvNNgPZCYta+Zmo2idwUOLU5Tkh/BDhsPCsqkL6I2J9HhI57cz5T1IoAW4+mS
	 4u5gX0IlMo9pkNU3C+czMPmow2dH3pOin5MndlG2BlsJvCU8i1Uo2+RkGi7JbmTy7NGweop725Sl
	 0VOQvjnfkEP4APqX9xp39tVXcLEN53WUv8tx+6qyMDVXPtSPebIuvKzkAkiistdgMVxG9OYPdfns
	 /rvlwKMDgLUDPfoShR15eu/i80XwuA8EXtKL9F54XsYk2o6DpuyuPT2dDcjueIn2PT4tK6cQeU0J
	 H05k/Ap3Gml3BWkABNjfAP1voyQTjYQTJJOiNXeYaq37e4fSoc8cOvOs5TX0LPlD8KMmtXN5tffD
	 JKOMDfIso2R1Qb1xPZCNVAOADmyjcXtx+64I5PBi+/DHfknWMN3T9V+foyYaAs5PisgrsG3N7aEo
	 DYc9rbNvPhcjxuQ5ivEAl22CRfLRDP8ElxWaKyR86PmmJ0wsGRTvndebcUbfhZIkpKCoA8kt2weZ
	 BEypJCMVTFJVGW1HkDbJ/2UTRE+w==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-OQ-MSGID: <d56e95013991d3fa9fadd50e9c14fd05@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Vinod Koul <vkoul@kernel.org>, linux-phy@lists.infradead.org,
    linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] phy: rockchip: inno-usb2: ensure PHY is running
 when clock is requested
In-Reply-To: <20261110-phy-rockchip-inno-usb2-clock-fix-v5-0-d2e24582ab22@collabora.com>
References: <20261110-phy-rockchip-inno-usb2-clock-fix-v5-0-d2e24582ab22@collabora.com>
Date: Sat, 26 Dec 2026 22:56:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_065644_037223_F7F79C07 
X-CRM114-Status: UNSURE (   7.29  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

I saw that v5 is already queued in linux-phy/next. Here is one more
board result from a Cool Pi CM5 GenBook (RK3588) running an
Armbian-based 7.3.10 kernel with all six patches.

With v5 the previously failing platform suspend test completed, both
on a fresh boot and with wakeup disabled on the USB keyboard device.
After RTC wake from s2idle both OHCI and both EHCI controllers
returned 0 from resume. The USB camera (uvcvideo), Bluetooth (btusb)
and keyboard (usbhid) were all bound again. I checked enumeration only.
I did not test video streaming or a Bluetooth connection.

Lid-open wake from s2idle also worked. With deep selected, the
processors and core pm_test runs both returned 0, although I saw a
Bluetooth opcode 0x0c5a timeout during the core test. I don't have
per-device USB confirmation for those tests or the lid wake.

Further full deep-sleep tests are on hold pending SMMUv3 system PM
support for PCIe on this platform.

Tool assistance: Antigravity CLI (Gemini Neon) coordinated the plan.
OpenAI Codex (GPT-6) checked the test logs and drafted this reply.
A separate Antigravity CLI (Gemini Neon) session completed independent
blind verification of this report against the original test logs.


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
