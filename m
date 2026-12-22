Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9C2606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+ywlZxH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nn0djFdD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l2ViBEbR3htZi7xQkJT6zN8Hjxs1kgcs+riJuUok7vs=; b=3+ywlZxHqM3Zq/ztivIxPGM2qg
	HppDBZXf/5SQ25xhSIailWXShyTISKM6XhcC71564d5UMi8Vpd9OOQoZt4nVrszyJvGQ7tMqJtVp9
	jLTt6x2SKQf9cBow/8J0Yi3Ipj4ED1ufYVPUhlKgnQz1My1GegF/RTxK+BS2bFu7V4uVkVuSFBe5K
	p5tDCLLDgmTCriXBI42p9II7iyhWbXbgCFODhzj1GeGYIR0RaaC9hQE2XVRtayDRe0178FSrB3RlX
	Y1Ey0FXGfa+5JZiu17qaYqgKINutGKOt6hBPM8J5ozDYbjvHX+yOKsAijPte8QhJRcI0Kfh8kWD/f
	LMAvYA0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvhU-0000000AAVq-1HMB;
	Tue, 22 Dec 2026 08:58:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvhS-0000000AAVk-2dFk
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:58:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 032C443916;
	Tue, 22 Dec 2026 08:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2EE1F000D9;
	Tue, 22 Dec 2026 08:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929905;
	bh=Jsrc2REeM4nnGiZ9qClIBcYOZ4vuvrnfHuEpXzR9SYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nn0djFdDh7LJGCwy8fC5OV6fgaKsEAGyWzK29zkpzoWj+kFDaGHP5Vc9oG/PpFeDu
	 aG9lyLMVlrCypEDGx2xStEuX6wTmczN5Iz1urYS91hOHf/l43avFJikMRGJLcd1bMU
	 t90HRETyueeodH8w/cqGJmhO6eaZDuEPyPzDj2lWxhM1gfbWeRONKdmvhr4dlZAOWh
	 Z1BetfTe4x/PGm/kTvnuuzTbSGFgCwtwm6ZqrwGQpli9dqAZ4F97jKPR0Z/s/od8Fc
	 k90Lt/nJOCSqftsZUatvO7OB5Dv5Ymk7YpSmVIwOMwuOcVRrG+sD3P/AL0+GxDYJT8
	 LowprJhivv3nA==
Message-ID: <sashiko-outbox-284033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: nord: Add vdda-qref supply to
 PCIe PHY
To: "Hariharan Sreedhar" <hariharan.sreedhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
 <20261222-nord-pcie-vdda-qref-v1-3-3c60d7d560c5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:58:25 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGFybTY0OiBkdHM6IHFjb206
IG5vcmQ6IGNvbW1pdCBtZXNzYWdlIG1pc3N0YXRlcyB2ZGRhLXFyZWYKICBzaGFyZWQgc3VwcGxp
ZXMKLSBbTG93XSBhcm02NDogZHRzOiBxY29tOiBub3JkOiBtaXNzaW5nIEZpeGVzIHRyYWlsZXJz
IGZvciBwY2llX3BoeQogIHN1cHBseSBmaXgKLS0KCmNvbW1pdCBmOGEwNDE2ZmVhZWU4NDE1M2Ex
NjdiYTQ5MWFkN2QwY2NmNmEzM2Y5CkF1dGhvcjogSGFyaWhhcmFuIFNyZWVkaGFyIDxoYXJpaGFy
YW4uc3JlZWRoYXJAb3NzLnF1YWxjb21tLmNvbT4KCj4gYXJtNjQ6IGR0czogcWNvbTogbm9yZDog
QWRkIHZkZGEtcXJlZiBzdXBwbHkgdG8gUENJZSBQSFkKPgo+IFRoZSBQQ0llIFBIWSBvbiB0aGUg
Tm9yZCBSUkQgYW5kIFJpZGUgZW1iZWRkZWQgYm9hcmRzIGRvZXMgbm90IGRlc2NyaWJlCj4gdGhl
IHN1cHBseSBvZiB0aGUgUVJFRiBibG9jayB0aGF0IGdlbmVyYXRlcyB0aGUgUENJZSByZWZlcmVu
Y2UgY2xvY2ssIHNvCj4gdGhlIGRyaXZlciBjYW5ub3Qgdm90ZSBmb3IgaXQuCj4KPiBBZGQgdGhl
IHZkZGEtcXJlZiBzdXBwbHkgdG8gdGhlIFBIWSBub2RlLCBmZWQgZnJvbSB2cmVnX2wyZV8wcDkg
bGlrZSB0aGUKPiBQSFkgYW5kIFBMTCBzdXBwbGllcy4KCltTZXZlcml0eTogTG93XQpJcyB0aGlz
IGRlc2NyaXB0aW9uIGFjY3VyYXRlPyAgSW4gYm90aCBub3JkLXJpZGUtZW1iZWRkZWQuZHRzIGFu
ZApub3JkLXJyZC5kdHMsIHRoZSB2ZGRhLXBoeS0qIHN1cHBsaWVzIHVzZSAxLjIgViByYWlscyAo
dnJlZ19sNmFfMXAyIGFuZAp2cmVnX2w0YV8xcDIpIGFuZCB2ZGRhLXBsbC1hLXN1cHBseSB1c2Vz
IHZyZWdfbDFlXzBwOS4KCk9ubHkgdmRkYS1wbGwtYi9jL2Qtc3VwcGx5IHNoYXJlIHZyZWdfbDJl
XzBwOSwgd2hpY2ggaXMgYWxzbyB3aHkgcG9ydCBBCmFsb25lIGRvZXMgbm90IGtlZXAgdGhlIFFS
RUYgcmFpbCBwb3dlcmVkLgoKPiBTaWduZWQtb2ZmLWJ5OiBIYXJpaGFyYW4gU3JlZWRoYXIgPGhh
cmloYXJhbi5zcmVlZGhhckBvc3MucXVhbGNvbW0uY29tPgoKW1NldmVyaXR5OiBMb3ddClRoaXMg
Zml4ZXMgYSBtaXNzaW5nIHBvd2VyIHN1cHBseSB0aGF0IGNhbiBsZWF2ZSB0aGUgUVJFRiBibG9j
ayB1bnBvd2VyZWQKd2hlbiBvbmx5IFBDSWUwIGlzIGFjdGl2ZS4gIFNob3VsZCB0aGlzIGluY2x1
ZGUgRml4ZXMgdGFncyBmb3IgdGhlIGNvbW1pdHMKdGhhdCBlbmFibGVkIHBjaWVfcGh5IG9uIHRo
ZXNlIGJvYXJkcz8KCiAgRml4ZXM6IDUwODhjMWM3ZGJmYSAoImFybTY0OiBkdHM6IHFjb206IG5v
cmQtcnJkOiBFbmFibGUgUENJZSBjb250cm9sbGVycyBhbmQgUEhZIikKICBGaXhlczogNzUyYjhj
NTdkOTM4ICgiYXJtNjQ6IGR0czogcWNvbTogbm9yZC1yaWRlLWVtYmVkZGVkOiBFbmFibGUgUENJ
ZSBjb250cm9sbGVycyBhbmQgUEhZIikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItbm9yZC1wY2llLXZkZGEtcXJlZi12MS0w
LTNjNjBkN2Q1NjBjNUBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
