Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3A9606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zmiXJM7h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8hl6Ch3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zK9xZ14SS+Fmf+oeMdEoEWmpR4sLr0K3B5QWgbGixbo=; b=zmiXJM7hTUOyXwuObHIYCGXbRD
	EUvKtOWgJFNwVi8ix8n5pbhk1xpmcIIOUfybqWZ123T1oeTIBR3bWKt0ckAQ2x3jRk9ExflYCV0VR
	cY6puGk2RcKlf/PkkffDb6DTWw4pbgak3nkTWbAiGAHHeRxns72FPNnIdJlQUNsSX5FCOvt+2oY3e
	8GibsJYkHzbPwc07XTIcntKOMv546XY6+6lzAxBbk1J2zrb84IHzWK2kZmx8DzCjAWFwrpuf7Gowg
	/SeJlFdmakHlhl18pFoP/4JSNBdyRPzC2plGNsKLaaUt6J54LIR9Dvr5bI3IjHxyG/dy7RaWJLfui
	a6kM6nUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmC4-0000000Bx8f-3YBT;
	Wed, 02 Dec 2026 15:24:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmC0-0000000Bx6R-1Dbz
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 15:24:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFFBD414A4;
	Wed,  2 Dec 2026 15:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A841F008A0;
	Wed,  2 Dec 2026 15:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225063;
	bh=DCmq8+tI0GsDLmC5TIvJ0yIUUdlwDLnhaaOl2uh4o/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8hl6Ch3B8wanqEYkgUJYy/kKa+l6AHC5xoPGDct2iLSmvsT+ny1DXavr1LxrA0lu
	 8n2L4235G9SVguu7+7mEFwqomfQcytLq02yH2GpD7hh92qqEu9smCqKS0qiD8ZNdnk
	 h8nOFrXOfN2qHxdf4vVb4bpUtXWIqlaZmQfofWnoAIfbqCyGV8zTEf7ed7Ka53ZUr5
	 DMy/z4D3qiJHHM9I3HiKlw5yqrwbMo01yVJbxjHCoivey664bw9xyfjT1kkW/2a2fF
	 haAO2OyZ+AuKv0/xrQgm3ravDOfdqlgr6G01W8MU47/bWtORB5DWPQbjuY2g8NCjuI
	 G/vijAuld0dTQ==
Message-ID: <sashiko-outbox-246086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/22] arm64: dts: ti: k3-j7200: Fix QSGMII overlay
 by adding SERDES PHY
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-1-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-1-0b493387347b@bootlin.com>
Date: Wed, 02 Dec 2026 15:24:23 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogdGk6
IG1pc3NpbmcgU0VSREVTIFBIWSBvbiBjcHN3MF9wb3J0Mi4uNCBpbiBKNzIwMAogIFFTR01JSSBv
dmVybGF5Ci0tCgpjb21taXQgOTMwOGFhY2NmMGVjNjRjNjY2NjdlMDkzYmQ4ZjhmMGMzZDdkODU3
MQpBdXRob3I6IENoaW50YW4gVmFua2FyIDxjLXZhbmthckB0aS5jb20+Cgphcm02NDogZHRzOiB0
aTogazMtajcyMDA6IEZpeCBRU0dNSUkgb3ZlcmxheSBieSBhZGRpbmcgU0VSREVTIFBIWQoKVGhp
cyBjb21taXQgYWRkcyB0aGUgc2VyZGVzMF9xc2dtaWlfbGluayBQSFkgcGhhbmRsZSBhbmQgcGh5
LW5hbWVzIHRvCmNwc3cwX3BvcnQxIGluIHRoZSBKNzIwMCBRU0dNSUkgcXVhZC1wb3J0IEV0aGVy
bmV0IGV4cGFuc2lvbiBvdmVybGF5LgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0
cy90aS9rMy1qNzIwMC1ldm0tcXVhZC1wb3J0LWV0aC1leHAuZHRzbyBiL2FyY2gvYXJtNjQvYm9v
dC9kdHMvdGkvazMtajcyMDAtZXZtLXF1YWQtcG9ydC1ldGgtZXhwLmR0c28KPiBpbmRleCA2NDMy
Y2EwOGVlOGU0Li40ODI0ZDUzYzk1YmIzIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9k
dHMvdGkvazMtajcyMDAtZXZtLXF1YWQtcG9ydC1ldGgtZXhwLmR0c28KPiArKysgYi9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL3RpL2szLWo3MjAwLWV2bS1xdWFkLXBvcnQtZXRoLWV4cC5kdHNvCj4gQEAg
LTMyLDcgKzMyLDggQEAgJmNwc3cwX3BvcnQxIHsKPiAgCXBoeS1oYW5kbGUgPSA8JmNwc3c1Z19w
aHkwPjsKPiAgCXBoeS1tb2RlID0gInFzZ21paSI7Cj4gIAltYWMtYWRkcmVzcyA9IFswMCAwMCAw
MCAwMCAwMCAwMF07Cj4gLQlwaHlzID0gPCZjcHN3MF9waHlfZ21paV9zZWwgMT47Cj4gKwlwaHlz
ID0gPCZjcHN3MF9waHlfZ21paV9zZWwgMT4sIDwmc2VyZGVzMF9xc2dtaWlfbGluaz47Cj4gKwlw
aHktbmFtZXMgPSAibWFjIiwgInNlcmRlcyI7Cj4gIH07Cj4gIAo+ICAmY3BzdzBfcG9ydDIgewoK
W1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBjcHN3MF9wb3J0MiwgY3BzdzBfcG9ydDMsIGFuZCBj
cHN3MF9wb3J0NCBhbHNvIHJlZmVyZW5jZQo8JnNlcmRlczBfcXNnbWlpX2xpbms+IHdpdGggcGh5
LW5hbWVzID0gIm1hYyIsICJzZXJkZXMiPwoKYW02NV9jcHN3X251c3NfaW5pdF9zbGF2ZV9wb3J0
cygpIHNraXBzIGRpc2FibGVkIHBvcnRzIGFuZCBjYWxscwphbTY1X2Nwc3dfaW5pdF9zZXJkZXNf
cGh5KCkgb24gZWFjaCBlbmFibGVkIHBvcnQuICBJZiBjcHN3MF9wb3J0MSBpcwpkaXNhYmxlZCB3
aGlsZSBhbnkgb2YgY3BzdzBfcG9ydDIuLjQgcmVtYWluIGVuYWJsZWQsIHNlcmRlczBfcXNnbWlp
X2xpbmsKaXMgbmV2ZXIgaW5pdGlhbGl6ZWQgb3IgcG93ZXJlZCBvbiBhbmQgUVNHTUlJIGxpbmsg
ZmFpbHMgb24gdGhlIHJlbWFpbmluZwpwb3J0cy4gIEluIGszLWo3ODRzNC1ldm0tcXVhZC1wb3J0
LWV0aC1leHAxLmR0c28sIGFsbCBmb3VyIFFTR01JSSBwb3J0cwpzcGVjaWZ5IGJvdGggdGhlIGdt
aWlfc2VsIFBIWSBhbmQgdGhlIHNoYXJlZCBRU0dNSUkgU0VSREVTIGxpbmsgUEhZLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
Mi1waHktY2FkZW5jZS10b3JyZW50LW5nLXYyLTAtMGI0OTMzODczNDdiQGJvb3RsaW4uY29tP3Bh
cnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
