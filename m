Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2502606A31A
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 15:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ynzf50U5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmipR7Nk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XSexSyFxb/uDeox2/C9cBdEp1r39R8DVvpyM6sD1T8w=; b=Ynzf50U5m/0cM051+SnDb9htVZ
	xIk7Pc5EalPblxuVbbYQcoG5aH4VjhC8KblMRuOiWSB6uelVJbTJoJ+AG/BYEriBAkXxE92rsskWp
	tOvQ5JtaQJJzAZ/PUWY81M5+vCZK7f1qKwIkn2PG6YpDeGtadtUaG4YJbu938fsgIDKWdCTnBnBIJ
	iM1+BCDflGzxCozkjcqkXSUGBz56Juz65Ca4Crq4fyHJ3RlMXZvZRcCzF5sgA4ZM8v6YhpvXGhUgW
	+ZGm7rS67JnkqR1mzPkH9gMBahSN2lRWNeuFPmpcyK5tsN1FenrzQI664B+lbVBU7A/LvcM8G7DPo
	Sor9eWeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfITi-00000006Pvz-14fR;
	Sun, 20 Dec 2026 15:05:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfITh-00000006Pvq-056b
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 15:05:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18BEB61806;
	Sun, 20 Dec 2026 15:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0B71F000DA;
	Sun, 20 Dec 2026 15:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779135;
	bh=Cpn79WJuSnSGTGKk8P49wVv6W/wseJcFB8FVg8Msly0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OmipR7Nksfpcq7spAmYzxUYRjKxLZ2yLW0wEYZ1wHeFjvcNKfM9c6Xt7HbB44Odd9
	 yYTKLAah22gmXKRjvuUdm+lxzRV6g4dqA6/p8LD3MyuLUoMOScAM67+3TkgVzV7zQp
	 TKVAo2kc3KYr/9WKA0TVN4yTHrYOO0n6bjOQghb4zBNf7kU2JX2d02UidxwfpW3h2W
	 +tUuuR0yImMGRU1hf9KaBXgVZkoKIbsBG6vTX0BxdrG+nYx+dQMr6Bjm5VFb5reJJI
	 PJQ4M04fAieCpObDVuiMKUDXufakbd3+eeljKYIVpNOzXWvOmMLcVyZ3OUShcG1V8f
	 Jbb0WYz/ZJsYA==
Message-ID: <sashiko-outbox-280477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-3-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
 <20261220-phy-samsung-usb2-exynos7420-hsic-v2-3-54976033741d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 15:05:35 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHBo
eTogRXh5bm9zNzQyMCBob3N0IGFuZCBicmlkZ2UgY2xvY2tzIHBsYWNlZCBvbgogIFBIWSBiaW5k
aW5nCi0tCgpjb21taXQgYmZiNDZlOGY0MDhlNTAzNTAzODRiMGRlODBhYTQ1MTk1YTgwYTNkMwpB
dXRob3I6IEppYW5nIFRpYW55b3UgPGppYW5ndGlhbnlvdTE4OUBnbWFpbC5jb20+CgpkdC1iaW5k
aW5nczogcGh5OiBzYW1zdW5nLHVzYjItcGh5OiBEZXNjcmliZSBFeHlub3M3NDIwIEhTSUMKClRo
aXMgY29tbWl0IGFkZHMgdGhlIHNhbXN1bmcsZXh5bm9zNzQyMC11c2IyLXBoeSBjb21wYXRpYmxl
IHRvIHRoZQpTYW1zdW5nIFVTQiAyLjAgUEhZIGJpbmRpbmcgYWxvbmcgd2l0aCBuaW5lIGNsb2Nr
cywgY29uZGl0aW9uYWwgc2NoZW1hCmNvbnN0cmFpbnRzLCBhbmQgYW4gZXhhbXBsZSBub2RlLgoK
PiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9zYW1z
dW5nLHVzYjItcGh5LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5
L3NhbXN1bmcsdXNiMi1waHkueWFtbAo+IGluZGV4IDdkYjc2MDVhODJlMjEuLjc4ODljMzIwZDA5
MWYgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9z
YW1zdW5nLHVzYjItcGh5LnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvcGh5L3NhbXN1bmcsdXNiMi1waHkueWFtbAoKWyAuLi4gXQoKPiBAQCAtMzIsMTcgKzMz
LDM0IEBAIHByb3BlcnRpZXM6Cj4gICAgICAgIC0gc2Ftc3VuZyxleHlub3M0eDEyLXVzYjItcGh5
Cj4gICAgICAgIC0gc2Ftc3VuZyxleHlub3M1MjUwLXVzYjItcGh5Cj4gICAgICAgIC0gc2Ftc3Vu
ZyxleHlub3M1NDIwLXVzYjItcGh5Cj4gKyAgICAgIC0gc2Ftc3VuZyxleHlub3M3NDIwLXVzYjIt
cGh5Cj4gICAgICAgIC0gc2Ftc3VuZyxzNXB2MjEwLXVzYjItcGh5Cj4gIAo+ICAgIGNsb2NrczoK
PiArICAgIG1pbkl0ZW1zOiAyCj4gICAgICBpdGVtczoKPiAtICAgICAgLSBkZXNjcmlwdGlvbjog
UEhZIG1vZHVsZSBnYXRlIGNsb2NrLgo+IC0gICAgICAtIGRlc2NyaXB0aW9uOiBSZWZlcmVuY2Ug
cmF0ZSBjbG9jayBvZiBQSFkgbW9kdWxlLgo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBQSFkgbW9k
dWxlIGdhdGUgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogUEhZIHJlZmVyZW5jZSBjbG9j
ayAoMTIgTUh6IG9uIEV4eW5vczc0MjApCj4gKyAgICAgIC0gZGVzY3JpcHRpb246IFVTQiBoaWdo
IHNwZWVkIEFIQiBidXMgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGhpZ2ggc3Bl
ZWQgQUhCIHRvIEFYSSBicmlkZ2UgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGhp
Z2ggc3BlZWQgQVhJIHVwc2l6ZXIgY2xvY2sKPiArICAgICAgLSBkZXNjcmlwdGlvbjogSFNJQyBQ
TEwgb3V0cHV0IGdhdGUgYXQgNDgwIE1Iego+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBVU0IgaG9z
dCBjbG9jayBhdCA0OCBNSHoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogSFNJQyBmcmVlLXJ1bm5p
bmcgY2xvY2sgYXQgNjAgTUh6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IEhTSUMgUEhZIGNsb2Nr
IGF0IDYwIE1Iego+ICAKPiAgICBjbG9jay1uYW1lczoKPiArICAgIG1pbkl0ZW1zOiAyCj4gICAg
ICBpdGVtczoKPiAgICAgICAgLSBjb25zdDogcGh5Cj4gICAgICAgIC0gY29uc3Q6IHJlZgo+ICsg
ICAgICAtIGNvbnN0OiBhaGIKPiArICAgICAgLSBjb25zdDogYWhiMmF4aQo+ICsgICAgICAtIGNv
bnN0OiBheGl1cwo+ICsgICAgICAtIGNvbnN0OiBoc2ljCj4gKyAgICAgIC0gY29uc3Q6IHVzYmhv
c3QKPiArICAgICAgLSBjb25zdDogZnJlZQo+ICsgICAgICAtIGNvbnN0OiBoc2ljX3BoeQoKW1Nl
dmVyaXR5OiBNZWRpdW1dClNob3VsZCB0aGUgYWhiLCBhaGIyYXhpLCBheGl1cywgYW5kIHVzYmhv
c3QgY2xvY2tzIGJlbG9uZyB0byB0aGUgVVNCIDIuMApob3N0IGNvbnRyb2xsZXIgYmluZGluZyBp
bnN0ZWFkIG9mIHRoZSBQSFk/CgpJbiBkcml2ZXJzL2Nsay9zYW1zdW5nL2Nsay1leHlub3M3LmMs
IHRoZSBVU0JIUyBBSEIgYW5kIEFYSSBicmlkZ2UgY2xvY2tzCnNpdCBhbG9uZ3NpZGUgQUNMS19B
WElVU19VU0JEUkQzMFhfRlNZUzBYIGluIEZTWVMwLiAgSW4gZXh5bm9zNy5kdHNpLCB0aGF0CmFu
YWxvZ291cyBBWEkgdXBzaXplciBjbG9jayBiZWxvbmdzIHRvIHRoZSB1c2JkcmQgY29udHJvbGxl
ciBub2RlIHdoaWxlCnVzYmRyZF9waHkgdGFrZXMgb25seSBQSFkgY2xvY2tzLgoKVGhlIEV4eW5v
cyBFSENJIGFuZCBPSENJIGRyaXZlcnMgYWxyZWFkeSBlbmFibGUgaG9zdCBjbG9ja3MgYmVmb3Jl
CnBoeV9wb3dlcl9vbigpIGFuZCBkaXNhYmxlIHRoZW0gb25seSBhZnRlciBwaHlfcG93ZXJfb2Zm
KCksIHNvIHRoZSBQSFkKbm9kZSBkb2VzIG5vdCBuZWVkIHRvIG93biB0aGVtIHRvIGtlZXAgdGhl
bSBhY3RpdmUgYWNyb3NzIHRoZSBQSFkgcG93ZXIKc2VxdWVuY2UuCgpSZXF1aXJpbmcgaG9zdCBi
cmlkZ2UgYW5kIDQ4IE1IeiBob3N0IGNsb2NrcyBoZXJlIGVuY29kZXMgYW4gaW5hY2N1cmF0ZQpo
YXJkd2FyZSB0b3BvbG9neSBpbiB0aGUgRFQgQUJJLiAgRXh0ZW5kaW5nIHNhbXN1bmcsZXh5bm9z
LXVzYjIueWFtbCBhbmQKdGhlIEV4eW5vcyBob3N0IGRyaXZlciB0byBoYW5kbGUgdGhlc2UgY2xv
Y2tzIHdvdWxkIGtlZXAgdGhlIGJpbmRpbmcKYWxpZ25lZCB3aXRoIHRoZSBoYXJkd2FyZS4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMjAtcGh5LXNhbXN1bmctdXNiMi1leHlub3M3NDIwLWhzaWMtdjItMC01NDk3NjAzMzc0MWRA
Z21haWwuY29tP3BhcnQ9MwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
