Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3251606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 09:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jl64x13e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT6QTn8V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tPXTPem68LNinVBeWd7Hd4YThmN0YGXLJ4lk05hJnyA=; b=jl64x13eeNOndc2OvHUGJaZm2Y
	bPc1Fg9EVVbb8Lgkmy4a1mLznMD0wVv67GW4s8ZR2MkuWRfKDBWjaBDzFyQtbvVGoS0tbGCg43+Cf
	Ph3d9NavIg+bUyN547ZJd8EOvyv++Hdlt2Y5ZaUV2HD2rrFjp0qXH9FG1Wdwa1Ysi5+lQuRStgbI1
	5puWfBkCAebbOc1kKaORfB80FusuktBXAohiO0d2DvhzLwTSsRTmyTTwHZ+Jmequ4ETitn8+62Hve
	LenjnEFKsI/8oB1P0aXJWzUl6ghI1ZGz4bce3jZvdDRcSaZIjbsF3adUK743KpHdTjgNXvGlGsEgy
	xMV+VQtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxR2-00000003u8k-1kLx;
	Mon, 30 Nov 2026 09:12:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxR1-00000003u8e-0PUM
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 09:12:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 893A443432;
	Mon, 30 Nov 2026 09:12:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9B91F00898;
	Mon, 30 Nov 2026 09:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029949;
	bh=kS6+5UiTR+SFOSC/NhfRasRayNqKFtt2AU6uztWek5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CT6QTn8V8EzxanuAaBFKFTI89wwVelDRILzBmDfJ7XtbWrRtA/8+C3tLHk0PE+9xE
	 VYOs3vfLzvTzBngznT8baZmNm6SZUPhH4LWg22i7t7W6i9dFGxlL1At+NxOr5HtS7D
	 3x7mPtHFrbJ5umLQlt6uIETawl+1nRSvIJkDQvTi/Ua+wxVJFJaCfizkY20PLiR4PW
	 THW2Q86+aUKnffOLagzujfn+lPePwnmLOERWqtgsozNCR+eLJkZqNUU5ABATGuHw32
	 XkNsTOoDepJDo28ny4o6nq0bVMXxW58igOkOhNHIP+PaeaqZeHDYBHRJoN7g5TEgVE
	 Sqo/qKfYQoY2Q==
Message-ID: <sashiko-outbox-240751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: phy: add binding for T-Head TH1520
 USB PHY
To: "Icenowy Zheng" <zhengxingda@iscas.ac.cn>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261130-b4-th1520-usb-phy-v5-1-230a05b7e5bf@iscas.ac.cn>
References: <20261130-b4-th1520-usb-phy-v5-0-230a05b7e5bf@iscas.ac.cn>
 <20261130-b4-th1520-usb-phy-v5-1-230a05b7e5bf@iscas.ac.cn>
Date: Mon, 30 Nov 2026 09:12:28 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
cmVkdW5kYW50IHdvcmQgYmluZGluZyBpbiBjb21taXQgc3ViamVjdAotLQoKY29tbWl0IDYwNTQx
YWVmYzkxYzUwYTZlMmExZDliN2JhMGRmNGFjOTVkMzEwNTQKQXV0aG9yOiBJY2Vub3d5IFpoZW5n
IDx6aGVuZ3hpbmdkYUBpc2Nhcy5hYy5jbj4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBiaW5kaW5n
IGZvciBULUhlYWQgVEgxNTIwIFVTQiBQSFkKClRoaXMgY29tbWl0IGFkZHMgdGhlIERldmljZSBU
cmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgU3lub3BzeXMgVVNCIDMuMApGZW10b1BIWSBhbmQg
Z2x1ZSBsb2dpYyBmb3VuZCBvbiB0aGUgVC1IZWFkIFRIMTUyMCBTb0MuCgo+IGR0LWJpbmRpbmdz
OiBwaHk6IGFkZCBiaW5kaW5nIGZvciBULUhlYWQgVEgxNTIwIFVTQiBQSFkKCltTZXZlcml0eTog
TG93XQpUaGlzIGlzbid0IGEgYnVnLCBidXQgdGhlIGR0LWJpbmRpbmdzOiBwcmVmaXggYWxyZWFk
eSBpbmRpY2F0ZXMgdGhhdCB0aGUKcGF0Y2ggYWRkcyBhIGJpbmRpbmcsIHNvIHJlcGVhdGluZyAi
YmluZGluZyBmb3IiIGluIHRoZSBzdWJqZWN0IGlzCnJlZHVuZGFudC4gIEZvbGxvd2luZyBEVCBi
aW5kaW5nIGNvbnZlbnRpb25zLCB0aGUgc3ViamVjdCBjYW4gYmU6CgogIGR0LWJpbmRpbmdzOiBw
aHk6IGFkZCBULUhlYWQgVEgxNTIwIFVTQiBQSFkKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjExMzAtYjQtdGgxNTIwLXVzYi1waHkt
djUtMC0yMzBhMDViN2U1YmZAaXNjYXMuYWMuY24/cGFydD0xCgotLSAKbGludXgtcGh5IG1haWxp
bmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
