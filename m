Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A01606A325
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZICVO5SR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwIdgmig
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9kptSA2RZM65jq2j/3ccwpcD/GhyuIm8WUgPZ1/ifl0=; b=ZICVO5SRzewX5Ex1VCSLG8PtIM
	rdU/1E4G4DVlPM+CY0J//fsnxH22zvJWyoPT0AIHVgMJ7q+EXZk5XkuUoLMLQS0yUC0bvsoAqVnDl
	TbGLWLzJQIDHFt3fMjaC5YyN6V72XtzOJYpyFfQfCqOdS8zdFdvGieKhJTZO27mcBEYXC5pCXiuBn
	12RPzrlYspFsQ5IBuQEG3peszo+it7Y8yeSwuOelhW/9xDk3RgxMQoyNJYkjUqk/7vZM2GD8ciQhe
	TyuMrXoFo+psWn0JJUMZXYDBaHyby9YllCSheyb05ZD8f0BUq9P88Q3gMVxLam7WAz343vsU/CSSj
	d9Q8VXww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfEi-0000000FXm4-3RIF;
	Thu, 10 Dec 2026 14:35:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfEb-0000000FXkc-3Kh0
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:35:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2714E62B43;
	Thu, 10 Dec 2026 14:35:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9811F0092B;
	Thu, 10 Dec 2026 14:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913299;
	bh=xztBiodnw1dg+04g9m9md8+YQO8gxKHBk47cuaT2ri0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nwIdgmiguZrhT3N1HGBJ6AeVwvxY+Bdx51iFp14G0c3uiCOLrG0BlhtLiyEnMvuVM
	 /dcR+JdAqm/8nMJgHCWjkir07jJR+U9bee6y27oNYRr1LvqrLhpzgumiU/6h582Gg+
	 OLHBGguDwJeIBw8dhn+8z2t0aphZnrPdwoXTeZcysBSX9c5BbLd3FseZHxhmSSwrrm
	 5ZWPijkT+r0NEmvEUOBJdFgcOxXVYp7SbBkEJJvjh/QO+ePk1s2BjAFGue48ChZB5f
	 gHLBdCNmGlmZyG+K5lgu3feP/i5CvBv4V5SEDesLY4wNCtdC1GnJ0Mu0b7UEfxqk7a
	 Fqy7KhHR33VQA==
Message-ID: <sashiko-outbox-261308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
To: "Stanislav Aleksandrov" <lightofmysoul@gmail.com>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Radu
 Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin Murphy" <robin.murphy@arm.com>,
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <wesley.cheng@oss.qualcomm.com>, "Vinod Koul" <vkoul@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam" <mani@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, "Konrad
 Dybcio" <konrad.dybcio@oss.qualcomm.com>, olteanv@gmail.com
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:34:58 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogcWNvbTog
aW52YWxpZCBjaGFzc2lzLXR5cGUgdmFsdWUgaGVhZHNldCBmb3IKICBkdC1zY2hlbWEgMjAyNC40
Ci0tCgpjb21taXQgMGNkZGVhNWI2OTllZmYzYTY2MjMxZTBjMTA2YTk2YWRlYmFjMWJjYwpBdXRo
b3I6IFN0YW5pc2xhdiBBbGVrc2FuZHJvdiA8bGlnaHRvZm15c291bEBnbWFpbC5jb20+Cgphcm02
NDogZHRzOiBxY29tOiBBZGQgU2Ftc3VuZyBHYWxheHkgWFIKClRoaXMgY29tbWl0IGFkZHMgZGV2
aWNlIHRyZWUgZmlsZXMgZm9yIHRoZSBTYW1zdW5nIEdhbGF4eSBYUiBoZWFkc2V0CihRdWFsY29t
bSBIYWxsaWRheSAvIFNYUjIyNTBQKSwgY292ZXJpbmcgcmV2MjIgYW5kIHJldjI1IGJvYXJkcyB3
aXRoClBNSUMgcmVndWxhdG9ycywga2V5cywgVVNCLCBhbmQgVUZTIHN1cHBvcnQuCgo+IGRpZmYg
LS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vaGFsbGlkYXktc2Ftc3VuZy14cnZzdDIu
ZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9oYWxsaWRheS1zYW1zdW5nLXhydnN0Mi5k
dHNpCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi5jYzIyNWM3
ODAxNmRmCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9o
YWxsaWRheS1zYW1zdW5nLXhydnN0Mi5kdHNpCj4gQEAgLTAsMCArMSwyMTQgQEAKClsgLi4uIF0K
Cj4gKy8gewo+ICsJY2hhc3Npcy10eXBlID0gImhlYWRzZXQiOwoKW1NldmVyaXR5OiBMb3ddCkRv
ZXMgY2hhc3Npcy10eXBlID0gImhlYWRzZXQiIGZhaWwgbWFrZSBkdGJzX2NoZWNrIHdpdGggdGhl
IG1pbmltdW0Kc3VwcG9ydGVkIGR0LXNjaGVtYSB2ZXJzaW9uPwoKRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL01ha2VmaWxlIHNldHMgRFRfU0NIRU1BX01JTl9WRVJTSU9OCnRvIDIw
MjQuNCwgd2hvc2Ugcm9vdC1ub2RlLnlhbWwgc2NoZW1hIGRvZXMgbm90IGluY2x1ZGUgImhlYWRz
ZXQiIGluCnRoZSBhbGxvd2VkIGNoYXNzaXMtdHlwZSBlbnVtLiAgT21pdHRpbmcgY2hhc3Npcy10
eXBlIHVudGlsIGR0LXNjaGVtYQpzdXBwb3J0cyBpdCB3b3VsZCBhdm9pZCBzY2hlbWEgdmFsaWRh
dGlvbiBmYWlsdXJlcyBvbiB0aGVzZSBEVEJzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0
dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC1oYWxsaWRheS1kdHMtdjUtMC00
M2NkZDViNjk1ZGRAZ21haWwuY29tP3BhcnQ9MTAKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
