Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96715606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CpQe+NUh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xgd8CMvm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMC/b7ObY4+PhdEOluP/k99b62P5Z1xWBKshet4IU5w=; b=CpQe+NUh2igPRTP9tDVM4GfLmy
	lalRkiUYv8FJXNs5xV3eFlI8WKOOFL7Q5aWPb9wwvpcdMMFu3lLL7hxJzkgiBpKy5ZBCF0UD8u6zp
	RIG21U+etT326d/VCVl6dgHBuHr7PRI+1kN1R25kuMTLGrLitO9GTExpDErchS0TAZ8bwDK3TZn1s
	ACQoqNJwDus40nO8qrjLkhIPDRcRuhF8iyDcP9QJzSpZR4L1Uo1dUcPZ3TmhRkH78Xl3jGyvsEExE
	HWG37sCr4DC1rlBrSlywy+Y50Rj+3zKQp8k4+Vo4LczaR5RXwWpqRldIweMpW0IyvqhKsIRQYbXD/
	4jft4L9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXfQ-0000000BPRD-1SR4;
	Tue, 15 Dec 2026 18:54:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXfO-0000000BPR5-2iFg
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:54:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 21C4843450;
	Tue, 15 Dec 2026 18:54:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F911F01564;
	Tue, 15 Dec 2026 18:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360866;
	bh=175jL6JAID8TKBMDtfEi38gFDFit7+7If0q2R358iD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xgd8CMvm7sSkzfS6JpO0aAugzzw4rTk4NOblLEH4ysMMfc4+/L3QXJL7gqKsD5Mix
	 btuWYDm9vgJz+XyaU97JpzS5QtTmqrB38aycva1cGd1xxf0oogXCjz/eicO6MRgqtZ
	 zX36B3HtTW1JfiFCWJjUK2V5qzzb2MlaJf2aSc1rr+LwEVcj7b4TDiCqJMxssVM+dR
	 9+5ATaF3305w8r3NzJR6AM85yujsDn/e7yc8N53A0LDnwtINED5PcTil/3DripzOWq
	 kLAyDXFpHLyLzVX/X06BXXZ1nb0Z5Iknfx+wfsvJFgjT5QoNgBjY/ND7PlBJcQGUn3
	 gfBBFMgUcWVXg==
Message-ID: <sashiko-outbox-271285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] phy: renesas: rcar-gen5-mpphy: Document how to
 obtain firmware
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, wsa+renesas@sang-engineering.com
In-Reply-To: <20261215184723.332083-4-marek.vasut+renesas@mailbox.org>
References: <20261215184723.332083-1-marek.vasut+renesas@mailbox.org>
 <20261215184723.332083-4-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:54:25 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiByZW5lc2FzOiByY2Fy
LWdlbjUtbXBwaHkgZG9jIGtlZXBzIDB4IHByZWZpeCBiZWZvcmUgeHhkIC1yCiAgLXAKLS0KCmNv
bW1pdCAxZmY3NGQ5NzNmYzlkMGQxMGVmODM1NTUwNWM1NWE1NjAwZjMxZjY4CkF1dGhvcjogTWFy
ZWsgVmFzdXQgPG1hcmVrLnZhc3V0K3JlbmVzYXNAbWFpbGJveC5vcmc+CgpwaHk6IHJlbmVzYXM6
IHJjYXItZ2VuNS1tcHBoeTogRG9jdW1lbnQgaG93IHRvIG9idGFpbiBmaXJtd2FyZQoKVGhpcyBj
b21taXQgYWRkcyBkb2N1bWVudGF0aW9uIGV4cGxhaW5pbmcgaG93IHRvIGV4dHJhY3QgYW5kIGNv
bnZlcnQgdGhlClJlbmVzYXMgUi1DYXIgWDVIIE11bHRpLVByb3RvY29sIFBIWSBmaXJtd2FyZSBm
cm9tIHRoZSBkYXRhc2hlZXQKc3ByZWFkc2hlZXQgaW50byBhIGJpbmFyeSBmaWxlLgoKPiBkaWZm
IC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kcml2ZXItYXBpL3BoeS9yZW5lc2FzLXJjYXItZ2VuNS1t
cHBoeS1maXJtd2FyZS5yc3QgYi9Eb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvcGh5L3JlbmVzYXMt
cmNhci1nZW41LW1wcGh5LWZpcm13YXJlLnJzdAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5k
ZXggMDAwMDAwMDAwMDAwMC4uY2UyZmJhMDNkZTBkYQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9E
b2N1bWVudGF0aW9uL2RyaXZlci1hcGkvcGh5L3JlbmVzYXMtcmNhci1nZW41LW1wcGh5LWZpcm13
YXJlLnJzdAo+IEBAIC0wLDAgKzEsMzMgQEAKWyAuLi4gXQo+ICsuLiBjb2RlLWJsb2NrOjogc2gK
PiArCj4gKwkkIGxpYnJlb2ZmaWNlIC0taGVhZGxlc3MgLS1jb252ZXJ0LXRvIGNzdiBNUFBIWV9m
d19vZmZzZXRhZGRyX2RhdGFfdmVyNHAwMWFfcGF0Y2gwYS54bHN4Cj4gKwkkIHRhaWwgLW4gKzMg
TVBQSFlfZndfb2Zmc2V0YWRkcl9kYXRhX3ZlcjRwMDFhX3BhdGNoMGEuY3N2IHwgY3V0IC1kICIs
IiAtZiAzIHwgXAo+ICsJCXNlZCAnc0AweFwoLi5cKVwoLi5cKUAweFwyXDFAJyB8IHh4ZCAtciAt
cCA+IHJjYXJfZ2VuNV9tcF9waHkuYmluCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBzZWQg
cmVwbGFjZW1lbnQgc3RyaXAgdGhlIDB4IHByZWZpeCBpbnN0ZWFkIG9mIGtlZXBpbmcgaXQKYmVm
b3JlIHBpcGluZyB0byB4eGQgLXIgLXA/CgpQbGFpbiByZXZlcnNlIG1vZGUgZXhwZWN0cyByYXcg
aGV4IGRpZ2l0cyB3aXRob3V0IDB4IHByZWZpeGVzLiAgS2VlcGluZwoweCBvbmx5IHdvcmtzIG9u
IFZpbSdzIHh4ZCBiZWNhdXNlIGl0IGRyb3BzIGEgc2luZ2xlIGhleCBkaWdpdCBmb2xsb3dlZApi
eSBhIG5vbi1oZXggY2hhcmFjdGVyLiAgT24gb3RoZXIgaW1wbGVtZW50YXRpb25zIHN1Y2ggYXMg
VG95Ym94IHh4ZCwKdGhlIGxlYWRpbmcgMCBpcyBjb25zdW1lZCBhcyBhIG5pYmJsZSwgY29ycnVw
dGluZyB0aGUgYmluYXJ5IG91dHB1dC4KCkNoYW5naW5nIHRoZSBjb21tYW5kIHRvIHNlZCAnc0Aw
eFwoLi5cKVwoLi5cKUBcMlwxQCcgcHJvZHVjZXMgdGhlIHNhbWUKYmluYXJ5IG9uIFZpbSB4eGQg
YW5kIHdvcmtzIGFjcm9zcyBvdGhlciB4eGQgaW1wbGVtZW50YXRpb25zLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNTE4NDcy
My4zMzIwODMtMS1tYXJlay52YXN1dCtyZW5lc2FzQG1haWxib3gub3JnP3BhcnQ9MwoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
