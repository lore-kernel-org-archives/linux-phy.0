Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A783606A695
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zPWAkc37;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=soheyb.dev header.i=@soheyb.dev header.a=rsa-sha256 header.s=cf-bounce header.b=BPAnb2fi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=gXYfLiO8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:Cc:
	To:Subject:Date:Message-ID:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xCMvh8GJMz0IZk5E1W/blsEJ1YoDmE1TH4wy4CYM7UU=; b=zPWAkc37R82XezA1NXqurV0XuX
	0X0OOV8dfRJ7Sw+UWdRmxXKTWcifs/5a0L9xMKfqwaDqmBJ5hAzzrBqGrtx0tObHet+9p/yaVZNmm
	5H43vk/1yXPp5m9X5TWA4AimadjkTdVfhmsWybbmb6oZh7EZkXl9uvIZwI9EMFp2Xos2UIRh5wiyk
	KBas5mXpgJJUrt+2AeXCOiq4qKIPQsuHlLtuanO9A/wY7OPXaobdxlOvwEt6H0R9HWIyfLluJLqfR
	+fwoMfqB3lt1jpHaDt3SPwDN5Vu2A+p/8gsA32AFg0JOoAEVONDIkBMJZDH7z1DXJZPP2LKMq/dVT
	hEOGYjYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHuv-00000000FGC-2lul;
	Thu, 31 Dec 2026 15:18:13 +0000
Received: from bg-bbh.cloudflare-smtp.net ([104.30.16.117])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHut-00000000FFp-0YkT
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:18:12 +0000
DKIM2-Signature: i=1; m=1; t=1798730291; d=soheyb.dev; mf=PGIxYXVrczVodjc3
	Z3ozbDJlbjcydmR1aGh4Z253and1bzN0ZHBpc215bTV1NmR0cDR3N3FAY2YtYm91bmNlLnNv
	aGV5Yi5kZXY+; rt=PGxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnPg==; s=cf-bounce:
	rsa-sha256:WZWFhOquT263mmNQMIG/RhaBhrO+SRiiN4A9wSnsdWMOK/IeSUrAew/iC3Ycwxxj
	PggEBcBKoc4Ga8OJ/nkxH96WQJqTH9rGZWZfIUJwnPuX52H159RViHNml1ccMNnFV3gM/ov3
	0RFMhG5Of0Tr7TzJLBuhubKKBrhOei8tibbj0AXPDNs/Zcie0nIry/oe4kesYuMVt1Ryz4dM
	Lap8DXHvMa2g+2XKHLEOMlBYeATd1v79KvETMjR9+yfeeSYy4e2fAw2nHVtoMuOISjFcvRC0
	icZHCJUz/wvfXPydt/S8w5V+uhRUVwBa6FfSnZ74VAJpQRpvGdLYaSNEKJ2/OQ==;
Message-Instance: m=1; h=sha256:2i9q67mDF6IeQW0w8dyNTsS3ZyKziezG9aXRtec+
	3Wg=:fTb28BXnmH4lK3qRLi6UTNRPRj8SZ8jKqex891q7ddI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=soheyb.dev; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730291; x=1799335091; bh=
	0o7+L2ZMGeVB4CKt85wd8nQIuiEYwe8Hbr3clgf6a/c=; b=BPAnb2fi+jxWC1YRsTmE2YgpP/z
	ej5bweZkzYnQ+wvhSGnzqSRFzp0CWcciXC6mcOzswC8Jkmh/3BIBJiNJ5SSGpCzXCIB5CP9QBYx
	LaUguuvasz6ByuSFIo36QZwMciEAI1XDCHp9EiPo7WaLgPHJl+908sOvpnYt1cR3UHkNJZZxhD9
	XOeeSswYxwYgbFT3qO6yiaksPo4+g81VaHyQfg0uiYOLTSTToSyLTJOfTV5CJmobzOabIPiDTMg
	wzwpjiipcXmCD9NIv7fhmbNtfpEphnFYXCEKmaGhCSRxOJsEBX1K1cc06F17T6Kq7lW5aoZ9nq+
	w/UYu8NJKOY+5xQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730291; x=1799335091; bh=
	0o7+L2ZMGeVB4CKt85wd8nQIuiEYwe8Hbr3clgf6a/c=; b=gXYfLiO8WH2r0SzW7b7P0R8Uxof
	PvCmjPwQ7WEVo7wxvuQTC2U7dqar9g6qkKtuHvXqNoNgYQaOVMT1bsZ67rfFxdJXMRxJsWKqr0/
	/1I4ZPxD+QHMXG9eXJiEhaq2XiWeAM+qeFmeTay9KXpsEaOXm+pBiXvTQ0VJyZ5mZpYXsnaIpGa
	ALhsePZxXc2r+Wdx86CU8EIChycqeqL/x3a5R18hbx2DwMGj8aTbWykeW0q4if8avbhHCyjldUN
	9K/HFnO4H4J0cgLV3EOUH8887bQEIOV794yZE0ezxb0CSjw8M6S5iMY/h1EkOmY9+BrhwW2LV6g
	kUCYfMxcCmVZeSQ==;
Feedback-ID: soheyb.dev:5:5:Cloudflare
From: "Soheyb Boulaa" <commits@soheyb.dev>
Message-ID: <RKe9qX7eGd665XFKRlmgEVB1NgaGgXZaQ1gD@soheyb.dev>
Date: Thu, 31 Dec 2026 15:18:07 +0000
Subject: Re: [PATCH v4 2/3] phy: exynos5-usbdrd: return the Exynos2200
 high-speed phy init error
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <sashiko-outbox-294033@kernel.org>
References: <20261231-phy-exynos2200-init-v4-0-c70b649173f1@soheyb.dev>
 <20261231-phy-exynos2200-init-v4-2-c70b649173f1@soheyb.dev>
 <sashiko-outbox-294033@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_071811_387022_EE461A8E 
X-CRM114-Status: UNSURE (   3.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does this error path leave the link controller out of reset when
> inst->phy_cfg->phy_init() fails?

Yes, those bits stay set after a failed init, and the next init sets them
again. The gs101 path unwinds the same way since commit 2ef1e78ef722
("phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures"): it isolates
the phy and disables the supplies, and leaves its register writes.

Vinod, Mani: I would leave this series as it is. Would you like the
cleanup as a separate patch?

-- 
Soheyb Boulaa
https://soheyb.dev

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
