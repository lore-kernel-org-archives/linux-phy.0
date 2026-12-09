Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1055606A330
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FmxcZkkP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MismKO/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dGPN60D8gt5CPS/rkawlwF/gQvOIpzv4w5DznmKdJ8Y=; b=FmxcZkkPek7Yxl3JZhj0QZkarh
	jCNk+YutVIu0Ju7UlL8Cnulf8+SMfBJfzfiyh2UFMcD/dKmb9VlHGsfDkm9HI0yNp83ZSyWMfagwu
	phJBekUaq1+ESjoKxmS4+7f4e7v/ADn1Cf39WkV+TsgN7SZsTrbIuE2iEFUJAh/YrhDM8GdO0n7ck
	b7Zgaa8JnjddPE6UuCftVFtqtxcKHHRIuCwodT1X8A4lDIMjYS0C1KTMZrJaFodIAFo5A45I8dXkq
	PJDnBsQog/vXX1cRijH6eXQjGQdMvMGykpchrJBjVy3QDdWXtVitEGwIPJHsN4NxqPQfvgAaLREdK
	d0RT6NuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzJ-0000000BsgG-1qUm;
	Wed, 09 Dec 2026 11:37:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzI-0000000Bsg5-2PhY
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:37:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1FCD60DF3;
	Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422581F00A10;
	Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816251;
	bh=0/NLnk33dqf7Vimjozhnjwf/1FyK4BMlGIlY/u/mSCk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MismKO/Cq0HFkqil9p9+QhT4TshKw+SzFz00yPzmDULX5PcJ2AxSdGM9sEJOHsd7Q
	 GjRfrd/vJFBEHBYgMZ27KVkSeo9iUNroZ7/duOjvThlEUPr9NLPH0ewPHDas3UPm+U
	 co2oKh4CkNqAWMtP9Qt/CVggD5Ap2duSD2NQ3XqSGb91EzE09Ij273VfUsk3u8Ae7H
	 EBZ7n126lCNZz2P3qEdrItkFhXfpVJO79Cut3j0drMFHSnZOa9wdaaf9fdyOU3D7Jf
	 ctJW4mKKzbO79c/FZ6hRLLIBkasbY1naxB71HUifJCXK6nOoExjKiIAOO6b2ZXfgS5
	 fQnefAvh8xTZA==
Message-ID: <sashiko-outbox-258601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: lemans: Add qref and refgen
 supply for PCIe PHYs
To: "Qiang Yu" <qiang.yu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:37:30 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogcWNvbTog
d3JvbmcgRml4ZXMgdHJhaWxlciBmb3IKICBsZW1hbnMtcmlkZS1jb21tb24uZHRzaQotLQoKY29t
bWl0IGUwMDUxNGUxYmQ1YTlkZjBjNjMwMGZiMmQxMzRiYmU4ZWY2YzQzYTAKQXV0aG9yOiBaaXl1
ZSBaaGFuZyA8eml5dWUuemhhbmdAb3NzLnF1YWxjb21tLmNvbT4KCj4gYXJtNjQ6IGR0czogcWNv
bTogbGVtYW5zOiBBZGQgcXJlZiBhbmQgcmVmZ2VuIHN1cHBseSBmb3IgUENJZSBQSFlzCj4KPiBU
aGUgUU1QIFBDSWUgUEhZcyBvbiBMZW1hbnMgcmVxdWlyZSBkZWRpY2F0ZWQgcXJlZiBhbmQgcmVm
Z2VuIHZvbHRhZ2UKPiBzdXBwbGllcyBmb3Igc3RhYmxlIG9wZXJhdGlvbi4gV2l0aG91dCB0aGVz
ZSBzdXBwbGllcywgdGhlIHN5c3RlbSBtYXkKPiBvY2Nhc2lvbmFsbHkgY3Jhc2guCj4KPiBBZGQg
dmRkYS1xcmVmLXN1cHBseSBhbmQgdmRkYS1yZWZnZW4qLXN1cHBseSBpbiB0aGUgYm9hcmQgZmls
ZXMKPiAoTGVtYW5zLUVWSywgTGVtYW5zLVJJREUgYW5kIFZpY2hhcmFrIEF4b24gUHJvKS4KPgo+
IEZpeGVzOiBhOTc1ZGVmMzc2YzIgKCJhcm02NDogZHRzOiBxY29tOiBsZW1hbnM6IEFkZCBWaWNo
YXJhayBBeG9uIFBybyIpCj4gRml4ZXM6IDk0ZDdkMzdmNmFjMyAoImFybTY0OiBkdHM6IHFjb206
IGxlbWFucy1ldms6IEVuYWJsZSBQQ0llIHN1cHBvcnQiKQo+IEZpeGVzOiA3NjMyNmRhODk1Yjgg
KCJhcm02NDogZHRzOiBxY29tOiBsZW1hbnM6IFJlZmFjdG9yIHJpZGUvcmlkZS1yMyBib2FyZHMg
YmFzZWQgb24gZGF1Z2h0ZXIgY2FyZHMiKQo+IFNpZ25lZC1vZmYtYnk6IFppeXVlIFpoYW5nIDx6
aXl1ZS56aGFuZ0Bvc3MucXVhbGNvbW0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IFFpYW5nIFl1IDxx
aWFuZy55dUBvc3MucXVhbGNvbW0uY29tPgoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGUgdGhp
cmQgRml4ZXMgdGFnIHBvaW50IHRvIGJmM2VlM2RiMjNlZCAoImFybTY0OiBkdHM6IHFjb206CnNh
ODc3NXAtcmlkZTogZW5hYmxlIHBjaWUgbm9kZXMiKSBpbnN0ZWFkIG9mIDc2MzI2ZGE4OTViOCAo
ImFybTY0OiBkdHM6CnFjb206IGxlbWFuczogUmVmYWN0b3IgcmlkZS9yaWRlLXIzIGJvYXJkcyBi
YXNlZCBvbiBkYXVnaHRlciBjYXJkcyIpPwoKVGhlIGNpdGVkIGNvbW1pdCBvbmx5IHJlbmFtZWQg
c2E4Nzc1cC1yaWRlLmR0c2kgdG8gbGVtYW5zLXJpZGUtY29tbW9uLmR0c2kKd2l0aG91dCB0b3Vj
aGluZyBwY2llMF9waHkgb3IgcGNpZTFfcGh5LCB3aGlsZSB0aGUgZWFybGllciBjb21taXQgZW5h
YmxlZAp0aGVtIHdpdGhvdXQgdGhlc2Ugc3VwcGxpZXMuICBDaXRpbmcgdGhlIHJlbmFtZSBwcmV2
ZW50cyBzdGFibGUgYmFja3BvcnQKdG9vbGluZyBmcm9tIG1hdGNoaW5nIHRoaXMgZml4IHRvIG9s
ZGVyIGtlcm5lbHMgc3VjaCBhcyA2LjYueSBhbmQgNi4xMi55LgoKICBGaXhlczogYmYzZWUzZGIy
M2VkICgiYXJtNjQ6IGR0czogcWNvbTogc2E4Nzc1cC1yaWRlOiBlbmFibGUgcGNpZSBub2RlcyIp
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjA5LTgzMDBfODc3NV9yZWZnZW5fMTIwOC12My0wLTVlYzM2ZWNlNmRjNkBvc3MucXVh
bGNvbW0uY29tP3BhcnQ9NQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
