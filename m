Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9D3606A31F
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 10:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RDHs/wXJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPaDNpG8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cmWeoqTskb/tcX0t6D5swwEL0GUUisTKrSbPMryjPE4=; b=RDHs/wXJGr21959i08IojsZYqJ
	GK+5VctqizLhIXd8gEYiFNzDoPjcb7Zcgrq8f4W1ItW+Ht4lQiMpTIWuAKE2U6kNzQseCyx1dekBC
	cd8X3F8lPDJal1O0Sv1BQX7KnZBBVphTpYWJ4lRSgnHRRt1goGTIXcDD5P/uzX4e9aliA1HDu03dP
	gcRxAppX8oMsiiMzvrVoQjWZfip+77r1tPwY/wZCsnGioTvuEPnqAEbDZjS581p4HB26bmm6GfSXr
	/p0+9RKKJzT7b01FxIpDQKkZDr2i4KjJ+1+2R9MX3bfOkzM4RubcccKnejFvZlILpqvyku5zLm0kd
	SGMINiRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvwS-00000002Kr9-1n7y;
	Sat, 02 Jan 2027 10:02:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvwQ-00000002Kqz-32TL
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 10:02:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02758601D5;
	Sat,  2 Jan 2027 10:02:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A76F1F000C4;
	Sat,  2 Jan 2027 10:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884145;
	bh=hpA5atUnsJCt0tY/cwzeHadEHiTdfweZMtwXZ590kQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPaDNpG8o+zW7GAJFlR4j/TM/zB1kNhPpFlvqAkbe7KjnS/BtDnccYtq3BBj0/5s5
	 2iTfO80iK95OX2HwMfK5Y10h/a+ZQsUToF4FUixlC8geW8p78+I1CL//9ttvySME7D
	 f1v/Z/PJJqNPzxgU36wV8Ls1lROe0YOAAGx2BKILXcayVquxbMpL9eVlPW7CzIbtY2
	 ABTa+SFW/A6CaLk/1E+vhwquCh1X/KhIlqOD4cyntuGIIsX4wMyyTrcujLwROLcXKo
	 dq7bUTBiHqmWMi38+rN2eTUf8R+RrkMSXKPCLuHrydc52xDJQxENdZ3+sw23o3ePIV
	 ka+MGYfkji3ng==
Message-ID: <sashiko-outbox-295296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] phy: zte: Add a zx29 USB PHY driver.
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-3-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-3-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:02:24 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiB6dGU6IHVudXNlZCBE
VCBiaW5kaW5nIGhlYWRlciBhbmQgZGVjb3VwbGVkIHByaXYtPnBoeSBhcnJheQogIHNpemUKLS0K
CmNvbW1pdCAwNzVjOWZmZWUwNjljYWQ3NGVkMGQwZDBjNjQzNzhmZmE3NzM3YzJiCkF1dGhvcjog
U3RlZmFuIETDtnNpbmdlciA8c3RlZmFuZG9lc2luZ2VyQGdtYWlsLmNvbT4KCnBoeTogenRlOiBB
ZGQgYSB6eDI5IFVTQiBQSFkgZHJpdmVyLgoKVGhpcyBjb21taXQgYWRkcyBhIHBsYXRmb3JtIFBI
WSBkcml2ZXIgZm9yIHRoZSBaVEUgengyOSBVU0IgYW5kIEhTSUMgUEhZcwp0aGF0IGhhbmRsZXMg
cmVzZXQgc2VxdWVuY2luZyBhbmQgcmVhZHktYml0IHBvbGxpbmcgdmlhIHRoZSB0b3Bjcm0gcmVn
bWFwLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcGh5LXp4MjktdXNiLmMgYi9kcml2ZXJz
L3BoeS9waHktengyOS11c2IuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAw
MDAwMDAwMC4uMWNlNWM3OTQwOWQyMwo+IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL3Bo
eS9waHktengyOS11c2IuYwo+IEBAIC0wLDAgKzEsMTgzIEBACgpbIC4uLiBdCgo+ICsjaW5jbHVk
ZSA8ZHQtYmluZGluZ3MvcGh5L3p0ZSx6eDI5NzUyMHYzLXRvcGNybS5oPgoKWyAuLi4gXQoKPiAr
c3RydWN0IHBoeV96eDI5X2Rydl9wcml2IHsKPiArCXN0cnVjdCByZWdtYXAJCQkqcmVnbWFwOwo+
ICsJc3RydWN0IHBoeV96eDI5X3BoeV9wcml2CXBoeVsyXTsKPiArfTsKPiArCj4gK3N0YXRpYyBj
b25zdCBzdHJ1Y3Qgewo+ICsJY29uc3QgY2hhcgkJCSpuYW1lOwo+ICsJdTMyCQkJCXJlc2V0Zmxh
ZzsKPiArCXUzMgkJCQl3YWl0ZmxhZzsKPiArfSBwaHlfZGF0YVtdID0gewo+ICsJeyJ1c2IiLAkJ
MHg4LCAweDJ9LAo+ICsJeyJoc2ljIiwJMHgxLCAweDF9LAo+ICt9OwoKWyAuLi4gXQoKPiArCWZv
ciAoaSA9IDA7IGkgPCBBUlJBWV9TSVpFKHBoeV9kYXRhKTsgKytpKSB7Cj4gKwkJcHJpdi0+cGh5
W2ldLmRydiA9IHByaXY7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHBoeV9kYXRhW10gdXNlIHRo
ZSBaWDI5NzUyMFYzX1VTQl9QSFkgYW5kIFpYMjk3NTIwVjNfSFNJQ19QSFkgaW5kaWNlcwpmcm9t
IGR0LWJpbmRpbmdzL3BoeS96dGUsengyOTc1MjB2My10b3Bjcm0uaCwgYW5kIHNob3VsZCBwcml2
LT5waHkgYmUgc2l6ZWQKZnJvbSBBUlJBWV9TSVpFKHBoeV9kYXRhKT8KClJpZ2h0IG5vdyB0aGUg
RFQgYmluZGluZyBoZWFkZXIgaXMgaW5jbHVkZWQgd2l0aG91dCB1c2luZyBpdHMgbWFjcm9zLCBh
bmQKcGh5X3p4MjlfcHJvYmUoKSBpdGVyYXRlcyB1cCB0byBBUlJBWV9TSVpFKHBoeV9kYXRhKSB3
aGlsZSB3cml0aW5nIGludG8gYQpzZXBhcmF0ZWx5IGhhcmRjb2RlZCBwcml2LT5waHlbMl0sIHdo
aWNoIHJpc2tzIGFuIG91dC1vZi1ib3VuZHMgd3JpdGUgaWYKYW5vdGhlciBQSFkgZW50cnkgaXMg
YWRkZWQgbGF0ZXIuCgpNb3ZpbmcgcGh5X2RhdGFbXSBiZWZvcmUgc3RydWN0IHBoeV96eDI5X2Ry
dl9wcml2LCB1c2luZyBkZXNpZ25hdGVkCmluaXRpYWxpemVycyB3aXRoIHRoZSBEVCBjb25zdGFu
dHMsIGFuZCBkZWNsYXJpbmcgcGh5W0FSUkFZX1NJWkUocGh5X2RhdGEpXQp3b3VsZCB0aWUgYm90
aCB0byBhIHNpbmdsZSBkZWZpbml0aW9uLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI3MDEwMi16eDI5dXNiLXYzLTAtMmZhZjdlZjVm
ZDhmQGdtYWlsLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBo
eUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXBoeQo=
