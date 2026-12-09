Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8727F606A334
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rs7LwflS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzSuWgZe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DLuRbLxQY89fqpC3Us0R/KDjMBJ6hU+EH2+8MsmWBUo=; b=Rs7LwflS+XZeT+gDHU0xzraIM3
	P6wwVVCybQhKIbFBekL/Gj3EDJ/KT7havljQCJxxm6kPLrvA1EoySe6g56qrwBN6r+BocsZh5r3dL
	PNWDjfHLpSLOJlHaP9NFDc0u9HtrmA0TmGQPevWdXieXzf+pUarVzYVBnhKh7wOMLN5muotIaKazK
	nkIjhk7aRrPwG/zSQncD+bhgC5A7Yh20szYzOKjRmZ7Eijj7Eih0SL/v/1c2P0h6ewO6jgSMZeWOJ
	52dFOGPazNaIlbmeBsPbC2wx2RRD1ic/0U0t7R88R+pc2r1tf8lTJB95e3x6o4FfRmuI0Tesf7KrJ
	yvvCe7Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEQ4-0000000BTXD-0fCL;
	Wed, 09 Dec 2026 09:57:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEPs-0000000BTVy-40y6
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:57:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5332C43C5B;
	Wed,  9 Dec 2026 09:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066001F00936;
	Wed,  9 Dec 2026 09:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810212;
	bh=hMWUYLClTtLhTjb5GgF8xkfR93MQ2MaOBAH91P5CQT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzSuWgZe5fotcK6Mw+kWHPg9sl82LDDjRiE8cr9LqW1Thp6vrLlSYEDjzr8PWSuuJ
	 VLuBVK5raTJQSgAXibsggfGd4Kkcp1nmNG4NTbt8IaS/JcPgwflCh+JDR6n94v7tJM
	 myoyAaAK/X05XqPqz43ZvxhBV/fDRAeIjqDuIZQwSPyi5yK6bRPqO7CkH0LWb2pZ/I
	 Yf0ULUhziEkOU7GcFt4U6+Ea4JXQogMSPMmANZj0p10GtGj/lj3x6NdsgUgn9TgBcR
	 aL6EHm+NtDbwiPgp6lbFzpjc0alzOZGJxvWpMTXqW/HC3Z8MyuAH5/Q2EpVTVOE4wx
	 X3ywjjnTxKU0Q==
Message-ID: <sashiko-outbox-258449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/11] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-4-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-4-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:56:51 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxdWFsY29tbTogcW1w
LWNvbWJvOiBGaXhlcyB0cmFpbGVyIGNpdGVzIHdyb25nIGNvbW1pdCBmb3IKICBHbHltdXIgRFAK
LS0KCmNvbW1pdCBhZmMyMzZkNGJkMGY4N2YyYjc0M2Q0NTk1Y2I2YWQ4ODdiYWE4YTk4CkF1dGhv
cjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJAb3NzLnF1YWxjb21tLmNvbT4KCj4gcGh5OiBx
dWFsY29tbTogcW1wLWNvbWJvOiBJZ25vcmUgVHlwZS1DIG9yaWVudGF0aW9uIGZvciBHbHltdXIg
RFAgbW9kZQo+Cj4gR2x5bXVyIHBsYXRmb3JtcyB1c2UgYSBmaXhlZCBEUCBsYW5lIG1hcHBpbmcg
YW5kIGRvIG5vdCBzdXBwb3J0IERQIFBIWQo+IG1vZGUgcmV2ZXJzYWwgYmFzZWQgb24gVHlwZS1D
IG9yaWVudGF0aW9uLiBBZGQgYSBjb25maWd1cmF0aW9uIGZsYWcgdG8KPiBpZ25vcmUgcmV2ZXJz
ZSBvcmllbnRhdGlvbiBkdXJpbmcgRFAgbW9kZSBzZXR1cCBhbmQgZW5hYmxlIGl0IGZvciBHbHlt
dXIsCj4gZW5zdXJpbmcgdGhhdCBRU0VSREVTX0RQX1BIWV9NT0RFIGlzIGFsd2F5cyBwcm9ncmFt
bWVkIHdpdGggdGhlCj4gZml4IG1vZGUgdmFsdWUgKDB4NWMpLgo+Cj4gRml4ZXM6IDgxNTg5MWVl
ZTY2ODcgKCJwaHk6IHFjb20tcW1wLWNvbWJvOiBJbnRyb2R1Y2Ugb3JpZW50YXRpb24gdmFyaWFi
bGUiKQo+IFNpZ25lZC1vZmYtYnk6IFJpdGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFs
Y29tbS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTWFoYWRldmFuIFAgPG1haGFkZXZhbi5wQG9zcy5x
dWFsY29tbS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEtvbnJhZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9A
b3NzLnF1YWxjb21tLmNvbT4KPiBUZXN0ZWQtYnk6IEplZmYgUm9hY2ggPGplZmYucm9hY2gwQGdt
YWlsLmNvbT4gIyBIUCBPbW5pQm9vayBYIDE2IChNYWh1YSkKPiBUZXN0ZWQtYnk6IEx1a2UgTWFj
a2VuIDxsdWtlQHBob3JleC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogTmFiaWdlIEFhbGEgPG5hYmln
ZS5hYWxhQG9zcy5xdWFsY29tbS5jb20+CgpbU2V2ZXJpdHk6IExvd10KRG9lcyB0aGUgRml4ZXM6
IHRhZyBjaXRlIHRoZSB3cm9uZyBjb21taXQ/CgpDb21taXQgODE1ODkxZWVlNjY4ICgicGh5OiBx
Y29tLXFtcC1jb21ibzogSW50cm9kdWNlIG9yaWVudGF0aW9uIHZhcmlhYmxlIikKcHJlZGF0ZXMg
R2x5bXVyIHN1cHBvcnQsIGFuZCB0aGUgcGxhdGZvcm1zIHByZXNlbnQgaW4gaXQga2VlcApkcF9t
b2RlX2lnbm9yZV9yZXZlcnNlIGFzIGZhbHNlLiAgQ2l0aW5nIGl0ICh3aXRoIGEgMTMtY2hhcmFj
dGVyIGhhc2gpIGNhdXNlcwpzdGFibGUgYmFja3BvcnQgdG9vbGluZyB0byB0YXJnZXQgb2xkZXIg
YnJhbmNoZXMgd2hlcmUgZ2x5bXVyX3VzYjNkcHBoeV9jZmcKZG9lcyBub3QgZXhpc3QuICBHbHlt
dXIgRGlzcGxheVBvcnQgY29uZmlndXJhdGlvbiB3YXMgaW50cm9kdWNlZCBpbjoKCiAgRml4ZXM6
IGQxMDczNmRiOThkMiAoInBoeTogcXVhbGNvbW06IHFtcC1jb21ibzogQWRkIERQIG9mZnNldHMg
YW5kIHNldHRpbmdzIGZvciBHbHltdXIgcGxhdGZvcm1zIikKCi0tIApTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDktZ2x5bXVyLXBoeS12
My12Ny0wLWY0ZmJkZTg3NTVhMEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9NAoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
