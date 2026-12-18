Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443FF606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 22:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=townzDnA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtZZzXSh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fNIXgc8zJf2VdxvhSIQ7zp82ecCY5R2FTh1tH6eYXaQ=; b=townzDnASBvuIO1tgVfChjkT2v
	3sa088S521xZ7NyDzVf5Bhz7wJC0Kzkr2V0kC9RW96uuHGbTbzZvvJgW4EUtGzTOASfb7fEi2QL0e
	Ww7ui2fVm+K9bWz6pcsVn5cYvy1WENR2v8atosDRA/wWQmt5z3sPYuELpqCMQgErlWyNWGezsGGHa
	4vxzS2v5XCMyOOtvda4bhXxL60qPq0XABUq7++p5lpAwZuYtGU2A9ihY1UlW7FqbD3B9akf29TTDI
	kkTW2L8rredV0J8p9x1rXGgZYwkxBYdjSHPZjSb3h6P6C+PHOnFkbcihygNO6tmoiFsTWHk5cDRZM
	rJtyrLCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeg9K-00000003iJn-0dE7;
	Fri, 18 Dec 2026 22:10:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeg9I-00000003iJN-1B0E
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 22:10:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51F5A61171;
	Fri, 18 Dec 2026 22:09:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CFC1F000D9;
	Fri, 18 Dec 2026 22:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631799;
	bh=DeCJTOcUs3Gq5XVaV6xLL0jHlJkH1csPvgLVkNms/ek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BtZZzXShEv1iE39EgPXKrr53UlJZdxqnsxDQkVnNT4sstv3aoYeDt2pxiKqMRjzfr
	 +LAnaMlRRycAL48bh7lJ9PxRXLceh8Dugp7fKhN12L7XJe1NlRS6chJgW4KwKXLVBG
	 HYMEQyYOxMPlU7m0096URONIjrF0XjePABoHbu9MGK00g6ldI6raNgmehl/At/HUl1
	 nl3CelgLRmwyOCFAkJE5MbkWR3BOz8uIRwEKr3U32y6ZTFSXk79GR0kEmYSNWUFpYU
	 To0lCNz5AjmPpwjIN3XJ0LKu/Mtrzb2p1uNHzNxH5rdtFXEuvbFNkQmzPzAVxUyBM2
	 sxec9EnFGnRPA==
Message-ID: <sashiko-outbox-278722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261218220333.547237-4-marek.vasut+renesas@mailbox.org>
References: <20261218220333.547237-1-marek.vasut+renesas@mailbox.org>
 <20261218220333.547237-4-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 22:09:58 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiByZW5lc2FzOiByY2Fy
LWdlbjUtbXBwaHkgZG9jIGtlZXBzIDB4IHByZWZpeCBiZWZvcmUgeHhkIC1yCiAgLXAKLS0KCmNv
bW1pdCA4MTZmMDg2NjUxYmZjZjRhOTkxN2FhNjAwYjMwZmQ5MTcxN2Y1MDY3CkF1dGhvcjogTWFy
ZWsgVmFzdXQgPG1hcmVrLnZhc3V0K3JlbmVzYXNAbWFpbGJveC5vcmc+CgpwaHk6IHJlbmVzYXM6
IHJjYXItZ2VuNS1tcHBoeTogRG9jdW1lbnQgaG93IHRvIG9idGFpbiBmaXJtd2FyZQoKVGhpcyBj
b21taXQgYWRkcyBkb2N1bWVudGF0aW9uIGV4cGxhaW5pbmcgaG93IHRvIGV4dHJhY3QgYW5kIGNv
bnZlcnQgdGhlClJlbmVzYXMgUi1DYXIgWDVIIE11bHRpLVByb3RvY29sIFBIWSBmaXJtd2FyZSBm
cm9tIHRoZSBkYXRhc2hlZXQKc3ByZWFkc2hlZXQgaW50byB0aGUgYmluYXJ5IGZpbGUgZXhwZWN0
ZWQgYnkgdGhlIGRyaXZlci4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZHJpdmVyLWFw
aS9waHkvcmVuZXNhcy1yY2FyLWdlbjUtbXBwaHktZmlybXdhcmUucnN0IGIvRG9jdW1lbnRhdGlv
bi9kcml2ZXItYXBpL3BoeS9yZW5lc2FzLXJjYXItZ2VuNS1tcHBoeS1maXJtd2FyZS5yc3QKPiBu
ZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLmNlMmZiYTAzZGUwZGEK
PiAtLS0gL2Rldi9udWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBpL3BoeS9yZW5l
c2FzLXJjYXItZ2VuNS1tcHBoeS1maXJtd2FyZS5yc3QKPiBAQCAtMCwwICsxLDMzIEBACgpbIC4u
LiBdCgo+ICsuLiBjb2RlLWJsb2NrOjogc2gKPiArCj4gKwkkIGxpYnJlb2ZmaWNlIC0taGVhZGxl
c3MgLS1jb252ZXJ0LXRvIGNzdiBNUFBIWV9md19vZmZzZXRhZGRyX2RhdGFfdmVyNHAwMWFfcGF0
Y2gwYS54bHN4Cj4gKwkkIHRhaWwgLW4gKzMgTVBQSFlfZndfb2Zmc2V0YWRkcl9kYXRhX3ZlcjRw
MDFhX3BhdGNoMGEuY3N2IHwgY3V0IC1kICIsIiAtZiAzIHwgXAo+ICsJCXNlZCAnc0AweFwoLi5c
KVwoLi5cKUAweFwyXDFAJyB8IHh4ZCAtciAtcCA+IHJjYXJfZ2VuNV9tcF9waHkuYmluCgpbU2V2
ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBzZWQgcmVwbGFjZW1lbnQgc3RyaXAgdGhlIDB4IHByZWZp
eCAodXNpbmcgQFwyXDFAIGluc3RlYWQgb2YKQDB4XDJcMUApIGJlZm9yZSBwaXBpbmcgdG8geHhk
IC1yIC1wPwoKeHhkIC1yIC1wIGV4cGVjdHMgcGxhaW4gaGV4YWRlY2ltYWwgZGlnaXRzIHdpdGhv
dXQgMHggcHJlZml4ZXMuICBWaW0ncwp4eGQgaGFwcGVucyB0byBwcm9kdWNlIHRoZSBleHBlY3Rl
ZCBieXRlcyBvbmx5IGJlY2F1c2UgZW5jb3VudGVyaW5nIHgKcmVzZXRzIHRoZSBwZW5kaW5nIG5p
YmJsZSBhbmQgZHJvcHMgdGhlIHByZWNlZGluZyAwLgoKT3RoZXIgaW1wbGVtZW50YXRpb25zIHN1
Y2ggYXMgVG95Ym94IHh4ZCBwYXJzZSB0aGUgbGVhZGluZyAwIG9mIGVhY2ggMHgKYXMgYSBoZXgg
bmliYmxlIGFuZCBza2lwIHgsIHNoaWZ0aW5nIGFsdGVybmF0aW5nIHdvcmRzIGJ5IDQgYml0cyBh
bmQKY29ycnVwdGluZyByY2FyX2dlbjVfbXBfcGh5LmJpbi4gIERyb3BwaW5nIHRoZSAweCBwcmVm
aXgga2VlcHMgdGhlIHNhbWUKb3V0cHV0IGFuZCBjaGVja3N1bSBvbiBWaW0ncyB4eGQgd2hpbGUg
d29ya2luZyBhY3Jvc3MgaW1wbGVtZW50YXRpb25zLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxODIyMDMzMy41NDcyMzctMS1t
YXJlay52YXN1dCtyZW5lc2FzQG1haWxib3gub3JnP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
