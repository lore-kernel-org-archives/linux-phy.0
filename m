Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A014606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 00:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOsmUPOv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHxzPUbq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fEbyNfSFXz84rukg4nGHXlzk3exV8yuuu0M1YjeLiDY=; b=qOsmUPOvd6bQsepeTE8L3/klyc
	YUlEBzgGuROStExFmuxRrJ7sV+bL/20ah+Iy6AyxrYNd+SzKrW70TvTDPsFuy+RHiBL22C0q3vUjF
	Gk5J71CfcN0L1sWo+DR78/lhIqGMk0VstiyzsgulPsP6YTRw40B1weP8K/gYcuQarGCNR+kjZzXzT
	fO3u60Si59oMLLC6ahA2Bj4NNQke4sGfa2f5a0NYqi9dufi10l5Kdf2t7/i0r7o3TIRK2JuHOSXPT
	ozNMbV59rF8VdKMM3poCx7bPswno27+Im6Yzl0+fescBc9OYy7WGmVkjaeHb3iPw1lS1e4OXzfD7y
	7u8+Ub2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRZ5-000000070wu-0Qet;
	Mon, 21 Dec 2026 00:47:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRZ4-000000070wZ-1DNA
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 00:47:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD301444CD;
	Mon, 21 Dec 2026 00:47:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455921F000DA;
	Mon, 21 Dec 2026 00:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814065;
	bh=+e1jg24TjJxx2Ax+q9cUKuDhVTN3kuZ+bOHWte2hFVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cHxzPUbqsdNugtBYrE+VapWRnZJA5Nplh0Mxpn3obqnjfTX0DnbCMly/V6fNGzCNi
	 F5ERfk9coZefdehpuqJR7ic2vThg64q6M4+8ZDDa7qCYTNRU3o99Tw+eeOqegVn6SH
	 LHx4VrJ5dobMOdz2pHZd5+mQowYyfrpn5khySaOMHceEX1btyiJtuNtgnTiGNmFDRt
	 rM5jobUDQX48tFKRRKerUa9x1aD+qZ+oDPehd52YSo8WOVnPMcQEJFvWbBlHOgMH5m
	 CWLtIp0wbEzra8tgtfkBweYA34hugCBPMNv3ct7oVOu0kIfOYDFdbv/jxlPjlaJZ5a
	 +iaO3pcE46yUA==
Message-ID: <sashiko-outbox-280781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 00:47:44 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogRXh5bm9zNzQyMCBob3N0IGFuZCBicmlkZ2UgY2xvY2tzIHBsYWNlZCBvbgogIFBIWSBiaW5k
aW5nCi0tCgpjb21taXQgYmZmZjRkM2Q4NTY1NTEzZjdiNGY0OTEwMjk0MzFlN2M4ZDM4MDdjYwpB
dXRob3I6IEppYW5nIFRpYW55b3UgPGppYW5ndGlhbnlvdTE4OUBnbWFpbC5jb20+CgpkdC1iaW5k
aW5nczogcGh5OiBzYW1zdW5nLHVzYjItcGh5OiBEZXNjcmliZSBFeHlub3M3NDIwIEhTSUMKClRo
aXMgcGF0Y2ggYWRkcyB0aGUgc2Ftc3VuZyxleHlub3M3NDIwLXVzYjItcGh5IGNvbXBhdGlibGUg
YW5kIGRlZmluZXMgYQpuaW5lLWNsb2NrIGludGVyZmFjZSBmb3IgdGhlIEV4eW5vczc0MjAgSFNJ
QyBQSFkgd2hpbGUga2VlcGluZyB0aGUKdHdvLWNsb2NrIGludGVyZmFjZSBmb3Igb2xkZXIgU29D
cy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkv
c2Ftc3VuZyx1c2IyLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3BoeS9zYW1zdW5nLHVzYjItcGh5LnlhbWwKPiBpbmRleCA3ZGI3NjA1YTgyZTIxLi4wY2FmNDE3
ZGQ4MzkzIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9w
aHkvc2Ftc3VuZyx1c2IyLXBoeS55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3BoeS9zYW1zdW5nLHVzYjItcGh5LnlhbWwKClsgLi4uIF0KCj4gQEAgLTMyLDE3
ICszMywzNCBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgICAtIHNhbXN1bmcsZXh5bm9zNHgxMi11c2Iy
LXBoeQo+ICAgICAgICAtIHNhbXN1bmcsZXh5bm9zNTI1MC11c2IyLXBoeQo+ICAgICAgICAtIHNh
bXN1bmcsZXh5bm9zNTQyMC11c2IyLXBoeQo+ICsgICAgICAtIHNhbXN1bmcsZXh5bm9zNzQyMC11
c2IyLXBoeQo+ICAgICAgICAtIHNhbXN1bmcsczVwdjIxMC11c2IyLXBoeQo+ICAKPiAgICBjbG9j
a3M6Cj4gKyAgICBtaW5JdGVtczogMgo+ICAgICAgaXRlbXM6Cj4gLSAgICAgIC0gZGVzY3JpcHRp
b246IFBIWSBtb2R1bGUgZ2F0ZSBjbG9jay4KPiAtICAgICAgLSBkZXNjcmlwdGlvbjogUmVmZXJl
bmNlIHJhdGUgY2xvY2sgb2YgUEhZIG1vZHVsZS4KPiArICAgICAgLSBkZXNjcmlwdGlvbjogUEhZ
IG1vZHVsZSBnYXRlIGNsb2NrCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFBIWSByZWZlcmVuY2Ug
Y2xvY2sgKDEyIE1IeiBvbiBFeHlub3M3NDIwKQo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBVU0Ig
aGlnaCBzcGVlZCBBSEIgYnVzIGNsb2NrCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFVTQiBoaWdo
IHNwZWVkIEFIQiB0byBBWEkgYnJpZGdlIGNsb2NrCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFVT
QiBoaWdoIHNwZWVkIEFYSSB1cHNpemVyIGNsb2NrCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IEhT
SUMgUExMIG91dHB1dCBnYXRlIGF0IDQ4MCBNSHoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNC
IGhvc3QgY2xvY2sgYXQgNDggTUh6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IEhTSUMgZnJlZS1y
dW5uaW5nIGNsb2NrIGF0IDYwIE1Iego+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBIU0lDIFBIWSBj
bG9jayBhdCA2MCBNSHoKPiAgCj4gICAgY2xvY2stbmFtZXM6Cj4gKyAgICBtaW5JdGVtczogMgo+
ICAgICAgaXRlbXM6Cj4gICAgICAgIC0gY29uc3Q6IHBoeQo+ICAgICAgICAtIGNvbnN0OiByZWYK
PiArICAgICAgLSBjb25zdDogYWhiCj4gKyAgICAgIC0gY29uc3Q6IGFoYjJheGkKPiArICAgICAg
LSBjb25zdDogYXhpdXMKPiArICAgICAgLSBjb25zdDogaHNpYwo+ICsgICAgICAtIGNvbnN0OiB1
c2Job3N0Cj4gKyAgICAgIC0gY29uc3Q6IGZyZWUKPiArICAgICAgLSBjb25zdDogaHNpY19waHkK
CltTZXZlcml0eTogTWVkaXVtXQpEbyB0aGUgYWhiLCBhaGIyYXhpLCBheGl1cywgYW5kIHVzYmhv
c3QgY2xvY2tzIGJlbG9uZyBvbiB0aGUgVVNCIDIuMCBob3N0CmNvbnRyb2xsZXIgYmluZGluZyBy
YXRoZXIgdGhhbiBzYW1zdW5nLGV4eW5vczc0MjAtdXNiMi1waHk/CgpUaGUgSFNJQyBQSFkgaXMg
YSByZWdpc3RlciBibG9jayB3aXRoIGl0cyBvd24gcGh5IGdhdGUgY2xvY2ssIHdoZXJlYXMgdGhl
CkFIQi9BWEkgYnJpZGdlcyAoYWhiLCBhaGIyYXhpLCBheGl1cykgYW5kIDQ4IE1IeiBob3N0IGNs
b2NrICh1c2Job3N0KSBiZWxvbmcKdG8gdGhlIGhvc3QgY29udHJvbGxlci4gIEluIHRoZSBzYW1l
IEV4eW5vczc0MjAgQ01VX0ZTWVMwIGJsb2NrLCBleHlub3M3LmR0c2kKcGxhY2VzIHVzYmRyZDMw
X2F4aXVzX2NsayBvbiB0aGUgdXNiZHJkIGNvbnRyb2xsZXIgcmF0aGVyIHRoYW4gdXNiZHJkX3Bo
eS4KClRoZSBFeHlub3MgRUhDSS9PSENJIGRyaXZlcnMgYWxyZWFkeSBlbmFibGUgdGhlaXIgY2xv
Y2tzIGJlZm9yZSBwaHlfcG93ZXJfb24oKQphbmQgZGlzYWJsZSB0aGVtIGFmdGVyIHBoeV9wb3dl
cl9vZmYoKS4gIEV4dGVuZGluZyBzYW1zdW5nLGV4eW5vcy11c2IyLnlhbWwKYW5kIHRoZSBob3N0
IGRyaXZlcnMgdG8gb3duIHRoZXNlIGNsb2NrcyBrZWVwcyB0aGVtIGFjdGl2ZSBhY3Jvc3MgdGhl
IFBIWQpwb3dlciBzZXF1ZW5jZSB3aXRob3V0IGJha2luZyBob3N0IGNsb2NrcyBpbnRvIHRoZSBw
ZXJtYW5lbnQgUEhZIERUIEFCSS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjEtcGh5LXNhbXN1bmctdXNiMi1leHlub3M3NDIw
LWhzaWMtdjMtMC1lMTNkMzc4YWE3YmFAZ21haWwuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBt
YWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
