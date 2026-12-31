Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16844606A684
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ckZ7dP7t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxvc0GiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CWFpBK9+ym/xXA85vGZodbyZutD9VBXfw9/JFGJ1UBE=; b=ckZ7dP7t1lw8U1nd2jB3uIiB6R
	GRKbl6ZtAPfMSEoVSVlBtzsr7eMdJdQUwvTm06wOVjgTvqLNjg/YN21hkIuJuCn+ydh4Zp5D6Qp1p
	tVSbxj5Fff9kWmwOSPWuPofiiDxfU1WozDb1l9dVRjiW500ybPfHZ2FpcNjHTtrobsN32sCQ1bEtR
	4Vjb/cz6j/RpF/2TJmpRkrIGwRBjRMOlmc6R+m7UQ/MSJdhONMcMjeJjbszsJq73J+clsHF0/O6K9
	L1N+32zyYgPTboH+mruKbuAcaRnLynn2MBOuISBhNZDeixysk3AXzI1vPP/TElWNeZ3bYBW6WnBs0
	tQqMEYWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCqJ-00000007AC0-3IhC;
	Thu, 31 Dec 2026 09:53:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCqI-00000007ABp-2tWZ
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:53:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2AEBB6186D;
	Thu, 31 Dec 2026 09:53:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759E11F000DB;
	Thu, 31 Dec 2026 09:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710785;
	bh=iB4adK+8oNHpalb6PI/aiW41eVDXkXuxlZoRhkmAstA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxvc0GiHuRPqvOd1LS5qjiEC4dLLxVadlG2cxBlhMFrXHLodjh/RZRMkvL+/M+jHv
	 6G7cM6HuBikJjAGSxXEi4alZ3oLJOfkywQraqiqCIIC7KSLewvmEQxQUBvAa2uSQ5A
	 cbj2WFjeWXFNOlpgAlHeXQK+uScwQlGbUG3vvu6x7caCHtycSNdjLRYBEsFP/8ljG/
	 wMGZ91JwZKBl/D9eYZ6wH/myqb3TNbyMKHopvzn4Q2/vos+k9tICTNLQDPAZ0BwZDb
	 y7Y561qT80tzGERPmT5dq8VM1jmkwgU0YZMvNKkQgmR7NwD27CJ++uz+Vd/STRrZGT
	 7GAqnC4XJ9ugw==
Message-ID: <sashiko-outbox-293819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use
 bulk reset_control API
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-6-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-6-487dc1ef1241@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 09:53:05 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcXVhbGNvbW06
IHVudXNlZCB2YXJpYWJsZSByZXQgaW4KICBxY29tX3VuaXBoeV9wY2llX3VzYjNfZ2V0X3Jlc291
cmNlcygpCi0gW0xvd10gcGh5OiBxdWFsY29tbTogcWNvbV91bmlwaHlfcGNpZV91c2IzX2dldF9y
ZXNvdXJjZXMoKSBhY2NlcHRzCiAgZW1wdHkgcmVzZXRzCi0tCgpjb21taXQgNjJmZTI2MDI5NDA2
ZDA3MmQ3OTdhYTBjYTg4NjA1YzNmYWI4MWJjNQpBdXRob3I6IEdlb3JnZSBNb3Vzc2FsZW0gPGdl
b3JnZS5tb3Vzc2FsZW1Ab3V0bG9vay5jb20+CgpwaHk6IHF1YWxjb21tOiBxY29tLXVuaXBoeS1w
Y2llLXVzYjMtMjhscDogVXNlIGJ1bGsgcmVzZXRfY29udHJvbCBBUEkKClRoaXMgY29tbWl0IHN3
aXRjaGVzIHRoZSBRdWFsY29tbSAyOExQIFVOSVBIWSBkcml2ZXIgZnJvbSB0aGUgc2luZ2xlCnJl
c2V0X2NvbnRyb2wgYXJyYXkgQVBJIHRvIHRoZSByZXNldF9jb250cm9sX2J1bGsgQVBJIHRvIHBy
ZXBhcmUgZm9yCm1hbmFnaW5nIG11bHRpcGxlIHJlc2V0cy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLXVuaXBoeS1wY2llLXVzYjMtMjhscC5jIGIvZHJpdmVy
cy9waHkvcXVhbGNvbW0vcGh5LXFjb20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwLmMKPiBpbmRleCA3
MDFjN2U4ODZhOWJmLi4yNTMxYzE4NTZkYmE0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGh5L3F1
YWxjb21tL3BoeS1xY29tLXVuaXBoeS1wY2llLXVzYjMtMjhscC5jCj4gKysrIGIvZHJpdmVycy9w
aHkvcXVhbGNvbW0vcGh5LXFjb20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwLmMKClsgLi4uIF0KCj4g
QEAgLTE3NiwxOSArMTc3LDMzIEBAIHN0YXRpYyBpbnQgcWNvbV91bmlwaHlfcGNpZV9wb3dlcl9v
bihzdHJ1Y3QgcGh5ICp4KQo+ICBzdGF0aWMgaW50IHFjb21fdW5pcGh5X3BjaWVfdXNiM19nZXRf
cmVzb3VyY2VzKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYsCj4gIAkJCQkJICAgICAgIHN0
cnVjdCBxY29tX3VuaXBoeSAqcGh5KQo+ICB7Cj4gKwlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBwaHkt
PmRldjsKPiAgCXN0cnVjdCByZXNvdXJjZSAqcmVzOwo+ICsJaW50IGksIGNvdW50LCByZXQ7Cgpb
U2V2ZXJpdHk6IE1lZGl1bV0KSXMgcmV0IHVudXNlZCBpbiBxY29tX3VuaXBoeV9wY2llX3VzYjNf
Z2V0X3Jlc291cmNlcygpPyAgVGhpcyB0cmlnZ2VycyBhCi1XdW51c2VkLXZhcmlhYmxlIHdhcm5p
bmcgYW5kIGJyZWFrcyBDT05GSUdfV0VSUk9SPXkgYnVpbGRzIGR1cmluZyBnaXQKYmlzZWN0LiAg
U2luY2UgcmV0IGlzIG9ubHkgdXNlZCBsYXRlciBpbiBjb21taXQgInBoeTogcXVhbGNvbW06CnFj
b20tdW5pcGh5LXBjaWUtdXNiMy0yOGxwOiBBZGQgc3VwcG9ydCBmb3IgVVNCMyBQSFkgb24gSVBR
NTAxOCIsIG1vdmluZwppdHMgZGVjbGFyYXRpb24gdGhlcmUgd291bGQga2VlcCB0aGlzIGNvbW1p
dCBidWlsZGluZyBjbGVhbmx5LgoKWyAuLi4gXQoKPiAtCXBoeS0+cmVzZXRzID0gZGV2bV9yZXNl
dF9jb250cm9sX2FycmF5X2dldF9leGNsdXNpdmUocGh5LT5kZXYpOwo+IC0JaWYgKElTX0VSUihw
aHktPnJlc2V0cykpCj4gLQkJcmV0dXJuIFBUUl9FUlIocGh5LT5yZXNldHMpOwo+ICsJY291bnQg
PSBvZl9jb3VudF9waGFuZGxlX3dpdGhfYXJncyhkZXYtPm9mX25vZGUsICJyZXNldHMiLCAiI3Jl
c2V0LWNlbGxzIik7Cj4gKwlpZiAoY291bnQgPCAwKQo+ICsJCXJldHVybiBjb3VudDsKPiArCj4g
KwlwaHktPnJlc2V0cyA9IGRldm1fa2NhbGxvYyhkZXYsIGNvdW50LCBzaXplb2YoKnBoeS0+cmVz
ZXRzKSwgR0ZQX0tFUk5FTCk7Cj4gKwlpZiAoIXBoeS0+cmVzZXRzKQo+ICsJCXJldHVybiAtRU5P
TUVNOwoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGlzIHNpbGVudGx5IGFjY2VwdCBhbiBlbXB0eSBy
ZXNldHMgcHJvcGVydHkgaW4gRFQ/CgpQcmV2aW91c2x5LCBkZXZtX3Jlc2V0X2NvbnRyb2xfYXJy
YXlfZ2V0X2V4Y2x1c2l2ZSgpIHJldHVybmVkIC1FTk9FTlQKd2hlbiBubyByZXNldHMgd2VyZSBw
cmVzZW50LiAgTm93LCBvZl9jb3VudF9waGFuZGxlX3dpdGhfYXJncygpIHJldHVybnMKMCBmb3Ig
YW4gZW1wdHkgcmVzZXRzIHByb3BlcnR5LCBkZXZtX2tjYWxsb2MoKSByZXR1cm5zIFpFUk9fU0la
RV9QVFIsCmFuZCBwcm9iZSBzdWNjZWVkcyB3aXRoIHBoeS0+bnVtX3Jlc2V0cyBzZXQgdG8gMC4g
IFVzaW5nCnJlc2V0X2NvbnRyb2xfZ2V0X2NvdW50KGRldikgaW5zdGVhZCBhdm9pZHMgb3Blbi1j
b2RpbmcgdGhlIGxvb2t1cCBhbmQKcHJlc2VydmVzIHRoZSAtRU5PRU5UIGVycm9yIHJldHVybi4K
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMzEtaXBxNTAxOC11c2IzLXY1LTAtNDg3ZGMxZWYxMjQxQG91dGxvb2suY29tP3BhcnQ9
NgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
