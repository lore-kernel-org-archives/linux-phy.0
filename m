Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F30606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 18:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yA9GKClj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNQ/slHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0dEIEGKU1uMhQw3DDqLktoc56yiHWULQuSS+u7c1Bqw=; b=yA9GKCljwzj6iq0/4eNgK168rR
	ERkikAjam5RJKfA0kpNDKQ0nRHCUPUhFWrLC/G7foM0QcdEX3X1eZ6qdzJaERNNEtHYbcBnpjnoZB
	tjrj2413vCk8t1U4q/Z/KCNR1kuvZTgLlfsmCRrI8lxKIVUFwPuojjNvZxy2cldWfY7NYDnrR99GF
	ncxealnyb3lEQbVG2ReRi9pYugOya8w+UbVqPC8cZrUQCceGs6I+oeNvfVybkUZiU16R6Jb/7UNLF
	+7Iv6ESihbaxOrtAU8q5CL3mKC/ttV1OH8nBQMRlAfz/yYdqx1Cnsk4AiErdbgGyK6xOVyIUhDsKD
	vz0cUdMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbixs-0000000GJRi-2Amx;
	Thu, 10 Dec 2026 18:34:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbixq-0000000GJRc-3tLl
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 18:33:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E03E61B70;
	Thu, 10 Dec 2026 18:33:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FBDF1F00936;
	Thu, 10 Dec 2026 18:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927637;
	bh=b6e6gYdk/zlBev+vfEU5jp2Dl2k3m/V2c7/ifpfkWDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RNQ/slHqw1QsOnX0IPjEE3MACoJyusqoeEXE+Ph7ytneMNtqoCj0NCXLqv78TCy/w
	 eT3Y6tQqJp6Jhe+pvwWHj5j3WwMnjuS0/rOVBbGn306vkQ1zbsLwugWQ3UbgJi3chz
	 wSo0n00eELJ+2odDPQz+LQLY8Iuhgr9a0CKARjwNZH+sPClZWkbaN950F4YK0MrW1Y
	 Vaj3otvqYZPvdVLihn7x37MjpreTBQxfffpnDeczPxJ/QkKY97awmF7EpV11QisDdf
	 YcPdw9sEQHmepcv+7CikfxGw7jWGo0lKQes2x3NxyEEBBITLWEBUtTPko+zJIRqM+k
	 fr5AtX5poWy4g==
Message-ID: <sashiko-outbox-261855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/21] phy: cadence-torrent: track current DP link
 bit rate
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:33:57 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBjYWRlbmNlLXRv
cnJlbnQ6IHRwX3BoeV9jb25maWd1cmUoKSBkcm9wcyBEUCBiaXRfcmF0ZQogIGJlZm9yZSBjbGsg
aW5pdAotLQoKY29tbWl0IDljMmJkZGRlOWM0OGQ3OGEzOGE5NzFjODA5NTllZWVmOTY5ZGE3ODIK
QXV0aG9yOiBCZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+CgpwaHk6
IGNhZGVuY2UtdG9ycmVudDogdHJhY2sgY3VycmVudCBEUCBsaW5rIGJpdCByYXRlCgpUaGlzIGNv
bW1pdCByZW5hbWVzIG1heF9iaXRfcmF0ZSB0byBiaXRfcmF0ZSBpbiBzdHJ1Y3QgdHBfbGluaywg
cmVjb3Jkcwp0aGUgcHJvZ3JhbW1lZCBEaXNwbGF5UG9ydCBsaW5rIHJhdGUgaW4gdHBfZHBfY29u
ZmlndXJlX3JhdGUoKSwgYW5kIHVzZXMKdGhhdCBzdG9yZWQgcmF0ZSBpbiB0cF9jb25maWd1cmVf
bGlua3MoKSBzbyBzdXNwZW5kL3Jlc3VtZSByZXN0b3JlcyB0aGUKY29uZmlndXJlZCByYXRlIHJh
dGhlciB0aGFuIGFsd2F5cyB1c2luZyB0aGUgbWF4aW11bS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIGIvZHJpdmVycy9waHkvY2FkZW5j
ZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiBpbmRleCBmOWNhMGQxZjY2OTlkLi42ZTM2YTE5MDUz
ZGZhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVu
dC5jCj4gKysrIGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKClsg
Li4uIF0KCj4gQEAgLTEyOTIsNiArMTI5Miw4IEBAIHN0YXRpYyBpbnQgdHBfZHBfY29uZmlndXJl
X3JhdGUoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEsIHN0cnVjdCB0cF9saW5rICpsaW5rLAo+ICAK
PiAgCS8qIFJlY29uZmlndXJlIHJlZ2lzdGVycyBhc3NvY2lhdGVkIHdpdGggbGluayByYXRlICov
Cj4gIAl0cF9kcF91cGRhdGVfcGxsX2ZyZXEodHBfZGF0YSwgbGluaywgZHAtPmxpbmtfcmF0ZSwg
ZHAtPnNzYyk7Cj4gKwo+ICsJbGluay0+Yml0X3JhdGUgPSBkcC0+bGlua19yYXRlOwo+ICAJcmV0
dXJuIDA7Cj4gIH0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gbGluay0+Yml0X3JhdGUgcmVtYWlu
IHN0dWNrIGF0IG1heF9iaXRfcmF0ZSB3aGVuIHRoZSBQSFkgd2FzCnByZS1jb25maWd1cmVkIGJ5
IHRoZSBib290bG9hZGVyPwoKV2hlbiBjZG5zX3RvcnJlbnRfcGh5X3Byb2JlKCkgZGV0ZWN0cyBh
biBhbHJlYWR5LWNvbmZpZ3VyZWQgUEhZLCBpdCBza2lwcwp0cF9yZWZfY2xrc19pbml0KCkgYW5k
IGxlYXZlcyB0cF9kYXRhLT5yZWZfY2xrc19pbml0aWFsaXplZCBmYWxzZSBhbmQKbGluay0+Yml0
X3JhdGUgYXQgbWF4X2JpdF9yYXRlLgoKSWYgYSBjb25zdW1lciB0aGVuIGNhbGxzIHBoeV9jb25m
aWd1cmUoKSB3aXRoIG9wdHMtPmRwLnNldF9yYXRlIHNldCB0byBhCmxvd2VyIHJhdGUsIHRwX3Bo
eV9jb25maWd1cmUoKSBza2lwcyB0cF9kcF9zZXRfcmF0ZSgpIGFuZCByZXR1cm5zIDAKd2l0aG91
dCByZWNvcmRpbmcgdGhlIHJhdGU6Cgpkcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRv
cnJlbnQuYzp0cF9waHlfY29uZmlndXJlKCkgewogICAgLi4uCglpZiAob3B0cy0+ZHAuc2V0X3Jh
dGUgJiYgdHBfZGF0YS0+cmVmX2Nsa3NfaW5pdGlhbGl6ZWQpIHsKCQlyZXQgPSB0cF9kcF9zZXRf
cmF0ZSh0cF9kYXRhLCBsaW5rLCAmb3B0cy0+ZHApOwogICAgLi4uCn0KCk9uIHRoZSBmaXJzdCBz
dXNwZW5kL3Jlc3VtZSBjeWNsZSwgdHBfcmVzdW1lX25vaXJxKCkgaW5pdGlhbGl6ZXMgdGhlCnJl
ZmVyZW5jZSBjbG9ja3MgYW5kIGNhbGxzIHRwX2NvbmZpZ3VyZV9saW5rcygpLCByZXByb2dyYW1t
aW5nIHRoZSBEUCBQTEwKdG8gdGhlIHN0YWxlIG1heF9iaXRfcmF0ZS4KCldpdGggY2Rucy1taGRw
ODU0NiwgSFBEIGNhbiBicmluZyB0aGUgbGluayB1cCBiZWZvcmUgYSBDUlRDIGlzIGVuYWJsZWQK
YW5kIGxlYXZlIG1oZHAtPmxpbmtfdXAgdHJ1ZSBhY3Jvc3Mgc3VzcGVuZC9yZXN1bWUuICBXaGVu
IHRoZSBkaXNwbGF5IGlzCmxhdGVyIGVuYWJsZWQsIGNkbnNfbWhkcF9hdG9taWNfZW5hYmxlKCkg
c2tpcHMgcmV0cmFpbmluZyBhbmQgc3RyZWFtcyBhdAp0aGUgbG93ZXIgcmF0ZSB3aGlsZSB0aGUg
UEhZIFBMTCBydW5zIGF0IG1heF9iaXRfcmF0ZSwgYnJlYWtpbmcgb3V0cHV0LgoKUmVjb3JkaW5n
IGxpbmstPmJpdF9yYXRlIGluIHRwX3BoeV9jb25maWd1cmUoKSB3aGVuZXZlciBvcHRzLT5kcC5z
ZXRfcmF0ZQppcyBzZXQgKGFmdGVyIHRwX2RwX3ZlcmlmeV9jb25maWcoKSBzdWNjZWVkcykgd291
bGQgYXZvaWQgcmVzdG9yaW5nIHRoZQp3cm9uZyByYXRlIG9uIHJlc3VtZS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtcGh5
LWNhZGVuY2UtdG9ycmVudC1uZy12My0wLTJjY2RkNGJlNDVkZEBib290bGluLmNvbT9wYXJ0PTE3
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
