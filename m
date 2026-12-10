Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384E4606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=va9YgtWV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm797Z+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uoIswpMHloiGe34rdI73Bwt5y8qhI0GE26A+iT0WzZk=; b=va9YgtWVwAEkWj4ucnilO1DyDP
	HRJ2gPhAxr+MGCLOLq5gxHdzi1+LqCfo6b7U4tk/2ORmR+ZWif3+xxDWCH6AKzmqbQOw6grt5yAFP
	01F88giiCAnldI6xfVubxhZsacJ/ysHW0TpdgOWLHaAChoU/4Lp2Ssvzt81woqWk00HYsav8reQI8
	g3l2dVhcKc0tu9WcvFCid3Ahro+gGn2Vz7Q+Hw1acJjG4vpNKDpDtOn3wwIRNNCMegRGQpI7DGzD0
	1JpLdUoU/4SUrSduFpbh/Aw6tiS3c1MqYCTz9U7cyMXVybc6s6AwUqjlT49sK99v2J5RcXJNq3ELL
	9Li7Ag8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhS1-0000000G3vt-3xhI;
	Thu, 10 Dec 2026 16:57:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhS0-0000000G3vm-2rd7
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:57:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 057C640E44;
	Thu, 10 Dec 2026 16:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE961F00936;
	Thu, 10 Dec 2026 16:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921819;
	bh=blSj0l0x/AAZw9ZNNmf0PDEt0VgF4UE1OFnA+mWJSpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bm797Z+b8UIOGKjLqNDQe67g3fMaA7k1bUoqqabytjV0YNETEgdoJDPwvCwTyUrs2
	 7L4t5Twu2serGNiX6+AuRFcour7wqtkRgchXOQg4V54Myaokb7KaN9z/GdmFlSA96N
	 J0bC2ZMUd91H27yF+qBos+3vI2H/C5GV4zJMVyh0HtKz0HsCxlNTYGG3XS58EewggY
	 tPbv0nDpOQQMK7SWoJMEl6i6ru/ajbm91im2Pem732/dO1cyih7RDY23t2QnV8hsuC
	 GOLFuLPIbnqK3FAG4pMbwFExYdFsQUhu4Q0ui2o+9nWh2yK7NkHmZhYizs5h0YhsmS
	 oyGW2nbgu0ZTg==
Message-ID: <sashiko-outbox-261686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/21] phy: cadence-torrent: use
 devm_of_clk_add_hw_provider()
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:56:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHBoeTogY2FkZW5jZS10b3Jy
ZW50OiBkZXZtX29mX2Nsa19hZGRfaHdfcHJvdmlkZXIoKSBzaGFkb3dzCiAgcGFyZW50IGNsayBu
b2RlCi0tCgpjb21taXQgYzg0MjllM2M4NTEwZjkxZDk4ZDU2NDhkNzhiN2Y4MzhiZDc4OWZlOQpB
dXRob3I6IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KCnBoeTog
Y2FkZW5jZS10b3JyZW50OiB1c2UgZGV2bV9vZl9jbGtfYWRkX2h3X3Byb3ZpZGVyKCkKClRoaXMg
Y29tbWl0IHJlcGxhY2VzIG9mX2Nsa19hZGRfaHdfcHJvdmlkZXIoKSB3aXRoCmRldm1fb2ZfY2xr
X2FkZF9od19wcm92aWRlcigpIGluIHRwX2Nsa19yZWdpc3RlcigpIGFuZCByZW1vdmVzIHRoZSBt
YW51YWwKY2Ruc190b3JyZW50X2Nsa19jbGVhbnVwKCkgaGVscGVyLgoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgYi9kcml2ZXJzL3BoeS9j
YWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+IGluZGV4IDUwZjViODQ0MmY1ZjMuLmE5Y2M2
ZmVmODdjN2QgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10
b3JyZW50LmMKPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQu
YwoKWyAuLi4gXQoKPiBAQCAtMjQyMiw5ICsyNDE0LDkgQEAgc3RhdGljIGludCB0cF9jbGtfcmVn
aXN0ZXIoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEpCj4gIAkJcmV0dXJuIHJldDsKPiAgCX0KPiAg
Cj4gLQlyZXQgPSBvZl9jbGtfYWRkX2h3X3Byb3ZpZGVyKG5vZGUsIG9mX2Nsa19od19vbmVjZWxs
X2dldCwgZGF0YSk7Cj4gKwlyZXQgPSBkZXZtX29mX2Nsa19hZGRfaHdfcHJvdmlkZXIoZGV2LCBv
Zl9jbGtfaHdfb25lY2VsbF9nZXQsIGRhdGEpOwo+ICAJaWYgKHJldCkgewo+IC0JCWRldl9lcnIo
ZGV2LCAiRmFpbGVkIHRvIGFkZCBjbG9jayBwcm92aWRlcjogJXNcbiIsIG5vZGUtPm5hbWUpOwo+
ICsJCWRldl9lcnIoZGV2LCAiRmFpbGVkIHRvIGFkZCBjbG9jayBwcm92aWRlclxuIik7Cj4gIAkJ
cmV0dXJuIHJldDsKPiAgCX0KCltTZXZlcml0eTogSGlnaF0KQ2FuIGRldm1fb2ZfY2xrX2FkZF9o
d19wcm92aWRlcigpIHJlZ2lzdGVyIG9uIHRoZSBwYXJlbnQgZGV2aWNlJ3MgRFQgbm9kZQphbmQg
c2hhZG93IGl0cyBjbG9jayBwcm92aWRlcj8KClVubGlrZSBvZl9jbGtfYWRkX2h3X3Byb3ZpZGVy
KGRldi0+b2Zfbm9kZSwgLi4uKSwKZGV2bV9vZl9jbGtfYWRkX2h3X3Byb3ZpZGVyKCkgY2FsbHMg
Z2V0X2Nsa19wcm92aWRlcl9ub2RlKGRldiksIHdoaWNoIGZhbGxzCmJhY2sgdG8gZGV2LT5wYXJl
bnQtPm9mX25vZGUgd2hlbmV2ZXIgZGV2LT5vZl9ub2RlIG9taXRzICNjbG9jay1jZWxscyBhbmQK
dGhlIHBhcmVudCBkZWZpbmVzIGl0LgoKT24gVEkgSjcyMUUgKGFyY2gvYXJtNjQvYm9vdC9kdHMv
dGkvazMtajcyMWUtbWFpbi5kdHNpKSwgc2VyZGVzNCBvbWl0cyB0aGUKb3B0aW9uYWwgI2Nsb2Nr
LWNlbGxzIHByb3BlcnR5IHVuZGVyIHBhcmVudCBzZXJkZXNfd2l6NCwgd2hpY2ggc2V0cwojY2xv
Y2stY2VsbHMgPSA8MT4gYW5kIHJlZ2lzdGVycyBpdHMgb3duIGNsb2NrIHByb3ZpZGVyIGluIHdp
el9wcm9iZSgpLgpUb3JyZW50J3MgcHJvdmlkZXIgaXMgdGhlbiBwcmVwZW5kZWQgdG8gb2ZfY2xr
X3Byb3ZpZGVycyBmb3Igc2VyZGVzX3dpejQuCgpXaGVuIHRwX29mX2dldF9jbGsoKSBydW5zIG5l
eHQsIHJlZmNsayAoPCZzZXJkZXNfd2l6NCBUSV9XSVpfUExMMF9SRUZDTEs+KQpyZXNvbHZlcyB0
byBUb3JyZW50J3Mgb3duIDAgSHogQ0ROU19UT1JSRU5UX1JFRkNMS19EUklWRVIgaW5zdGVhZCBv
ZiB0aGUKV0laIGNsb2NrLCBjYXVzaW5nIGNkbnNfdG9ycmVudF9jbGsoKSB0byBmYWlsIHByb2Jl
IHdpdGggLUVJTlZBTC4KCk9uIHRlYXJkb3duLCBkZXZtX29mX2Nsa19yZWxlYXNlX3Byb3ZpZGVy
KCkgYWxzbyBjYWxscwpvZl9jbGtfZGVsX3Byb3ZpZGVyKCkgb24gc2VyZGVzX3dpejQsIGNsZWFy
aW5nIGZ3bm9kZV9kZXZfaW5pdGlhbGl6ZWQgb24KdGhlIHN0aWxsLWFjdGl2ZSBwYXJlbnQgbm9k
ZS4KCkd1YXJkaW5nIGRldm1fb2ZfY2xrX2FkZF9od19wcm92aWRlcigpIHdpdGgKb2ZfcHJvcGVy
dHlfcHJlc2VudChkZXYtPm9mX25vZGUsICIjY2xvY2stY2VsbHMiKSwgb3IgcGFpcmluZwpvZl9j
bGtfYWRkX2h3X3Byb3ZpZGVyKCkgd2l0aCBkZXZtX2FkZF9hY3Rpb25fb3JfcmVzZXQoKSwgd291
bGQgcHJlc2VydmUKdGhlIG9yaWdpbmFsIGJlaGF2aW9yLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC1waHktY2FkZW5jZS10
b3JyZW50LW5nLXYzLTAtMmNjZGQ0YmU0NWRkQGJvb3RsaW4uY29tP3BhcnQ9MTAKCi0tIApsaW51
eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
