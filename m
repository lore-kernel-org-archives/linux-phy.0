Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ADC606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hiXsNMOx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7GcPnZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jZqrDXZimTZum9gKRNRoUHSubXXeATqYEu8Pt74q+Io=; b=hiXsNMOxIycNmR/5uJJFFICYcJ
	B+CfPyAkk+i9lAwu/koEcIu1H07ZIdj94i8oT8UOVmTkprAZo4gV+BGIOqKYlNvDmizEvP+U2IBM0
	ns7QlXnql546Er5EIrJj6yQtyPr2KmIkU0DNosJbSnyheUugoCdU57uj+wgrYgChI872FbQBndomP
	QLxDEsR7aVtVupxpAoLE6VNHBhZlA8voL3gbOynqUB3N6FKF+SMVP92T9H/Flfa0kYaO63ipfWGsB
	ZT4XRzgqnvh3CkkpWHAz8jb/nCz6Cgf0lIoz8jfBsKCsMKNXRRaoYAvK+MHUgNtPO3gdzb58JDJtJ
	yWGO8boA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFBZ-0000000BdWq-43zc;
	Wed, 09 Dec 2026 10:46:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFBY-0000000BdVR-0Euv
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:46:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25B2E61146;
	Wed,  9 Dec 2026 10:46:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BED1F0092B;
	Wed,  9 Dec 2026 10:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813166;
	bh=Fj6M+q/y74Ek2hIer184jldSuIraX8K456D2EyfSDEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F7GcPnZUjzPQKcHHmgmEM1q4ChuiMWVSaboXuoIAx0euVBcy45TlhJJAzKxBp6e53
	 OFL6fAiasmt7m73wHE1nv//8rmHlSnB6aHRyXVdM58C8AP5O4M2AYL1GnkwjJKu5MC
	 K8jpErgXR6JaMhIl4cqAaJkzjHxY08ktlezmXVX4RXgju0jwciG/Ou9AU0yyKwYJtX
	 pcblHmX/n0Wt2M+blJGMsBMiDEfSTRvoL7Kgqbj8v52inMLt+uo3l6gpSbIzcYsH7w
	 3WW1xGEEjMklwabc02QEKHAECMc9RIoO6aOmLLocswp8CLmkj3NvRsgF/CpJ4/Q/QP
	 CB3R0af9mrYMw==
Message-ID: <sashiko-outbox-258540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/11] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-8-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-8-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:46:06 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBxdWFsY29tbTog
cW1wLWNvbWJvOiB1bnVzZWQgdmFyaWFibGUgY2ZnIGluCiAgcW1wX3Y4X2NvbmZpZ3VyZV9kcF9j
bG9ja3MoKQotLQoKY29tbWl0IDI1Y2VjMDliYmNlNzE2ZDViMjU3NjQxNDU0MTI0MmYzODE4ZTVl
YTMKQXV0aG9yOiBSaXRlc2ggS3VtYXIgPHJpdGVzaC5rdW1hckBvc3MucXVhbGNvbW0uY29tPgoK
cGh5OiBxdWFsY29tbTogcW1wLWNvbWJvOiBSZW1vdmUgVkNPX0RJViBwcm9ncmFtbWluZyBmcm9t
IHFtcF92OF9jb25maWd1cmVfZHBfY2xvY2tzKCkKClRoaXMgY29tbWl0IHJlbW92ZXMgdGhlIHBo
eV92Y29fZGl2IGNhbGN1bGF0aW9uIGFuZCB0aGUKUVBIWV9EUF9QSFlfVkNPX0RJViByZWdpc3Rl
ciB3cml0ZSBmcm9tIHFtcF92OF9jb25maWd1cmVfZHBfY2xvY2tzKCkuCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYyBiL2RyaXZlcnMvcGh5
L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21iby5jCj4gaW5kZXggOGQ2ZDFmNmExNDQwZC4uYWU2
NzFiMjk4MWFmNiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1x
bXAtY29tYm8uYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXFtcC1jb21i
by5jCj4gQEAgLTM5NTAsMzIgKzM5NTAsMjYgQEAgc3RhdGljIHZvaWQgcW1wX3Y0X2NvbmZpZ3Vy
ZV9kcF90eChzdHJ1Y3QgcW1wX2NvbWJvICpxbXApCj4gIHN0YXRpYyBpbnQgcW1wX3Y4X2NvbmZp
Z3VyZV9kcF9jbG9ja3Moc3RydWN0IHFtcF9jb21ibyAqcW1wKQo+ICB7Cj4gIAljb25zdCBzdHJ1
Y3QgcGh5X2NvbmZpZ3VyZV9vcHRzX2RwICpkcF9vcHRzID0gJnFtcC0+ZHBfb3B0czsKPiAtCXUz
MiBwaHlfdmNvX2RpdjsKPiAgCXVuc2lnbmVkIGxvbmcgcGl4ZWxfZnJlcTsKPiAgCWNvbnN0IHN0
cnVjdCBxbXBfcGh5X2NmZyAqY2ZnID0gcW1wLT5jZmc7CgpbIC4uLiBdCgo+IC0Jd3JpdGVsKHBo
eV92Y29fZGl2LCBxbXAtPmRwX2RwX3BoeSArIGNmZy0+cmVnc1tRUEhZX0RQX1BIWV9WQ09fRElW
XSk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyByZW1vdmluZyB0aGUgUVBIWV9EUF9QSFlfVkNP
X0RJViB3cml0ZSBsZWF2ZSBjZmcgdW51c2VkIGluCnFtcF92OF9jb25maWd1cmVfZHBfY2xvY2tz
KCk/ICBXaXRoIC1XYWxsIGVuYWJsZWQgYnkgZGVmYXVsdCwgdGhpcwp0cmlnZ2VycyBhIC1XdW51
c2VkLXZhcmlhYmxlIHdhcm5pbmcgYW5kIGZhaWxzIENPTkZJR19XRVJST1I9eSBidWlsZHMKYXQg
dGhpcyBjb21taXQuCgpUaGUgbGF0ZXIgY29tbWl0ICJwaHk6IHF1YWxjb21tOiBxbXAtY29tYm86
IEFkZCBwZXItbGluay1yYXRlCmF1eGxlc3MvTEZQUyBhbmQgZHJpdmUgbGV2ZWwgZm9yIEdseW11
ciIgcmV1c2VzIGNmZywgc28gcmVtb3ZpbmcgdGhlCmRlY2xhcmF0aW9uIGhlcmUgYW5kIHJlaW50
cm9kdWNpbmcgaXQgdGhlcmUgd291bGQgcHJlc2VydmUKYmlzZWN0YWJpbGl0eS4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDkt
Z2x5bXVyLXBoeS12My12Ny0wLWY0ZmJkZTg3NTVhMEBvc3MucXVhbGNvbW0uY29tP3BhcnQ9OAoK
LS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
